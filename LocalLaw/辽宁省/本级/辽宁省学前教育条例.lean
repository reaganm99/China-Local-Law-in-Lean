import Std

/- 《辽宁省学前教育条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-01-10，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省学前教育条例»

/- 原文
第十二条　设立幼儿园，应当具备下列基本条件：
1.  有符合规定的组织机构和章程；
2.  有符合规定的园长、教师、保育、卫生保健、保安等人员；
3.  有符合规定标准的保育教育场所以及设施、设备等；
4.  有必备的办学资金和稳定的经费来源；
5.  国家和省规定的其他办学条件。
-/

/- 幼儿园设立的基本办学条件。机构及章程、合规人员、合规场所设施设备、资金及稳定经费来源、国家和省规定的其他条件须同时具备。 -/
def basicKindergartenConditions
    (organizationAndCharter staff premisesAndEquipment funds stableFunding otherConditions : Bool) : Bool :=
  organizationAndCharter && staff && premisesAndEquipment && funds && stableFunding && otherConditions

theorem missingStableFundingFails
    (organizationAndCharter staff premisesAndEquipment funds otherConditions : Bool) :
    basicKindergartenConditions organizationAndCharter staff premisesAndEquipment funds
      false otherConditions = false := by
  simp [basicKindergartenConditions]

example : basicKindergartenConditions true true true true true true = true := by decide
example : basicKindergartenConditions true true true true false true = false := by decide

/- 原文
第四十九条　对三周岁以下幼儿实施保育教育，参照本条例执行。
-/

/- 三周岁以下幼儿参照执行的适用范围。对三周岁以下幼儿实施保育教育参照本条例执行，以整月年龄表示三周岁界限。 -/
def referenceRuleApplies (ageMonths : Nat) (providesCareEducation : Bool) : Bool :=
  decide (ageMonths < 36) && providesCareEducation

theorem thirdBirthdayOutsideReferenceRule (providesCareEducation : Bool) :
    referenceRuleApplies 36 providesCareEducation = false := by
  cases providesCareEducation <;> decide

example : referenceRuleApplies 35 true = true := by decide
example : referenceRuleApplies 35 false = false := by decide
example : referenceRuleApplies 36 true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省学前教育条例»
