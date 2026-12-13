import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第九条（节选）　广播电台等传播媒介发布的音频广告播放前应当有"广告时段"等语音提示，电视台、互联网、报刊等传播媒介发布的视频、图片、文字广告应当显著标明"广告"字样，以使消费者辨明其为广告。
不同广告媒介的可辨识提示
-/
-- 音频须事前语音提示，视频图片文字须显著标明广告字样，按单一发布形式核对。
def appliesTo_78669e779933_9 (audio priorVoiceNotice video image textAd prominentWrittenLabel : Bool) : Bool :=
  (audio && priorVoiceNotice) || ((video || image || textAd) && prominentWrittenLabel)
theorem rule_78669e779933_9 : appliesTo_78669e779933_9 false false false false true true = true ∧ appliesTo_78669e779933_9 false true false false false false = false := by decide
example : appliesTo_78669e779933_9 false false false false true true = true := by decide
example : appliesTo_78669e779933_9 false false false true false true = true := by decide
example : appliesTo_78669e779933_9 false false true false false true = true := by decide
example : appliesTo_78669e779933_9 true true false false false false = true := by decide
example : appliesTo_78669e779933_9 false true false false false false = false := by decide
example : appliesTo_78669e779933_9 true false false false false false = false := by decide
example : appliesTo_78669e779933_9 false false false false false true = false := by decide
example : appliesTo_78669e779933_9 false false false false true false = false := by decide

end LocalLaw.Supplement
