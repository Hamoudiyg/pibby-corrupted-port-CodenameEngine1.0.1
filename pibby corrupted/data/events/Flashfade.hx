import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

var ffadeSpr:FlxSprite;
var fadeOutSpeed:Float = 0.5;

function create() {
	ffadeSpr = new FlxSprite(-2, -2).makeGraphic(FlxG.width + 4, FlxG.height + 4, 0xFFFFFFFF);
	ffadeSpr.alpha = 0;
	ffadeSpr.cameras = [camHUD];
	add(ffadeSpr);
}

function onEvent(event) {
	if (event.event.name != "Flashfade") return;
	var fadeInDur:Float = Std.parseFloat(Std.string(event.event.params[0] ?? "0.5"));
	var outSpd:Float = Std.parseFloat(Std.string(event.event.params[1] ?? "0.5"));
	if (Math.isNaN(fadeInDur)) fadeInDur = 0.5;
	if (!Math.isNaN(outSpd)) fadeOutSpeed = outSpd;

	FlxTween.tween(ffadeSpr, {alpha: 1}, fadeInDur, {
		ease: FlxEase.linear,
		onComplete: function(_) {
			FlxTween.tween(ffadeSpr, {alpha: 0}, fadeOutSpeed, {ease: FlxEase.linear});
		}
	});
}