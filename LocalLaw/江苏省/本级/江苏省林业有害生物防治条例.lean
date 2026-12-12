import Std

/- 《江苏省林业有害生物防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
-/

namespace LocalLaw.«江苏省».«本级».«江苏省林业有害生物防治条例»

/- 原文
第十一条　对在林业有害生物防治工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
-/

/- 表彰奖励。突出贡献者可以是单位或个人，表彰奖励须遵守国家和省有关规定 -/
inductive Contributor
  | organization
  | individual
  | other

def recognitionEligible (contributor : Contributor)
    (outstanding meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstanding && meetsNationalRules && meetsProvincialRules
  | .other => false

theorem individualEligibleForRecognition :
    recognitionEligible .individual true true true = true := rfl

example : recognitionEligible .organization true true true = true := rfl
example : recognitionEligible .individual true true false = false := rfl
example : recognitionEligible .organization false true true = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省林业有害生物防治条例»
