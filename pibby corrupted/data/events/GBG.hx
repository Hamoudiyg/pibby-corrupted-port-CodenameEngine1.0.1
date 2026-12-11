import flixel.FlxG;
import flixel.addons.display.FlxBackdrop;
import funkin.backend.shaders.CustomShader;
import funkin.game.PlayState;

var gbgSpr:FlxBackdrop;
var gbgShader:CustomShader;
var hideHudTags:Array<String> = ["iconP1", "iconP2", "scoreTxt", "healthBar", "healthBarBG", "timeBar", "timeBarBG", "timeTxt"];

function create() {
	gbgSpr = new FlxBackdrop(Paths.image("Glitch_Bg"));
	gbgSpr.frames = Paths.getSparrowAtlas("Glitch_Bg");
	if (gbgSpr.frames != null) {
		gbgSpr.animation.addByPrefix("idle", "Bg Glitch", 24, true);
		gbgSpr.animation.play("idle");
	}
	gbgSpr.scale.set(2.5, 2.5);
	gbgSpr.scrollFactor.set(0, 0);
	gbgSpr.screenCenter();

	gbgShader = new CustomShader("saturation");
	gbgShader.contrast = 1;
	gbgShader.saturation = 2;
	gbgShader.brightness = 0;
	gbgSpr.shader = gbgShader;

	gbgSpr.visible = false;
	insert(members.indexOf(boyfriendGroup) > 0 ? members.indexOf(boyfriendGroup) : 1, gbgSpr);
}

function rgbToHex(rgb:Array<Int>):Int {
	if (rgb == null || rgb.length < 3) return 0xFFFFFF;
	return (rgb[0] << 16) + (rgb[1] << 8) + rgb[2];
}

function getChars():Array<Dynamic> {
	var list:Array<Dynamic> = [];
	if (dad != null) list.push(dad);
	if (boyfriend != null) list.push(boyfriend);
	if (gf != null) list.push(gf);
	return list;
}

function setHudVisible(vis:Bool) {
	for (tag in hideHudTags) {
		var obj = Reflect.getProperty(PlayState.instance, tag);
		if (obj != null) obj.visible = vis;
	}
}

function onEvent(event) {
	if (event.event.name != "GBG") return;
	var v1:String = Std.string(event.event.params[0]);

	if (v1 == "on") {
		if (gbgSpr != null) gbgSpr.visible = true;
		setHudVisible(false);
		for (c in getChars()) {
			if (c != null && c.colorTransform != null && c.healthColorArray != null) {
				c.colorTransform.color = rgbToHex(c.healthColorArray);
			}
		}
	} else if (v1 == "off") {
		if (gbgSpr != null) gbgSpr.visible = false;
		setHudVisible(true);
		for (c in getChars()) {
			if (c != null) {
				c.colorTransform = new openfl.geom.ColorTransform();
			}
		}
	}
}