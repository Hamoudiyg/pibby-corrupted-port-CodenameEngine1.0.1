import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

var followCam:Bool = false;
var camX:Float = 1300;
var camY:Float = 600;

var gameAlphaTween:FlxTween;
var hudAlphaTween:FlxTween;

function tweenCams(targetAlpha:Float, duration:Float) {
	if (gameAlphaTween != null) gameAlphaTween.cancel();
	if (hudAlphaTween != null) hudAlphaTween.cancel();

	gameAlphaTween = FlxTween.tween(camGame, {alpha: targetAlpha}, duration, {ease: FlxEase.expoOut});
	hudAlphaTween = FlxTween.tween(camHUD, {alpha: targetAlpha}, duration, {ease: FlxEase.expoOut});
}

function create() {
	camGame.alpha = 0;
	camHUD.alpha = 0;
}

function stepHit(curStep:Int) {
	if (curStep == 540 || curStep == 924 || curStep == 1564) {
		tweenCams(0, 0.5);
	} else if (curStep == 544 || curStep == 928 || curStep == 1568) {
		tweenCams(1, 1);
	}
}

function onEvent(event) {
	var eventName = event.event.name;
	var v1 = event.event.params[0];

	if (eventName == "camera_target") {
		followCam = (v1 == "all");
	} else if (eventName == "GBG") {
		var lab = stage != null ? stage.getSprite("laboratory") : null;
		if (lab != null) {
			lab.visible = (v1 != "on");
		}
	}
}

function update(elapsed:Float) {
	if (followCam) {
		camFollow.setPosition(camX, camY);
	}
}