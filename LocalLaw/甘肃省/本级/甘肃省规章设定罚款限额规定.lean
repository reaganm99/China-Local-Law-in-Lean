import Std

/- 《甘肃省规章设定罚款限额规定》
甘肃省人民代表大会常务委员会 · 索引公布日 2018-03-30，施行日 2018-03-30
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163052aaefd3d39
-/

namespace LocalLaw.«甘肃省».«本级».«甘肃省规章设定罚款限额规定»

/- 原文
第二条　省人民政府制定规章，市（州）人民政府制定涉及城乡建设与管理、环境保护、历史文化保护等方面事项的规章设定罚款，适用本规定。
-/

/- 罚款设定规则适用范围。省政府规章适用，市（州）政府规章须涉及法定方面事项 -/
inductive RuleMaker where
  | province
  | municipality
  | other

def fineRulesApply (maker : RuleMaker) (coveredSubject setsFine : Bool) : Bool :=
  match maker with
  | .province => setsFine
  | .municipality => coveredSubject && setsFine
  | .other => false

theorem coveredMunicipalFine :
    fineRulesApply .municipality true true = true := rfl

example : fineRulesApply .province false true = true := by decide
example : fineRulesApply .municipality false true = false := by decide

/- 原文
第三条　省人民政府制定规章，市（州）人民政府制定涉及城乡建设与管理、环境保护、历史文化保护等方面事项的规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定；对违反行政管理秩序的行为，尚未制定法律、法规的可以设定罚款，设定罚款的限额为三万元。但对涉及公共安全、生态环境保护、有限自然资源开发利用以及关系公民人身健康、生命财产安全方面的违反行政管理秩序的行为，可以设定不超过十万元的罚款。
-/

/- 尚无法律法规时的罚款设定限额。违反行政管理秩序的行为一般以三万元为上限，列举的特殊领域以十万元为上限 -/
def newFineWithinCeiling (violatesAdministrativeOrder hasExistingLaw specialSubject : Bool)
    (amountYuan : Nat) : Bool :=
  violatesAdministrativeOrder && !hasExistingLaw &&
    decide (amountYuan ≤ if specialSubject then 100000 else 30000)

theorem specialCeilingDistinction :
    newFineWithinCeiling true false true 100000 = true ∧
    newFineWithinCeiling true false false 100000 = false := by decide

example : newFineWithinCeiling true false false 30000 = true := by decide
example : newFineWithinCeiling true false true 100001 = false := by decide
example : newFineWithinCeiling true true false 30000 = false := by decide

end LocalLaw.«甘肃省».«本级».«甘肃省规章设定罚款限额规定»
