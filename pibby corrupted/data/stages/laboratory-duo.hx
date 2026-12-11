import flixel.FlxSprite;
import funkin.game.PlayState;
import openfl.geom.ColorTransform;

var labDuoSpr:FlxSprite;
var pibbySpr:FlxSprite;
var mechanicTags:Array<String> = ["JH1", "JH2", "JM1", "JM2", "JM3"];

function create() {
	labDuoSpr = new FlxSprite(-170, -300, Paths.image("backgrounds/finnbg/laboratory"));
	labDuoSpr.scale.set(1.2, 1.2);
	labDuoSpr.updateHitbox();
	add(labDuoSpr);

	pibbySpr = new FlxSprite(2130, 610);
	pibbySpr.frames = Paths.getSparrowAtlas("characters/GFS/pibby");
	if (pibbySpr.frames != null) {
		pibbySpr.animation.addByPrefix("idle", "Pibby idle", 24, false);
	}
	add(pibbySpr);

	var pibbyIdx = members.indexOf(pibbySpr);
	if (pibbyIdx >= 0 && pibbyIdx != 10 && 10 < members.length) {
		remove(pibbySpr, false);
		insert(10, pibbySpr);
	}
}

function beatHit(curBeat:Int) {
	if (curBeat % 2 == 0 && pibbySpr != null && pibbySpr.animation != null) {
		pibbySpr.animation.play("idle", true);
	}
}

function rgbToHex(rgb:Array<Int>):Int {
	if (rgb == null || rgb.length < 3) return 0xFFFFFF;
	return (rgb[0] << 16) + (rgb[1] << 8) + rgb[2];
}

function resetObjColor(obj:Dynamic) {
	if (obj == null) return;
	obj.colorTransform = new ColorTransform();
	var oldAlpha:Float = obj.alpha;
	obj.alpha = 0;
	obj.alpha = oldAlpha;
}

function onEvent(event) {
	if (event.event.name != "GBG") return;
	var v1:String = Std.string(event.event.params[0] ?? "");

	if (v1 == "on") {
		var dadHex:Int = (dad != null && dad.healthColorArray != null) ? rgbToHex(dad.healthColorArray) : 0xFFFFFF;
		for (tag in mechanicTags) {
			var spr = PlayState.instance != null ? Reflect.getProperty(PlayState.instance, tag) : null;
			if (spr != null && spr.colorTransform != null) {
				spr.colorTransform.color = dadHex;
			}
		}
		if (pibbySpr != null && pibbySpr.colorTransform != null) {
			pibbySpr.colorTransform.color = 0xEA68FE;
		}
		if (gf != null && gf.colorTransform != null) {
			gf.colorTransform.color = 0xFFFFFF;
		}
	} else if (v1 == "off") {
		for (tag in mechanicTags) {
			var spr = PlayState.instance != null ? Reflect.getProperty(PlayState.instance, tag) : null;
			resetObjColor(spr);
		}
		resetObjColor(pibbySpr);
		resetObjColor(gf);
	}
}