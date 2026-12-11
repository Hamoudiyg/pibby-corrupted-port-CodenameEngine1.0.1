import flixel.FlxSprite;

var dir:String = "backgrounds/spongebob/";
var garySpr:FlxSprite;

function makeSpAnim(x:Float, y:Float, asset:String, animPrefix:String, fps:Int, loop:Bool, scaleFactor:Float = 1.65):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(asset);
	if (spr.frames != null) {
		spr.animation.addByPrefix("idle", animPrefix, fps, loop);
		spr.animation.play("idle");
	}
	spr.scale.set(scaleFactor, scaleFactor);
	spr.updateHitbox();
	spr.scrollFactor.set(0.95, 0.95);
	return spr;
}

function create() {
	var bg = new FlxSprite(-400, -380, Paths.image(dir + "sp_house_bg_final_bg"));
	bg.scale.set(1.35, 1.35);
	bg.updateHitbox();
	bg.scrollFactor.set(0.95, 0.95);
	add(bg);

	garySpr = makeSpAnim(900, 560, dir + "GaryAnims", "Gary Anim", 24, false, 1.65);
	add(garySpr);

	add(makeSpAnim(910, 660, dir + "GlitchBehindChair", "GlitchBehindChair", 40, true));
	add(makeSpAnim(-150, 210, dir + "GlitchInFishEye", "GlitchInFishEye", 40, true));
	add(makeSpAnim(-370, 230, dir + "GlitchInFishMouth", "GlitchInFishMouth", 30, true));
	add(makeSpAnim(320, 230, dir + "GlitchOnDaFishTail", "GlitchOnDaFishTail", 30, true));
	add(makeSpAnim(1520, -300, dir + "GlitchOnDaCeiling", "GlitchOnDaCeiling", 30, true));
	add(makeSpAnim(1210, 280, dir + "GlitchOnDaChair", "GlitchOnDaChair ", 30, true));
	add(makeSpAnim(1080, 705, dir + "GlitchOnDaSeat", "GlitchOnDaSeat", 30, true));
	add(makeSpAnim(520, 630, dir + "GlitchUnderDoor", "GlitchUnderDoor", 30, true));
	add(makeSpAnim(700, 50, dir + "GlitchOnDaMiddleWall", "GlitchOnDaMiddleWall", 30, true));
	add(makeSpAnim(-120, -190, dir + "GlitchOnDaLeftWall", "GlitchOnDaLeftWall", 30, true));

	var jellyCoords:Array<Array<Float>> = [
		[200, 200],
		[700, 250],
		[1000, 200],
		[1300, 250]
	];
	for (i in 0...4) {
		var idx = i + 1;
		add(makeSpAnim(jellyCoords[i][0], jellyCoords[i][1], dir + "JellyDance" + idx, "JellyDance" + idx, 24, true));
	}

	var gangCoords:Array<Float> = [-200, 500, 1200];
	for (xPos in gangCoords) {
		add(makeSpAnim(xPos, 0, dir + "Jelly Gang", "Jelly gang", 24, true));
	}
}

function beatHit(curBeat:Int) {
	if (curBeat % 2 == 0 && garySpr != null && garySpr.animation != null) {
		garySpr.animation.play("idle", true);
	}
}