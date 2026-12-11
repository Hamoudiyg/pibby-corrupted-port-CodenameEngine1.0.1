import flixel.math.FlxMath;
import funkin.backend.shaders.CustomShader;

var timeVal:Float = 50;
var caAmount:Float = 0;
var amount:Float = 0;

var shader1:CustomShader;
var shader2:CustomShader;
var shader3:CustomShader;
var shadersAdded:Bool = false;

function stepHit(curStep:Int) {
	if (curStep == 1808 && !shadersAdded) {
		shadersAdded = true;

		shader1 = new CustomShader("Glitchy");
		shader2 = new CustomShader("shift glitch");
		shader3 = new CustomShader("chrom");

		shader1.AMT = 0;
		shader1.SPEED = 0;

		shader2.offsetIntensity = 0;
		shader2.noiseQuality = 100;

		shader3.amount = 0;

		camGame.addShader(shader1);
		camGame.addShader(shader2);
		camGame.addShader(shader3);

		camHUD.addShader(shader1);
		camHUD.addShader(shader2);
		camHUD.addShader(shader3);
	} else if (curStep == 1953 && shader3 != null) {
		caAmount = 0;
		amount = 0;
		shader3.amount = 0;
	}
}

function beatHit(curBeat:Int) {
	if (curStep > 1808 && curStep <= 1952) {
		if (curBeat % 8 == 6) {
			timeVal = 5;
			caAmount = 3;
		}

		if (curBeat % 8 == 0) {
			timeVal = 0.1;
			caAmount = 0;
		}
	}
}

function onDadHit(event) {
	var noteType = event.noteType ?? (event.note != null ? event.note.noteType : null);
	if (noteType == "glitch_note") {
		caAmount = 0;
		amount = 0;
		if (shader3 != null) shader3.amount = 0;
	}
}

function update(elapsed:Float) {
	if (curStep >= 1808 && curStep <= 1952) {
		var t = FlxMath.bound(elapsed * 10 / timeVal, 0, 500);
		amount = FlxMath.lerp(amount, caAmount + 0.000001, t);
		if (shader3 != null) {
			shader3.amount = amount;
		}
	}
}