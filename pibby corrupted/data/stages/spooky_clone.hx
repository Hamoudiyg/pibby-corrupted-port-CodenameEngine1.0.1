import flixel.FlxG;
import flixel.FlxMath;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.game.PlayState;
import openfl.display.BlendMode;

var halloweenBG:FlxSprite;
var spookyBG:FlxSprite;
var halloweenWhite:FlxSprite;

var chrColorOffsets:Array<String> = ["redOffset", "greenOffset", "blueOffset"];
var lightningStrikeBeat:Int = 0;
var lightningOffset:Int = 8;

var fuckVal:Float = -255;
var fuck2Val:Float = -50;
var isSpookedSong:Bool = false;

function create() {
	FlxG.sound.cache(Paths.sound("thunder_1"));
	FlxG.sound.cache(Paths.sound("thunder_2"));

	isSpookedSong = (PlayState.SONG != null && PlayState.SONG.meta != null && PlayState.SONG.meta.name != null)
		? (PlayState.SONG.meta.name.toLowerCase() == "spooked")
		: false;

	halloweenBG = new FlxSprite(-200, -50);
	halloweenBG.frames = Paths.getSparrowAtlas("halloween_bg");
	if (halloweenBG.frames != null) {
		halloweenBG.animation.addByPrefix("idle", "halloweem bg0", 24, false);
		halloweenBG.animation.addByPrefix("thunder", "halloweem bg lightning strike", 24, false);
		halloweenBG.animation.play("idle");
	}
	add(halloweenBG);

	spookyBG = new FlxSprite(50, 0);
	spookyBG.frames = Paths.getSparrowAtlas("backgrounds/spookybg/SpookyBG");
	if (spookyBG.frames != null) {
		spookyBG.animation.addByPrefix("idle", "SpookyBG", 24, true);
		spookyBG.animation.play("idle");
	}
	add(spookyBG);

	var wWidth:Int = halloweenBG != null ? Std.int(halloweenBG.width) : 1280;
	var wHeight:Int = halloweenBG != null ? Std.int(halloweenBG.height) : 720;
	halloweenWhite = new FlxSprite(-200, -50).makeGraphic(wWidth > 0 ? wWidth : 1280, wHeight > 0 ? wHeight : 720, 0xFFFFFFFF);
	halloweenWhite.blend = BlendMode.ADD;
	halloweenWhite.alpha = 0;
	add(halloweenWhite);
}

function postCreate() {
	if (halloweenWhite != null) {
		halloweenWhite.alpha = 0;
	}
}

function beatHit(curBeat:Int) {
	var gbgSpr = PlayState.instance != null ? Reflect.getProperty(PlayState.instance, "gbgSpr") : null;
	var gbgVisible:Bool = (gbgSpr != null) ? gbgSpr.visible : false;

	if (FlxG.random.bool(10)
		&& curBeat > lightningStrikeBeat + lightningOffset
		&& halloweenBG != null
		&& halloweenBG.alpha == 1
		&& halloweenBG.visible
		&& camGame.alpha == 1
		&& camGame.visible
		&& !gbgVisible)
	{
		lightningStrikeBeat = curBeat;
		lightningOffset = FlxG.random.int(8, 24);

		if (halloweenBG.animation != null) {
			halloweenBG.animation.play("thunder", true);
		}
		FlxG.sound.play(Paths.sound("thunder_" + FlxG.random.int(1, 2)), 1);

		if (halloweenWhite != null) {
			halloweenWhite.alpha = 0.4;
			FlxTween.tween(halloweenWhite, {alpha: 0.5}, 0.075, {
				onComplete: function(_) {
					FlxTween.tween(halloweenWhite, {alpha: 0}, 0.25, {ease: FlxEase.linear});
				}
			});
		}

		if (curStep > 127 && curStep < 240 && isSpookedSong) {
			fuckVal = 255;
			fuck2Val = 255;
		}
	}
}

function applyCharOffsets(target:Dynamic, val:Float) {
	if (target == null || target.colorTransform == null) return;
	for (prop in chrColorOffsets) {
		Reflect.setProperty(target.colorTransform, prop, val);
	}
}

function postUpdate(elapsed:Float) {
	if (curStep > 127 && curStep < 240 && isSpookedSong) {
		applyCharOffsets(dad, fuckVal);
		applyCharOffsets(boyfriend, fuckVal);
		applyCharOffsets(spookyBG, fuckVal);
		applyCharOffsets(halloweenBG, fuck2Val);
	}
}

function update(elapsed:Float) {
	if (curStep > 127 && curStep < 240 && isSpookedSong) {
		var t:Float = FlxMath.bound(elapsed * 7, 0, 500);
		fuckVal = FlxMath.lerp(fuckVal, -255, t);
		fuck2Val = FlxMath.lerp(fuck2Val, -50, t);
	}
}