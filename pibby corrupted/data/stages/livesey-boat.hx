import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;

var dir:String = "backgrounds/ivashkaBG/second_song/";
var handSpr:FlxSprite;
var fireSpr:FlxSprite;
var floorSpr:FlxSprite;
var shakeHand:Bool = false;

function create() {
	var sky = new FlxSprite(-1000, -1000, Paths.image(dir + "sky"));
	sky.scrollFactor.set(0.11, 0.11);
	add(sky);

	var boat = new FlxSprite(0, 0, Paths.image(dir + "boatshit"));
	add(boat);

	var pirateCoords:Array<Array<Float>> = [
		[1050, 1470],
		[1950, 1580],
		[2280, 1700]
	];

	for (i in 0...3) {
		var p = new FlxSprite(pirateCoords[i][0], pirateCoords[i][1]);
		p.frames = Paths.getSparrowAtlas(dir + "pirate_" + (i + 1));
		if (p.frames != null) {
			p.animation.addByPrefix("idle", "pirate " + (i + 1) + " idle", 24, true);
			p.animation.play("idle");
		}
		p.scale.set(1.4, 1.4);
		p.updateHitbox();
		add(p);
	}

	var pillars = new FlxSprite(0, 0, Paths.image(dir + "pillars"));
	add(pillars);

	fireSpr = new FlxSprite(730, 900);
	fireSpr.frames = Paths.getSparrowAtlas(dir + "fire");
	if (fireSpr.frames != null) {
		fireSpr.animation.addByPrefix("idle", "fire", 24, true);
		fireSpr.animation.play("idle");
	}
	fireSpr.scale.set(0.7, 1);
	fireSpr.updateHitbox();
	fireSpr.visible = false;
	add(fireSpr);

	floorSpr = new FlxSprite(750, 2300, Paths.image(dir + "floor"));
	floorSpr.scale.set(1.6, 2);
	floorSpr.updateHitbox();
	floorSpr.visible = false;
	add(floorSpr);

	handSpr = new FlxSprite(1550, 2300, Paths.image(dir + "hand"));
	handSpr.scale.set(3.2, 3.2);
	handSpr.updateHitbox();
	handSpr.offset.set(0, 0);
	handSpr.visible = false;
	add(handSpr);
}

function beatHit(curBeat:Int) {
	if (curBeat % 2 == 0 && handSpr != null && handSpr.visible) {
		handSpr.y = 2320;
		FlxTween.tween(handSpr, {y: 2300}, 1, {ease: FlxEase.expoOut});
		shakeHand = true;
		new FlxTimer().start(0.2, function(_) {
			shakeHand = false;
			if (handSpr != null) handSpr.offset.set(0, 0);
		});
	}
}

function postUpdate(elapsed:Float) {
	if (shakeHand && handSpr != null) {
		handSpr.offset.set(FlxG.random.int(-3, 3), FlxG.random.int(-3, 3));
	}
}