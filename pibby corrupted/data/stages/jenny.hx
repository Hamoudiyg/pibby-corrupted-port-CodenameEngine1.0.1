import flixel.FlxSprite;
import funkin.game.PlayState;

var dir:String = "backgrounds/jenny/";
var idfk:FlxSprite;
var smytus:FlxSprite;
var glen:FlxSprite;
var krakus:FlxSprite;
var tiger:FlxSprite;
var skinsuit:FlxSprite;

function makeJennyAnim(x:Float, y:Float, asset:String, prefix:String, fps:Int = 24, loop:Bool = true, flip:Bool = false):FlxSprite {
	var spr = new FlxSprite(x, y);
	spr.frames = Paths.getSparrowAtlas(asset);
	if (spr.frames != null) {
		spr.animation.addByPrefix("idle", prefix, fps, loop);
		spr.animation.play("idle");
	}
	spr.flipX = flip;
	return spr;
}

function create() {
	var bg = new FlxSprite(0, 0, Paths.image(dir + "bg"));
	bg.scale.set(2.2, 2.2);
	bg.updateHitbox();
	add(bg);

	add(makeJennyAnim(180, 100, dir + "HM", "bgM", 24, true));
	add(makeJennyAnim(180, 100, dir + "HR", "bgR", 24, true));
	add(makeJennyAnim(180, 0, dir + "LeavesL", "left_leaves", 24, true));
	add(makeJennyAnim(150, 150, dir + "LeavesR", "right_leaves", 24, true));

	skinsuit = makeJennyAnim(220, 370, dir + "skinsuit", "skinsuit", 24, true);
	add(skinsuit);

	var hl = new FlxSprite(180, 98, Paths.image(dir + "HL"));
	add(hl);

	tiger = makeJennyAnim(650, 450, dir + "tiger", "tiger", 24, true);
	add(tiger);

	krakus = makeJennyAnim(500, 600, dir + "krakus", "krakus", 24, true, true);
	add(krakus);

	glen = makeJennyAnim(410, 540, dir + "Glen", "glen", 24, true);
	add(glen);

	add(makeJennyAnim(300, 800, dir + "Tiff", "Tiff", 24, true));
	add(makeJennyAnim(480, 750, dir + "Brit", "Brit", 24, true));
	add(makeJennyAnim(2300, 1050, dir + "killgore", "killgore", 20, true));

	smytus = makeJennyAnim(1700, 500, dir + "smytus", "smytus", 24, true);
	add(smytus);

	idfk = makeJennyAnim(2200, 700, dir + "idfk", "idfk", 24, true);
	add(idfk);
}

function postCreate() {
	var songNameLower:String = (PlayState.SONG != null && PlayState.SONG.meta != null && PlayState.SONG.meta.name != null)
		? PlayState.SONG.meta.name.toLowerCase()
		: "";

	if (songNameLower == "malware") {
		if (idfk != null) idfk.visible = false;
		if (smytus != null) smytus.visible = false;
		if (glen != null) glen.visible = false;
		if (krakus != null) krakus.visible = false;
		if (tiger != null) tiger.visible = false;
		if (skinsuit != null) skinsuit.visible = false;
	}
}