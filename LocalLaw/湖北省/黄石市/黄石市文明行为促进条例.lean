import Std

/- 《黄石市文明行为促进条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市文明行为促进条例»

/- 原文
第九条　公民应当注重文明礼仪，自觉遵守下列规定：
（一）衣着得体，不在公共场所袒胸赤膊；
（二）不说脏话粗话，不在公共场所喧哗；
（三）等候服务依次排队；
（四）礼让和帮助老、弱、病、残、孕、幼；
（五）在公共场所进行娱乐、健身等活动，应当遵守噪声污染防治有关规定，不得干扰他人正常生活；
（六）不酗酒、闹酒；
（七）不参与色情、赌博、涉毒、封建迷信等活动；
（八）法律法规的其他规定。
-/

/- 第五项。在公共场所娱乐、健身等活动须遵守噪声污染防治规定且不得干扰他人正常生活。 -/
def activityNoiseComplies (publicActivity compliesWithNoiseRules disturbsNormalLife : Bool) : Bool :=
  !publicActivity || (compliesWithNoiseRules && !disturbsNormalLife)

theorem disruptionViolatesActivityRule (complies : Bool) :
    activityNoiseComplies true complies true = false := by
  cases complies <;> rfl

example : activityNoiseComplies true true false = true := rfl
example : activityNoiseComplies true false false = false := rfl

/- 原文
第十条　公民应当讲究公共卫生，自觉遵守下列规定：
（一）不随地吐痰、便溺；
（二）不乱扔生活垃圾，按规定分类投放；
（三）不在禁止吸烟的公共场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病外出时佩戴口罩；
（五）不非法买卖、食用野生动物及其制品；
（六）法律法规的其他规定。
-/

/- 第三项。禁烟公共场所不得吸烟。在非禁烟场所吸烟须合理避开他人。 -/
def smokingRuleComplies (smokes prohibitedPublicLocation reasonablyAvoidsOthers : Bool) : Bool :=
  !smokes || (!prohibitedPublicLocation && reasonablyAvoidsOthers)

theorem avoidanceDoesNotPermitProhibitedSmoking (avoids : Bool) :
    smokingRuleComplies true true avoids = false := rfl

example : smokingRuleComplies true false true = true := rfl
example : smokingRuleComplies true false false = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市文明行为促进条例»
