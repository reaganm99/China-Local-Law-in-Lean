import Std

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-11-25，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国妇女权益保障法》规定»

/- 原文
第十六条　农村妇女在土地承包、集体经济组织收益分配、土地征收征用补偿费和安置补助费分配以及宅基地使用、农村社会保障、农村合作医疗等方面，享有与男子平等的权利；不得以妇女未婚、结婚、离婚、丧偶等为由，通过村民会议、村民代表会议决定或者村规民约等形式侵害妇女的上述权利。
-/

/- 农村妇女土地承包权保护。以婚姻状况为由通过村民会议决定侵害农村妇女土地承包权的行为被禁止 -/
def prohibitedLandDecision (maritalGround villageDecision harmsLandRight : Bool) : Bool :=
  maritalGround && villageDecision && harmsLandRight

theorem maritalGroundVillageDecisionProhibited :
    prohibitedLandDecision true true true = true := by decide

example : prohibitedLandDecision false true true = false := by decide
example : prohibitedLandDecision true true false = false := by decide

/- 原文
第二十三条　违反本规定，侵害妇女合法权益的，依照《中华人民共和国妇女权益保障法》和有关法律、法规的规定处理。
-/

/- 侵害权益的处理依据。同时构成违反本规定和侵害妇女合法权益的，按妇女权益保障法及有关法律法规处理 -/
def governingLawApplies (violatesProvision infringesProtectedRights : Bool) : Bool :=
  violatesProvision && infringesProtectedRights

theorem violationWithInfringementTriggersReferral :
    governingLawApplies true true = true := by decide

example : governingLawApplies false true = false := by decide
example : governingLawApplies true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国妇女权益保障法》规定»
