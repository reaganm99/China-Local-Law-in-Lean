import Std

/- 《辽宁省规章设定罚款限额规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-05-24，施行日 2023-05-24
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省规章设定罚款限额规定»

/- 原文
第二条　省和设区的市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款数额，适用本规定。
-/

/- 规章罚款限额的适用范围。制定主体限省人民政府或设区的市人民政府，且规章为违反行政管理秩序的行为设定罚款。 -/
inductive RuleMaker where
  | provincialGovernment | prefecturalCityGovernment | other

def fineLimitRuleApplies (maker : RuleMaker) (administrativeOrderViolation setsFine : Bool) : Bool :=
  match maker with
  | .provincialGovernment | .prefecturalCityGovernment =>
      administrativeOrderViolation && setsFine
  | .other => false

theorem prefecturalCityFineProvisionApplies :
    fineLimitRuleApplies .prefecturalCityGovernment true true = true := rfl

example : fineLimitRuleApplies .provincialGovernment true true = true := rfl
example : fineLimitRuleApplies .other true true = false := rfl
example : fineLimitRuleApplies .prefecturalCityGovernment true false = false := rfl

/- 原文
第三条　规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定。
尚未制定法律、法规，因行政管理迫切需要依法先以规章设定罚款的，设定的罚款数额不得超过十万元，且不得超过法律、法规对相似违法行为的罚款数额;涉及公民生命健康安全、金融安全的，设定的罚款数额最高不得超过二十万元。
-/

/- 尚无法律法规且不涉及特别安全事项时的罚款限额。未制定法律法规且确有行政管理迫切需要依法先以规章设罚时，普通情形同时受十万元及相似违法行为法定罚款数额约束。相似行为及法定数额由外部确认。 -/
def ordinaryUrgentFineConditions
    (noExistingLawOrRegulation urgentLawfulNeed specialSafetyMatter : Bool)
    (amount comparableStatutoryFine : Nat) : Prop :=
  noExistingLawOrRegulation = true ∧ urgentLawfulNeed = true ∧
    specialSafetyMatter = false ∧ amount ≤ 100000 ∧ amount ≤ comparableStatutoryFine

theorem ordinaryFineRequiresBothCaps {noLaw urgent safety : Bool} {amount comparable : Nat}
    (h : ordinaryUrgentFineConditions noLaw urgent safety amount comparable) :
    amount ≤ 100000 ∧ amount ≤ comparable := h.2.2.2

example : ordinaryUrgentFineConditions true true false 95000 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 95001 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 100001 120000 := by
  unfold ordinaryUrgentFineConditions
  decide

/- 原文
第四条　规章设定罚款数额，应当遵循公正、公开原则，注重保护公民、法人或者其他组织的合法权益，保障行政机关依法有效实施行政管理，坚持以事实为依据、过罚相当，根据违反行政管理秩序行为的事实、性质、情节以及社会危害程度，在罚款限额规定的范围内，科学、合理地设定不同数额的罚款。
-/

/- 罚款数额设定时的考量因素与限额。仅刻画在罚款限额范围内并基于事实、性质、情节及社会危害程度的要求。各考量是否落实及适用限额由外部确认。 -/
def fineAssessmentFactors
    (facts nature circumstances socialHarm : Bool) (amount applicableCap : Nat) : Bool :=
  facts && nature && circumstances && socialHarm && decide (amount ≤ applicableCap)

theorem fineAssessmentRequiresSocialHarm (amount applicableCap : Nat) :
    fineAssessmentFactors true true true false amount applicableCap = false := rfl

example : fineAssessmentFactors true true true true 100 100 = true := rfl
example : fineAssessmentFactors true true false true 100 100 = false := rfl
example : fineAssessmentFactors true true true true 101 100 = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省规章设定罚款限额规定»
