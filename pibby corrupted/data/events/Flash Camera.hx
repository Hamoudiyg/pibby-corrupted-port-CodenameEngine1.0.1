import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import openfl.display.BlendMode;

var flashSpr:FlxSprite;
var flashCamTween:FlxTween;

function onEvent(event) {
	if (event.event.name != "Flash Camera") return;
	var dur:Float = Std.parseFloat(Std.string(event.event.params[0] ?? "0.5"));
	var v2Str:String = Std.string(event.event.params[1] ?? "");
	var startAlpha:Float = (v2Str == "") ? 1.0 : Std.parseFloat(v2Str);
	if (Math.isNaN(dur)) dur = 0.5;
	if (Math.isNaN(startAlpha)) startAlpha = 1.0;

	if (flashSpr != null) {
		remove(flashSpr, true);
		flashSpr.destroy();
	}

	flashSpr = new FlxSprite(-2, -2).makeGraphic(FlxG.width + 4, FlxG.height + 4, 0xFFFFFFFF);
	flashSpr.cameras = [camHUD];
	flashSpr.blend = BlendMode.ADD;
	flashSpr.alpha = startAlpha;
	add(flashSpr);

	if (flashCamTween != null) flashCamTween.cancel();
	flashCamTween = FlxTween.tween(flashSpr, {alpha: 0}, dur, {ease: FlxEase.linear});
}