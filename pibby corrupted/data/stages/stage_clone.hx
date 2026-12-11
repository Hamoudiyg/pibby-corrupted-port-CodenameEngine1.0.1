import flixel.FlxSprite;
import openfl.display.BlendMode;

var dir:String = "backgrounds/bfbg/";

function makeStagePiece(x:Float, y:Float, asset:String, idlePrefix:String, spreadPrefix:String, fps:Int, scaleX:Float, scaleY:Float, scrollX:Float, scrollY:Float):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(asset);
	if (spr.frames != null) {
		spr.animation.addByPrefix("Idle", idlePrefix, fps, true);
		spr.animation.addByPrefix("Spreading", spreadPrefix, fps, true);
		spr.animation.play("Idle");
	}
	spr.scale.set(scaleX, scaleY);
	spr.updateHitbox();
	spr.scrollFactor.set(scrollX, scrollY);
	return spr;
}

function create() {
	var stageback = new FlxSprite(-600, -300, Paths.image("stageback"));
	stageback.scrollFactor.set(0.9, 0.9);
	add(stageback);

	var stagefront = new FlxSprite(-650, 600, Paths.image("stagefront"));
	stagefront.scrollFactor.set(0.9, 0.9);
	stagefront.scale.set(1.1, 1.1);
	stagefront.updateHitbox();
	add(stagefront);

	var stagelightLeft = new FlxSprite(-125, -100, Paths.image("stage_light"));
	stagelightLeft.scrollFactor.set(0.9, 0.9);
	stagelightLeft.scale.set(1.1, 1.1);
	stagelightLeft.updateHitbox();
	add(stagelightLeft);

	var stagelightRight = new FlxSprite(1225, -100, Paths.image("stage_light"));
	stagelightRight.scrollFactor.set(0.9, 0.9);
	stagelightRight.scale.set(1.1, 1.1);
	stagelightRight.updateHitbox();
	stagelightRight.flipX = true;
	add(stagelightRight);

	var stagecurtains = new FlxSprite(-305, -300, Paths.image("stagecurtains"));
	stagecurtains.scrollFactor.set(1.3, 1.3);
	stagecurtains.scale.set(0.9, 0.9);
	stagecurtains.updateHitbox();
	add(stagecurtains);

	// عناصر Pibby Corrupted
	var bottomFloor = makeStagePiece(-230, 500, dir + "bottomFloor", "Idle", "Spreading", 20, 1.3, 1.3, 1, 1);
	add(bottomFloor);

	var leftCorner = makeStagePiece(0, 100, dir + "leftCorner", "Idle", "Spreading", 20, 1.2, 1.2, 0.9, 0.9);
	add(leftCorner);

	var rightCorner = makeStagePiece(800, 100, dir + "rightCorner", "Idle", "Spreading", 20, 1.3, 1.3, 0.9, 0.9);
	add(rightCorner);

	var lightSpr = new FlxSprite(50, -200, Paths.image(dir + "spotlight"));
	lightSpr.scale.x = 1.4;
	lightSpr.antialiasing = true;
	lightSpr.alpha = 0.375;
	lightSpr.blend = BlendMode.ADD;
	lightSpr.visible = false;
	lightSpr.updateHitbox();
	add(lightSpr);
}