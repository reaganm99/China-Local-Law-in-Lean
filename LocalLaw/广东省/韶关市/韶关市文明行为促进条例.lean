import Std

/- 《韶关市文明行为促进条例》
韶关市人民代表大会常务委员会 · 索引公布日 2020-08-04，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市文明行为促进条例»

/- 原文
第八条　文明行为促进是全社会的共同责任。任何组织或者个人应当结合自身实际，积极参与文明行为促进工作。
2.  文明行为规范
-/

/- 组织和个人。组织与个人均负参与义务，参与方式应结合自身实际。 -/
inductive Art8Participant where
  | organization | individual

def art8Complies (_ : Art8Participant) (participates fitsCircumstances : Bool) : Bool :=
  participates && fitsCircumstances

theorem organizationsAndIndividualsMustParticipate (actor : Art8Participant)
    (fitsCircumstances : Bool) : art8Complies actor false fitsCircumstances = false := by
  rfl

example : art8Complies .organization true true = true := by decide
example : art8Complies .individual true false = false := by decide

/- 原文
第十三条　公民应当爱护公共环境，自觉遵守下列文明行为规范：
1.  不大声喧哗、争吵、谩骂；
（二）不采摘花草、践踏公共绿地、花圃等；
（三）不占用公共场所，不损坏公用设施，不躺卧公共座椅；
（四）不在办公楼道、电梯等公共场所内吸烟；
（五）不违规摆设摊点、占道经营；
（六）其他公共环境文明行为。
-/

/- 公共环境文明行为中列明的五项。以不喧哗争吵谩骂、不破坏花草绿地、不侵占破坏公共设施及躺卧座椅、不在所列公共场所内吸烟、不违规设摊经营的分项判断作为输入。 -/
def art13Complies (avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending : Bool) : Bool :=
  avoidsDisturbance && protectsGreenery && respectsPublicSpace && avoidsIndoorSmoking && avoidsUnauthorizedVending

theorem publicEnvironmentRequiresQuiet (avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending : Bool)
    (h : art13Complies avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending = true) : avoidsDisturbance = true := by
  simp only [art13Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : art13Complies true true true true true = true := by decide
example : art13Complies false true true true true = false := by decide

/- 原文
第十四条　公民应当维护公共卫生，自觉遵守下列文明行为规范：
（一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病的外出时应当佩戴口罩；
（二）文明如厕，维护公共厕所的清洁卫生；
（三）遛狗时应当使用牵引绳，给犬只佩戴嘴套，主动避让行人，并即时清理其排泄物；
（四）其他公共卫生文明行为。
-/

/- 第三项遛犬规范。遛犬应使用牵引绳、给犬只佩戴嘴套、主动避让行人并即时清理排泄物。 -/
def art14Complies (usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately : Bool) : Bool :=
  usesLeash && usesMuzzle && yieldsToPedestrians && cleansUpImmediately

theorem dogWalkingRequiresLeash (usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately : Bool)
    (h : art14Complies usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately = true) : usesLeash = true := by
  simp only [art14Complies, Bool.and_eq_true] at h
  exact h.1.1.1

example : art14Complies true true true true = true := by decide
example : art14Complies false true true true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市文明行为促进条例»
