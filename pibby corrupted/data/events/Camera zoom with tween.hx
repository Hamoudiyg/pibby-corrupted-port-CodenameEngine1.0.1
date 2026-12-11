import flixel.FlxG;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import funkin.game.PlayState;

var lockCam:Bool = false;
var zoomTween:FlxTween;

function getEase(name:String) {
	if (name == null) return FlxEase.linear;
	return switch (StringTools.trim(name).toLowerCase()) {
		case "linear": FlxEase.linear;
		case "sinein": FlxEase.sineIn;
		case "sineout": FlxEase.sineOut;
		case "sineinout": FlxEase.sineInOut;
		case "expoin": FlxEase.expoIn;
		case "expoout": FlxEase.expoOut;
		case "expoinout": FlxEase.expoInOut;
		case "quadin": FlxEase.quadIn;
		case "quadout": FlxEase.quadOut;
		case "quadinout": FlxEase.quadInOut;
		default: FlxEase.linear;
	};
}

function onEvent(event) {
	if (event.event.name != "Camera zoom with tween") return;
	var p1:Array<String> = Std.string(event.event.params[0] ?? "").split(",");
	var p2:Array<String> = Std.string(event.event.params[1] ?? "").split(",");

	var easeType = getEase(p1[0]);
	var duration:Float = Std.parseFloat(p2[0] ?? "0.5");
	var targetZoom:Float = Std.parseFloat(p2[1] ?? Std.string(defaultCamZoom));
	if (Math.isNaN(duration)) duration = 0.5;
	if (Math.isNaN(targetZoom)) targetZoom = defaultCamZoom;

	if (zoomTween != null) zoomTween.cancel();
	defaultCamZoom = targetZoom;
	lockCam = true;

	zoomTween = FlxTween.tween(camGame, {zoom: targetZoom}, duration, {
		ease: easeType,
		onComplete: function(_) {
			lockCam = false;
		}
	});
}

function postUpdate(elapsed:Float) {
	if (PlayState.SONG != null && PlayState.SONG.meta != null && PlayState.SONG.meta.name == "Familiar") return;
	if (lockCam && camZooming) {
		camZooming = false;
	} else if (!lockCam && !camZooming) {
		camZooming = true;
	}
}