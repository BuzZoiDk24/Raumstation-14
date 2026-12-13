using System.Linq;
using System.Numerics;
using Content.IntegrationTests.Fixtures;
using Content.Server.NodeContainer.Nodes;
using Content.Server.Power.Generation.Teg;
using Content.Shared.Atmos;
using Content.Shared.Atmos.Components;
using Content.Shared.Atmos.EntitySystems;
using Content.Shared.Machines.EntitySystems;
using Content.Shared.NodeContainer;
using Content.Shared.Power.EntitySystems;
using Content.Shared.Power.Generation.Teg;
using Robust.Shared.GameObjects;
using Robust.Shared.Map;
using Robust.Shared.Maths;

namespace Content.IntegrationTests.Tests.Power;

public sealed class TegEnergyTest : GameTest
{
    public override PoolSettings PoolSettings => new() { Dirty = true };

    [TestCase(true)]
    [TestCase(false)]
    public async Task ElectricityComesFromGasHeat(bool hotSideA)
    {
        var map = await Pair.CreateTestMap();
        var server = Pair.Server;
        var entities = server.EntMan;
        var transforms = entities.System<SharedTransformSystem>();
        var atmosphere = entities.System<SharedAtmosphereSystem>();
        var multipart = entities.System<SharedMultipartMachineSystem>();
        var power = entities.System<SharedPowerReceiverSystem>();
        EntityUid center = default;
        EntityUid sideA = default;
        EntityUid sideB = default;

        await server.WaitAssertion(() =>
        {
            var maps = entities.System<SharedMapSystem>();
            for (var x = -1; x <= 1; x++)
            for (var y = -1; y <= 1; y++)
                maps.SetTile(map.Grid.Owner, map.Grid.Comp, new Vector2i(x, y), map.Tile.Tile);
            center = entities.SpawnAttachedTo("TegCenter", new EntityCoordinates(map.Grid, new Vector2(0.5f, 0.5f)));
            transforms.AnchorEntity(center);
            sideA = SpawnCirculator(new Vector2(0.5f, 1.5f), Angle.FromDegrees(90));
            sideB = SpawnCirculator(new Vector2(0.5f, -0.5f), Angle.FromDegrees(-90));
            power.SetNeedsPower(center, false);
        });
        await Pair.RunSeconds(1);

        await server.WaitAssertion(() =>
        {
            Assert.That(multipart.IsAssembled(center), Is.True);
            Assert.That(power.IsPowered(center), Is.True);
            var a = entities.GetComponent<NodeContainerComponent>(sideA);
            var b = entities.GetComponent<NodeContainerComponent>(sideB);
            var inletA = (PipeNode) a.Nodes["inlet"];
            var outletA = (PipeNode) a.Nodes["outlet"];
            var inletB = (PipeNode) b.Nodes["inlet"];
            var outletB = (PipeNode) b.Nodes["outlet"];
            var pipes = new[] { inletA, outletA, inletB, outletB };
            foreach (var pipe in pipes)
                pipe.Air.Clear();
            inletA.Air.SetMoles(Gas.Nitrogen, 100);
            inletB.Air.SetMoles(Gas.Nitrogen, 100);
            inletA.Air.Temperature = hotSideA ? 1500 : 300;
            inletB.Air.Temperature = hotSideA ? 300 : 1500;
            var energyBefore = Energy();
            var molesBefore = pipes.Sum(p => p.Air.TotalMoles);

            // Exercise the real device update, including gas transfer and outlet mixing.
            var update = new AtmosDeviceUpdateEvent(1, null, null);
            entities.EventBus.RaiseLocalEvent(center, ref update);

            var generated = entities.GetComponent<TegGeneratorComponent>(center).LastGeneration;
            Assert.That(generated, Is.GreaterThan(0));
            Assert.That(Energy() + generated, Is.EqualTo(energyBefore).Within(energyBefore * 0.001f),
                "Electrical output must be paid for by the gas losing thermal energy.");
            Assert.That(pipes.Sum(p => p.Air.TotalMoles), Is.EqualTo(molesBefore).Within(0.001f));
            var coldOutlet = hotSideA ? outletB.Air : outletA.Air;
            Assert.That(coldOutlet.Temperature, Is.GreaterThan(300),
                "Waste heat must warm the cooling loop.");

            float Energy() => pipes.Sum(p => atmosphere.GetHeatCapacity(p.Air, true) * p.Air.Temperature);
        });

        EntityUid SpawnCirculator(Vector2 position, Angle rotation)
        {
            var uid = entities.SpawnAttachedTo("TegCirculator", new EntityCoordinates(map.Grid, position), rotation: rotation);
            transforms.AnchorEntity(uid);
            return uid;
        }
    }
}
