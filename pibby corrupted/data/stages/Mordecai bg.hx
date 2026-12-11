import flixel.FlxSprite;

var bgScale:Float = 1.2;

function create() {
	var bg = new FlxSprite(0, 0, Paths.image("backgrounds/Mordecaibg/park"));
	bg.scale.set(bgScale, bgScale);
	bg.updateHitbox();
	add(bg);

	var bg2 = new FlxSprite(780, 735);
	bg2.frames = Paths.getSparrowAtlas("backgrounds/Mordecaibg/GlitchCart");
	if (bg2.frames != null) {
		bg2.animation.addByPrefix("idle", "GlitchOnCart", 24, true);
		bg2.animation.play("idle");
	}
	bg2.scale.set(bgScale, bgScale);
	bg2.updateHitbox();
	add(bg2);

	var bg3 = new FlxSprite(-45, 1150);
	bg3.frames = Paths.getSparrowAtlas("backgrounds/Mordecaibg/glitchy");
	if (bg3.frames != null) {
		bg3.animation.addByPrefix("idle", "puddle", 24, true);
		bg3.animation.play("idle");
	}
	bg3.scale.set(bgScale, bgScale);
	bg3.updateHitbox();
	add(bg3);
}