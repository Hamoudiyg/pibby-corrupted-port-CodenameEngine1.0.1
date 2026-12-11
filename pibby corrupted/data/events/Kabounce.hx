import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.game.PlayState;

var toggleKabounce:Int = 0;
var barsKabounce:Int = 0;
var angleVal:Float = 0;
var intensityVal:Float = 0;
var bounceYVal:Float = 0;
var croSec:Float = 0.5;

var thickness:Float = 200;
var thickHalf:Float = 100;
var positionsY:Array<Float> = [720, -200];
var bar1:FlxSprite;
var bar2:FlxSprite;

var angleGameTween:FlxTween;
var angleHudTween:FlxTween;
var xGameTween:FlxTween;
var yHudTween:FlxTween;
var yHudBounceTween:FlxTween;

function parseNum(raw:String, fallback:Float):Float {
	if (raw == null || StringTools.trim(raw) == "") return fallback;
	var n:Float = Std.parseFloat(StringTools.trim(raw));
	return Math.isNaN(n) ? fallback : n;
}

function postCreate() {
	thickness = 200;
	thickHalf = thickness / 2;
	positionsY = [720, -thickness];

	bar1 = new FlxSprite(0, positionsY[0]).makeGraphic(1280, Std.int(thickness), 0xFF000000);
	bar1.cameras = [camHUD];
	bar1.visible = false;
	add(bar1);

	bar2 = new FlxSprite(0, positionsY[1]).makeGraphic(1280, Std.int(thickness), 0xFF000000);
	bar2.cameras = [camHUD];
	bar2.visible = false;
	add(bar2);
}

function onEvent(event) {
	if (event.event.name != "Kabounce") return;
	var p1:Array<String> = Std.string(event.event.params[0] ?? "").split(",");
	var p2:Array<String> = Std.string(event.event.params[1] ?? "").split(",");

	toggleKabounce = Std.int(parseNum(p1[0], 0));
	barsKabounce = Std.int(parseNum(p1[1], 0));

	angleVal = parseNum(p2[0], 0);
	intensityVal = parseNum(p2[1], 0);
	bounceYVal = parseNum(p2[2], 0);

	var moveTo:Array<Float> = [720 - thickHalf, -thickHalf];
	var barsArr:Array<FlxSprite> = [bar1, bar2];

	for (i in 0...2) {
		var b = barsArr[i];
		if (b == null) continue;
		if (barsKabounce == 1) {
			b.visible = true;
			FlxTween.tween(b, {y: moveTo[i]}, 2, {ease: FlxEase.circOut});
		} else {
			var idx = i;
			FlxTween.tween(b, {y: positionsY[idx]}, 2, {
				ease: FlxEase.circOut,
				onComplete: function(_) {
					if (barsKabounce != 1) {
						barsArr[idx].visible = false;
					}
				}
			});
		}
	}

	if (toggleKabounce == 0) {
		if (angleGameTween != null) angleGameTween.cancel();
		if (angleHudTween != null) angleHudTween.cancel();
		if (xGameTween != null) xGameTween.cancel();
		if (yHudTween != null) yHudTween.cancel();

		FlxTween.tween(camGame, {angle: 0}, croSec, {ease: FlxEase.cubeOut});
		FlxTween.tween(camHUD, {angle: 0}, croSec, {ease: FlxEase.cubeOut});
		FlxTween.tween(camGame, {x: 0}, croSec, {ease: FlxEase.linear});
		FlxTween.tween(camHUD, {x: 0}, croSec, {ease: FlxEase.linear});
	}
}

function beatHit(curBeat:Int) {
	croSec = crochet / 1000;
	if (toggleKabounce == 1) {
		var dirAngle:Float = (curBeat % 2 == 0) ? angleVal : -angleVal;

		camGame.angle = dirAngle * intensityVal;
		camHUD.angle = -dirAngle * intensityVal;

		angleGameTween = FlxTween.tween(camGame, {angle: dirAngle}, croSec);
		angleHudTween = FlxTween.tween(camHUD, {angle: -dirAngle}, croSec);
		yHudTween = FlxTween.tween(camHUD, {x: dirAngle * 8}, croSec, {ease: FlxEase.linear});
		xGameTween = FlxTween.tween(camGame, {x: -dirAngle * 8}, croSec, {ease: FlxEase.linear});

		yHudBounceTween = FlxTween.tween(camHUD, {y: -bounceYVal}, croSec * 0.5, {
			ease: FlxEase.cubeOut,
			onComplete: function(_) {
				FlxTween.tween(camHUD, {y: 0}, croSec * 0.5, {ease: FlxEase.cubeIn});
			}
		});

		if (PlayState.instance != null) {
			camGame.zoom += 0.02;
			camHUD.zoom += 0.05;
		}
	}
}