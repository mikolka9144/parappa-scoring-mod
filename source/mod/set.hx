package mod;

import funkin.modding.base.ScriptedMusicBeatSubState;
import flixel.FlxState;
import funkin.ui.Prompt;
import flixel.FlxG;
import flixel.util.FlxSave;
import funkin.modding.events.ScriptEvent;
import funkin.ui.options.PreferencesMenu;
import funkin.ui.options.OptionsState;
import funkin.modding.events.ScriptEvent.StateChangeScriptEvent;
import funkin.modding.module.Module;

class Sets extends Module
{
  var prompt:Prompt;
  var remap:String = "";

  override function onCreate(event:ScriptEvent)
  {
    if (FlxG.save.data.coolMode == null) FlxG.save.data.coolMode = true;
    if (FlxG.save.data.noteHit == null) FlxG.save.data.noteHit = false;
    if (FlxG.save.data.ReqGoodRank == null) FlxG.save.data.ReqGoodRank = true;
    if (FlxG.save.data.freestyleJudge == null) FlxG.save.data.freestyleJudge = true;
    if (FlxG.save.data.BreakGrading == null) FlxG.save.data.BreakGrading = true;

    if (FlxG.save.data.keyboard_indexReset == null) FlxG.save.data.keyboard_indexReset = 75; // FlxKey.K;
    if (FlxG.save.data.keyboard_indexHold == null) FlxG.save.data.keyboard_indexHold = 74; // FlxKey.J;

    super.onCreate(event);
  }

  override function onStateChangeEnd(ev:StateChangeScriptEvent)
  {
    super.onStateChangeEnd(ev);
    var state = ev.targetState;

    if (Std.isOfType(state, OptionsState))
    {
      var curState = cast(ev.targetState, OptionsState);
      var mainPage = cast(curState.currentPage, OptionsMenu);
      mainPage.items.resetItem("EXIT", "freestyle keybinds", function() {
        var subState = ScriptedMusicBeatSubState.init("RebindSubState");
        subState.closeCallback = () -> {
          mainPage.canExit = true;
          mainPage.items.active = true;
        }
        curState.openSubState(subState);
        mainPage.items.active = false;
        mainPage.canExit = false;
      });
      mainPage.items.byName["freestyle keybinds"].screenCenter(0x01);

      mainPage.createItem("EXIT", function() {
        mainPage.exit();
      });

      var controls:PreferencesMenu = cast(curState.pages.get("preferences"), PreferencesMenu); // this breaks on versions older than 0.4.1
      var tmp:PreferencesMenu = cast(curState.pages.get("preferences"), PreferencesMenu); // this breaks on versions older than 0.4.1

      tmp.createPrefItemCheckbox("Cool mode + freestyle", "", b -> {
        FlxG.save.data.coolMode = b;
      }, FlxG.save.data.coolMode);

      tmp.createPrefItemCheckbox("freestyle judgements", "", b -> {
        FlxG.save.data.freestyleJudge = b;
      }, FlxG.save.data.freestyleJudge);

      tmp.createPrefItemCheckbox("Require \"good\" to pass", "", b -> {
        FlxG.save.data.ReqGoodRank = b;
      }, FlxG.save.data.ReqGoodRank);

      tmp.createPrefItemCheckbox("Auditory Feedback", "", b -> {
        FlxG.save.data.noteHit = b;
      }, FlxG.save.data.noteHit);

      tmp.createPrefItemCheckbox("Break based grading", "", b -> {
        FlxG.save.data.BreakGrading = b;
      }, FlxG.save.data.BreakGrading);
    }
  }
}
