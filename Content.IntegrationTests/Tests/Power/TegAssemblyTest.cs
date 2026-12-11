using System.Numerics;
using Content.IntegrationTests.Fixtures;
using Content.Server.Machines.EntitySystems;
using Content.Server.Power.Components;
using Content.Shared.Power.Generation.Teg;
using Robust.Shared.GameObjects;
using Robust.Shared.Map;
using Robust.Shared.Maths;

namespace Content.IntegrationTests.Tests.Power;

public sealed class TegAssemblyTest : GameTest
{
    public override PoolSettings PoolSettings => new() { Dirty = true };

    [TestCase(0)]
    [TestCase(90)]
    public async Task CirculatorAssemblyRemovalAndReplacement(int degrees)
    {
        var map = await Pair.CreateTestMap();
        var server = Pair.Server;
        var entities = server.EntMan;
        var transforms = entities.System<SharedTransformSystem>();
        var multipart = entities.System<MultipartMachineSystem>();
        var rotation = Angle.FromDegrees(degrees);
        var origin = new Vector2(0.5f, 0.5f);
        var offsetA = Vector2.Transform(Vector2.UnitY, Matrix3x2.CreateRotation((float)rotation.Theta));
        var offsetB = -offsetA;
        EntityUid center = default;
        EntityUid circulatorA = default;
        EntityUid circulatorB = default;

        await server.WaitAssertion(() =>
        {
            var maps = entities.System<SharedMapSystem>();
            for (var x = -1; x <= 1; x++)
            for (var y = -1; y <= 1; y++)
                maps.SetTile(map.Grid.Owner, map.Grid.Comp, new Vector2i(x, y), map.Tile.Tile);

            center = entities.SpawnAttachedTo("TegCenter", new EntityCoordinates(map.Grid, origin), rotation: rotation);
            transforms.AnchorEntity(center);
            AssertAssembly(false);

            circulatorA = SpawnCirculator(offsetA, rotation + Angle.FromDegrees(90));
        });
        await Pair.RunTicksSync(2);
        await server.WaitAssertion(() =>
        {
            AssertAssembly(false);
            circulatorB = SpawnCirculator(offsetB, rotation - Angle.FromDegrees(90));
        });
        await Pair.RunTicksSync(2);
        await server.WaitAssertion(() =>
        {
            AssertAssembly(true);
            Assert.That(multipart.GetPartEntity(center, TegParts.CirculatorA), Is.EqualTo(circulatorA));
            Assert.That(multipart.GetPartEntity(center, TegParts.CirculatorB), Is.EqualTo(circulatorB));
            entities.DeleteEntity(circulatorA);
        });
        await Pair.RunTicksSync(2);
        await server.WaitAssertion(() =>
        {
            AssertAssembly(false);
            Assert.That(multipart.GetPartEntity(center, TegParts.CirculatorA), Is.Null);
            circulatorA = SpawnCirculator(offsetA, rotation + Angle.FromDegrees(90));
        });
        await Pair.RunTicksSync(2);
        await server.WaitAssertion(() =>
        {
            AssertAssembly(true);
            Assert.That(multipart.GetPartEntity(center, TegParts.CirculatorA), Is.EqualTo(circulatorA));
        });

        EntityUid SpawnCirculator(Vector2 offset, Angle angle)
        {
            var uid = entities.SpawnAttachedTo("TegCirculator", new EntityCoordinates(map.Grid, origin + offset), rotation: angle);
            transforms.AnchorEntity(uid);
            return uid;
        }

        void AssertAssembly(bool assembled)
        {
            Assert.That(multipart.IsAssembled(center), Is.EqualTo(assembled));
            Assert.That(entities.GetComponent<ApcPowerReceiverComponent>(center).PowerDisabled, Is.EqualTo(!assembled));
        }
    }
}
