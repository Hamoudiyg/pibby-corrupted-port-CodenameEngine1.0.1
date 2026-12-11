import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.game.PlayState;

var dir:String = "backgrounds/williebg/Wille_BG_";
var bgSprites:Array<FlxSprite> = [];
var bg6:FlxSprite;
var bg7:FlxSprite;
var bg8:FlxSprite;
var vig:FlxSprite;

function makeWillieAnim(x:Float, y:Float, idx:Int, animName:String, fps:Int = 24, loop:Bool = true, angleVal:Float = 0):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(dir + idx);
	if (spr.frames != null) {
		spr.animation.addByPrefix("Idle", animName, fps, loop);
		spr.animation.play("Idle");
	}
	spr.angle = angleVal;
	return spr;
}

function startVigOut() {
	if (vig == null) return;
	FlxTween.tween(vig, {alpha: 0.1}, 0.1, {
		onComplete: function(_) {
			startVigIn();
		}
	});
}

function startVigIn() {
	if (vig == null) return;
	FlxTween.tween(vig, {alpha: 0.4}, FlxG.random.float(0.05, 0.1), {
		onComplete: function(_) {
			startVigOut();
		}
	});
}

function startBoatUp() {
	if (bg6 == null) return;
	FlxTween.tween(bg6, {y: 50}, 1, {
		ease: FlxEase.sineInOut,
		onComplete: function(_) {
			startBoatDown();
		}
	});
}

function startBoatDown() {
	if (bg6 == null) return;
	FlxTween.tween(bg6, {y: 0}, 1, {
		ease: FlxEase.sineInOut,
		onComplete: function(_) {
			startBoatUp();
		}
	});
}

function create() {
	var bg1 = new FlxSprite(0, 0, Paths.image(dir + "1"));
	bg6 = new FlxSprite(0, 0, Paths.image(dir + "6"));
	var bg9 = new FlxSprite(1820, 1390, Paths.image(dir + "9"));

	var bg2 = makeWillieAnim(1690, 750, 2, "hill glitch", 24, true, 0);
	var bg3 = makeWillieAnim(2390, 710, 3, "bush_goop", 24, true, 0);
	var bg4 = makeWillieAnim(1365, 930, 4, "birds", 24, true, 0);
	var bg5 = makeWillieAnim(-20, 205, 5, "bird", 24, true, 0);
	bg7 = makeWillieAnim(0, 1195, 7, "boat glitch", 24, true, 0);
	bg8 = makeWillieAnim(1635, 625, 8, "flag", 24, true, 35);
	var bg10 = makeWillieAnim(2600, 1470, 10, "fish", 24, true, 0);

	bgSprites = [bg1, bg2, bg3, bg4, bg5, bg6, bg7, bg8, bg9, bg10];

	for (spr in bgSprites) {
		if (spr == null) continue;
		spr.scale.set(1.2, 1.2);
		spr.updateHitbox();
		add(spr);
	}
}

function postCreate() {
	vig = new FlxSprite(0, 0, Paths.image("vig"));
	vig.cameras = [camHUD];
	vig.alpha = 0.3;
	add(vig);

	var vigIdx = members.indexOf(vig);
	if (vigIdx >= 0 && vigIdx != 30 && 30 < members.length) {
		remove(vig, false);
		insert(30, vig);
	}

	startVigOut();
	startBoatUp();
}

function postUpdate(elapsed:Float) {
	if (bg6 != null) {
		if (bg7 != null) bg7.y = bg6.y + 1200;
		if (bg8 != null) bg8.y = bg6.y + 625;
	}
}

function update(elapsed:Float) {
	if (PlayState.SONG != null && PlayState.SONG.notes != null && curBeat >= 0) {
		var secIdx:Int = Std.int(curStep / 16);
		var mustHit:Bool = (secIdx >= 0 && secIdx < PlayState.SONG.notes.length && PlayState.SONG.notes[secIdx] != null)
			? PlayState.SONG.notes[secIdx].mustHitSection
			: false;

		if (!mustHit && dad != null) {
			var mid = dad.getMidpoint();
			camFollow.setPosition(mid.x + 150 + dad.cameraPosition[0], mid.y - 100 + dad.cameraPosition[1]);
		}
	}
}