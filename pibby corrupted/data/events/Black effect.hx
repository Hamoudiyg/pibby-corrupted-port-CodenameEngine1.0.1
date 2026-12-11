import flixel.FlxG;
import flixel.FlxSprite;
import flixel.tweens.FlxTween;
import openfl.display.BlendMode;

var flashBla:FlxSprite;
var flashTween:FlxTween;

function create() {
	flashBla = new FlxSprite(-2, -2).makeGraphic(FlxG.width + 4, FlxG.height + 4, 0xFFFFFFFF);
	flashBla.cameras = [camHUD];
	flashBla.blend = BlendMode.SUBTRACT;
	flashBla.alpha = 0;
	add(flashBla);
}

function onEvent(event) {
	if (event.event.name != "Black effect") return;
	var dur:Float = Std.parseFloat(Std.string(event.event.params[0]));
	if (Math.isNaN(dur)) dur = 0.5;

	if (flashTween != null) flashTween.cancel();
	flashBla.alpha = 1;
	flashTween = FlxTween.tween(flashBla, {alpha: 0}, dur);
}