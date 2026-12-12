import Std

/- 《河南省规章设定罚款限额规定》
河南省人民代表大会常务委员会 · 索引公布日 2016-03-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec13092bc6
-/

namespace LocalLaw.«河南省».«本级».«河南省规章设定罚款限额规定»

/- 原文
第三条　省人民政府、设区的市人民政府制定规章对违反行政管理秩序的行为设定罚款的限额为五万元。但对违反公共安全、人身财产安全、生态环境保护、有限自然资源开发利用方面行政管理秩序的行为，可以设定不超过二十万元的罚款。
-/

/- 规定罚款限额。省和设区的市政府规章通常以五万元为限，列明的四类事项以二十万元为限。 -/
inductive RegulatedMatter where
  | publicSafety | personalPropertySafety | ecology | limitedResources | ordinary

def fineLimit : RegulatedMatter → Nat
  | .publicSafety | .personalPropertySafety | .ecology | .limitedResources => 200000
  | .ordinary => 50000

def withinFineLimit (matter : RegulatedMatter) (yuan : Nat) : Prop :=
  yuan ≤ fineLimit matter

theorem higherFineRequiresException (matter : RegulatedMatter) (yuan : Nat)
    (aboveOrdinaryLimit : 50000 < yuan) (within : withinFineLimit matter yuan) :
    matter ≠ .ordinary ∧ yuan ≤ 200000 := by
  change yuan ≤ fineLimit matter at within
  cases matter <;> simp_all [fineLimit]
  omega

example : withinFineLimit .ecology 200000 := by
  unfold withinFineLimit fineLimit
  decide

example : ¬ withinFineLimit .ordinary 50001 := by
  unfold withinFineLimit fineLimit
  decide

/- 原文
第四条　省人民政府、设区的市人民政府制定规章时，应当在规定的罚款限额内，遵循过罚相当原则，根据违法行为的事实、性质、情节以及社会危害程度等因素，设定合理的罚款幅度。
省人民政府、设区的市人民政府的行政执法机关应当根据规章设定的罚款建立健全具体的行政裁量权基准制度，细化、量化罚款裁量标准。
-/

/- 规章罚款幅度与执法裁量基准。罚款幅度应在限额内并遵循过罚相当原则，结合事实、性质、情节和社会危害程度等因素。行政执法机关应细化和量化罚款裁量标准。 -/
def fineRuleChecks (matter : RegulatedMatter) (upperYuan : Nat)
    (proportionate facts nature circumstances socialHarm detailed quantified : Bool) : Prop :=
  withinFineLimit matter upperYuan ∧ proportionate = true ∧ facts = true ∧
    nature = true ∧ circumstances = true ∧ socialHarm = true ∧
    detailed = true ∧ quantified = true

theorem excessiveRangeFails (matter : RegulatedMatter) (upperYuan : Nat)
    (exceeds : fineLimit matter < upperYuan) :
    ¬ fineRuleChecks matter upperYuan true true true true true true true := by
  intro checked
  exact (Nat.not_le_of_gt exceeds) checked.1

example : fineRuleChecks .ordinary 50000 true true true true true true true := by
  unfold fineRuleChecks withinFineLimit fineLimit
  decide

example : ¬ fineRuleChecks .ordinary 50000 true true true true true true false := by
  unfold fineRuleChecks withinFineLimit fineLimit
  decide

end LocalLaw.«河南省».«本级».«河南省规章设定罚款限额规定»
