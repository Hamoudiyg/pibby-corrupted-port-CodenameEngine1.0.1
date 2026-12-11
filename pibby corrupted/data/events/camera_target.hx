import flixel.util.FlxTimer;

var targetMode:String = "";
var savedCamSpeed:Float = 1;
var resetTimer:FlxTimer;

function onEvent(event) {
	if (event.event.name != "camera_target") return;
	var v1:String = Std.string(event.event.params[0] ?? "");
	var v2:String = Std.string(event.event.params[1] ?? "");

	targetMode = v1;

	if (v2 != "inst" && v2 != "") {
		var spd:Float = Std.parseFloat(v2);
		if (!Math.isNaN(spd)) {
			cameraSpeed = spd;
			savedCamSpeed = spd;
		}
	} else if (v2 == "inst") {
		savedCamSpeed = cameraSpeed;
		cameraSpeed = 10000;
		if (resetTimer != null) resetTimer.cancel();
		resetTimer = new FlxTimer().start(0.05, function(_) {
			cameraSpeed = savedCamSpeed;
		});
	}
}

function update(elapsed:Float) {
	if (targetMode == "bf" && boyfriend != null) {
		var mid = boyfriend.getMidpoint();
		camFollow.setPosition(mid.x - 100 - boyfriend.cameraPosition[0], mid.y - 100 + boyfriend.cameraPosition[1]);
	} else if (targetMode == "dad" && dad != null) {
		var mid = dad.getMidpoint();
		camFollow.setPosition(mid.x + 150 + dad.cameraPosition[0], mid.y - 100 + dad.cameraPosition[1]);
	} else if (targetMode == "gf" && gf != null) {
		var mid = gf.getMidpoint();
		camFollow.setPosition(mid.x + gf.cameraPosition[0], mid.y + gf.cameraPosition[1]);
	}
}