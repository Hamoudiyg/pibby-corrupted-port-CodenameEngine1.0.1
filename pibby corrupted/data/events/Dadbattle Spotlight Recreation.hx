import flixel.FlxG;
import flixel.FlxSprite;
import flixel.math.FlxRandom;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;
import openfl.display.BlendMode;

var folder:String = "backgrounds/bfbg/";
var smokeX:Float = -1550;
var smokeY:Float = 660;
var offsetX:Float = 200;

var lightOffsetXDad:Float = 0;
var lightOffsetYDad:Float = -200;
var lightOffsetXBF:Float = 0;
var lightOffsetYBF:Float = -50;
var lightOffsetXGF:Float = 0;
var lightOffsetYGF:Float = 10;

var colorHex:String = "";
var who:String = "gf";
var defaultedCameraZoom:Float = 1.0;

var phillyGlowBlack:FlxSprite;
var dadbattleLightEvent:FlxSprite;
var smoke1:FlxSprite;
var smoke2:FlxSprite;
var rng:FlxRandom = new FlxRandom();

function create() {
	var curStage:String = stage != null ? stage.stageName : "";
	if (curStage == "customstagehere") {
		lightOffsetXBF = 240;
		colorHex = "FFFF00";
	}

	phillyGlowBlack = new FlxSprite(FlxG.width * -0.5, FlxG.height * -0.5).makeGraphic(FlxG.width * 2, FlxG.height * 2, 0xFF000000);
	phillyGlowBlack.visible = false;
	phillyGlowBlack.alpha = 0.25;
	add(phillyGlowBlack);

	var spotColor:Int = (colorHex != "") ? Std.parseInt("0xFF" + colorHex) : 0xFFFFFFFF;
	dadbattleLightEvent = new FlxSprite(0, 0, Paths.image(folder + "spotlight"));
	dadbattleLightEvent.scale.y = 0.7;
	dadbattleLightEvent.antialiasing = true;
	dadbattleLightEvent.alpha = 0.375;
	dadbattleLightEvent.blend = BlendMode.ADD;
	dadbattleLightEvent.color = spotColor;
	dadbattleLightEvent.visible = false;
	dadbattleLightEvent.updateHitbox();
	add(dadbattleLightEvent);

	smoke1 = new FlxSprite(smokeX + offsetX, smokeY + rng.float(-20, 20), Paths.image(folder + "smoke"));
	smoke1.setGraphicSize(Std.int(smoke1.width * rng.float(1.1, 1.22)), Std.int(smoke1.height));
	smoke1.updateHitbox();
	smoke1.alpha = 0.7;
	smoke1.blend = BlendMode.ADD;
	smoke1.visible = false;
	add(smoke1);

	smoke2 = new FlxSprite(-smokeX + offsetX, smokeY + rng.float(-20, 20), Paths.image(folder + "smoke"));
	smoke2.setGraphicSize(Std.int(smoke2.width * rng.float(1.1, 1.22)), Std.int(smoke2.height));
	smoke2.updateHitbox();
	smoke2.alpha = 0.7;
	smoke2.flipX = true;
	smoke2.blend = BlendMode.ADD;
	smoke2.visible = false;
	add(smoke2);

	defaultedCameraZoom = defaultCamZoom;
}

function getCharByTag(tag:String) {
	return switch (tag) {
		case "dad": dad;
		case "boyfriend": boyfriend;
		case "gf": gf;
		default: gf;
	};
}

function onEvent(event) {
	if (event.event.name != "Dadbattle Spotlight Recreation") return;
	var val:Int = Std.parseInt(Std.string(event.event.params[0] ?? "0"));
	if (Math.isNaN(val)) val = 0;

	var lightOffsetX:Float = 0;
	var lightOffsetY:Float = 0;

	if (val == 0) {
		phillyGlowBlack.visible = false;
		dadbattleLightEvent.visible = false;
		defaultCamZoom = defaultedCameraZoom;

		FlxTween.tween(smoke1, {alpha: 0}, 1, {
			ease: FlxEase.linear,
			onComplete: function(_) {
				smoke1.visible = false;
				smoke1.alpha = 0.7;
			}
		});
		FlxTween.tween(smoke2, {alpha: 0}, 1, {
			ease: FlxEase.linear,
			onComplete: function(_) {
				smoke2.visible = false;
				smoke2.alpha = 0.7;
			}
		});

		smoke1.velocity.x = 0;
		smoke2.velocity.x = 0;
		smoke1.setPosition(smokeX + offsetX, smokeY);
		smoke2.setPosition(-smokeX + offsetX, smokeY);
	} else if (val == 1) {
		phillyGlowBlack.visible = true;
		dadbattleLightEvent.visible = true;
		smoke1.velocity.x = rng.float(15, 22);
		smoke2.velocity.x = rng.float(-15, -22);
		smoke1.visible = true;
		smoke2.visible = true;
		defaultCamZoom = defaultedCameraZoom + 0.12;
	}

	if (val == 2) {
		who = "dad";
		lightOffsetX = lightOffsetXDad;
		lightOffsetY = lightOffsetYDad;
	} else if (val == 3) {
		who = "boyfriend";
		lightOffsetX = lightOffsetXBF;
		lightOffsetY = lightOffsetYBF;
	} else if (val == 4) {
		who = "gf";
		lightOffsetX = lightOffsetXGF;
		lightOffsetY = lightOffsetYGF;
	}

	if (val > 0) {
		dadbattleLightEvent.alpha = 0;
		if (val > 1) {
			new FlxTimer().start(0.12, function(_) {
				dadbattleLightEvent.alpha = 0.375;
			});
		}
		var targetChar = getCharByTag(who);
		if (targetChar != null) {
			var midX:Float = targetChar.getMidpoint().x;
			dadbattleLightEvent.setPosition((midX - dadbattleLightEvent.width / 2) + lightOffsetX, (targetChar.y + targetChar.height - dadbattleLightEvent.height) + lightOffsetY);
		}
	}
}