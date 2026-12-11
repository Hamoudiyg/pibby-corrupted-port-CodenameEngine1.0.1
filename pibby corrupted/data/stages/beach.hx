import flixel.FlxSprite;

var dir:String = "backgrounds/Stevenbg/";
var lionSpr:FlxSprite;

function makeStageAnim(x:Float, y:Float, asset:String, animName:String, fps:Int, loop:Bool, scrollX:Float, scrollY:Float, scaleX:Float = 1, scaleY:Float = 1):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(asset);
	if (spr.frames != null) {
		spr.animation.addByPrefix("idle", animName, fps, loop);
		spr.animation.play("idle");
	}
	spr.scrollFactor.set(scrollX, scrollY);
	if (scaleX != 1 || scaleY != 1) {
		spr.scale.set(scaleX, scaleY);
		spr.updateHitbox();
	}
	return spr;
}

function create() {
	var sky = new FlxSprite(-700, -500, Paths.image(dir + "sky"));
	sky.scrollFactor.set(0.11, 0.11);
	add(sky);

	var clouds = new FlxSprite(-700, -500, Paths.image(dir + "clouds"));
	clouds.scrollFactor.set(0.11, 0.11);
	add(clouds);

	var moon = new FlxSprite(-300, -500, Paths.image(dir + "moon"));
	moon.scrollFactor.set(0.12, 0.12);
	add(moon);

	var water = new FlxSprite(-600, 140, Paths.image(dir + "water"));
	water.scrollFactor.set(0.28, 0.28);
	water.scale.set(1, 1.9);
	add(water);

	var clusterhand = makeStageAnim(-730, -265, dir + "clusterhand", "za hando glitch", 24, true, 0.3, 0.3);
	add(clusterhand);

	var ground = new FlxSprite(-1200, 300, Paths.image(dir + "ground"));
	ground.scrollFactor.set(0.97, 0.97);
	ground.scale.set(1.4, 1.4);
	ground.updateHitbox();
	add(ground);

	lionSpr = makeStageAnim(1220, 55, dir + "lion", "lion", 24, false, 0.28, 0.28);
	add(lionSpr);

	var stevensword = makeStageAnim(590, 135, dir + "stevensword", "sword glitch", 24, true, 1, 1);
	add(stevensword);

	var goofyAhhDarkness = makeStageAnim(-1300, 320, dir + "stevenbigpoolleft", "giant pool", 24, true, 1, 1, 1.4, 1.4);
	add(goofyAhhDarkness);
}

function beatHit(curBeat:Int) {
	if (curBeat % 2 == 0 && lionSpr != null && lionSpr.animation != null) {
		lionSpr.animation.play("idle", true);
	}
}