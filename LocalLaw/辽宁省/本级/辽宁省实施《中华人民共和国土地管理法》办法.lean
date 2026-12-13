import Std

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国土地管理法》办法»

/- 原文
第十七条　农民集体所有土地被依法征收的土地所有权人、使用权人应当在征地补偿安置协议或者征地补偿安置决定规定的期限内交出土地，被征地的农村集体经济组织应当与市、县（区）人民政府办理相关手续。拒不交出土地的，由市、县（区）人民政府责令限期交出土地。
-/

/- 第三句。依法征收农民集体所有土地后，拒不交地由市、县（区）人民政府责令限期交地。 -/
def mustOrderLandHandover (lawfulCollectiveLandTaking refusesHandover : Bool) : Bool :=
  lawfulCollectiveLandTaking && refusesHandover

theorem lawfulTakingAndRefusalTriggerOrder
    (lawfulCollectiveLandTaking refusesHandover : Bool) :
    mustOrderLandHandover lawfulCollectiveLandTaking refusesHandover = true ↔
      lawfulCollectiveLandTaking = true ∧ refusesHandover = true := by
  cases lawfulCollectiveLandTaking <;> cases refusesHandover <;> decide

example : mustOrderLandHandover true true = true := by decide
example : mustOrderLandHandover true false = false := by decide

/- 原文
第二十一条　符合下列条件之一的，可以申请宅基地：
（一）农村村民户无宅基地的；
（二）农村村民户除父母身边留一子女外，其他成年子女确需分户，以及三代以上同住一处并且已有宅基地人均建筑面积低于二十平方米的；
（三）回乡落户的复退军人和回乡定居的华侨以及港澳台同胞，需要建住宅而无宅基地的；
（四）宅基地影响村镇建设规划被收回的；
（五）其他依法可以申请宅基地的。
-/

/- 第二项中同住面积情形。三代以上同住一处且已有宅基地人均建筑面积低于二十平方米。 -/
def meetsSharedResidenceBranch
    (generations totalSquareMetres residents : Nat) : Bool :=
  decide (3 ≤ generations ∧ 0 < residents ∧ totalSquareMetres < 20 * residents)

theorem twentySquareMetresExcludesSharedResidenceBranch (generations residents : Nat) :
    meetsSharedResidenceBranch generations (20 * residents) residents = false := by
  simp [meetsSharedResidenceBranch]

example : meetsSharedResidenceBranch 3 59 3 = true := by decide
example : meetsSharedResidenceBranch 3 60 3 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国土地管理法》办法»
