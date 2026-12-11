var origDadX:Float = 0;
var origDadY:Float = 0;
var origBfX:Float = 0;
var origBfY:Float = 0;
var origGfX:Float = 0;
var origGfY:Float = 0;

function grabCamOrigins() {
	if (dad != null && dad.cameraPosition != null) {
		origDadX = dad.cameraPosition[0];
		origDadY = dad.cameraPosition[1];
	}
	if (boyfriend != null && boyfriend.cameraPosition != null) {
		origBfX = boyfriend.cameraPosition[0];
		origBfY = boyfriend.cameraPosition[1];
	}
	if (gf != null && gf.cameraPosition != null) {
		origGfX = gf.cameraPosition[0];
		origGfY = gf.cameraPosition[1];
	}
}

function postCreate() {
	grabCamOrigins();
}

function onEvent(event) {
	var evName:String = event.event.name;
	if (evName == "change_camera_pos" || evName == "change camera pos") {
		var v1:String = Std.string(event.event.params[0] ?? "");
		var v2:Float = Std.parseFloat(Std.string(event.event.params[1] ?? "0"));
		if (Math.isNaN(v2)) v2 = 0;

		if (v1 == "x,dad" && dad != null) dad.cameraPosition[0] = origDadX + v2;
		else if (v1 == "x,bf" && boyfriend != null) boyfriend.cameraPosition[0] = origBfX + v2;
		else if (v1 == "x,gf" && gf != null) gf.cameraPosition[0] = origGfX + v2;
		else if (v1 == "y,dad" && dad != null) dad.cameraPosition[1] = origDadY + v2;
		else if (v1 == "y,bf" && boyfriend != null) boyfriend.cameraPosition[1] = origBfY + v2;
		else if (v1 == "y,gf" && gf != null) gf.cameraPosition[1] = origGfY + v2;
	} else if (evName == "Change Character") {
		grabCamOrigins();
	}
}