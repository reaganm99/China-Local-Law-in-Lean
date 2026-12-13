import Std

/- 《山西省实施《中华人民共和国土地管理法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国土地管理法》办法»

/- 原文
第十八条　禁止在下列区域开垦耕地：
（一）生态保护红线、森林、草原、湿地、河道湖区等范围内；
（二）严重沙化、水土流失严重、生态脆弱、污染严重难以恢复的区域内；
（三）二十五度以上陡坡地、重要水源地十五度以上坡地；
（四）法律、法规禁止的其他区域。
-/

/- 开垦耕地的坡度禁限。坡度禁项按二十五度和重要水源地十五度两个含本数门槛判断，坡度以整数百分之一度输入 -/
def slopeProhibitsReclamation (hundredthsOfDegree : Nat)
    (importantWaterSource : Bool) : Bool :=
  decide (2500 ≤ hundredthsOfDegree) ||
    (importantWaterSource && decide (1500 ≤ hundredthsOfDegree))

theorem intermediateSlopeDependsOnWaterSource (slope : Nat) (important : Bool)
    (lower : 1500 ≤ slope) (upper : slope < 2500) :
    slopeProhibitsReclamation slope important = important := by
  simp [slopeProhibitsReclamation, lower, Nat.not_le.mpr upper]

example : slopeProhibitsReclamation 1500 true = true := by decide
example : slopeProhibitsReclamation 1500 false = false := by decide
example : slopeProhibitsReclamation 2500 false = true := by decide

/- 原文
第二十八条　拟征收土地的所有权人、使用权人应当在公告载明的办理补偿登记期限内，持不动产权属证明等材料办理补偿登记。未在规定期限内办理补偿登记的，以土地现状调查结果作为征地补偿安置依据。
-/

/- 征地补偿登记。拟征收土地的所有权人和使用权人未在公告期限内完成登记时，以土地现状调查结果作为补偿安置依据 -/
def usesSurveyForCompensation (isLandRightHolder : Bool) (deadline : Nat)
    (registrationDay : Option Nat) : Bool :=
  isLandRightHolder &&
    match registrationDay with
    | none => true
    | some day => decide (deadline < day)

theorem lateRegistrationUsesSurvey (deadline day : Nat) (late : deadline < day) :
    usesSurveyForCompensation true deadline (some day) = true := by
  simp [usesSurveyForCompensation, late]

example : usesSurveyForCompensation true 10 (some 11) = true := by decide
example : usesSurveyForCompensation true 10 (some 10) = false := by decide
example : usesSurveyForCompensation true 10 none = true := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国土地管理法》办法»
