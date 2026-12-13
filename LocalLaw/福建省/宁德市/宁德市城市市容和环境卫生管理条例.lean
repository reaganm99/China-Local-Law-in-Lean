import Std

/- 《宁德市城市市容和环境卫生管理条例》
宁德市人民代表大会常务委员会 · 索引公布日 2020-10-09，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市城市市容和环境卫生管理条例»

/- 原文
第三十八条　市、县（市、区）人民政府根据本行政区域的实际情况，制定燃放烟花爆竹管理规定，明确限制或者禁止燃放烟花爆竹的时间、区域和种类。
-/

/- 地方政府制定管理规定的程序和内容要素。市、县级政府依据行政区域实际情况制定规定，并明确管制时间、区域和种类 -/
inductive RulemakingGovernment where
  | city | county | other

def managementRuleMeetsRequirements (government : RulemakingGovernment)
    (reflectsLocalCircumstances specifiesTime specifiesArea specifiesKind : Bool) : Bool :=
  match government with
  | .city | .county => reflectsLocalCircumstances && specifiesTime && specifiesArea && specifiesKind
  | .other => false

theorem missingAreaFailsRequirements (government : RulemakingGovernment)
    (localCircumstances time kind : Bool) :
    managementRuleMeetsRequirements government localCircumstances time false kind = false := by
  cases government <;> simp [managementRuleMeetsRequirements]

example : managementRuleMeetsRequirements .county true true true true = true := by decide
example : managementRuleMeetsRequirements .other true true true true = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市城市市容和环境卫生管理条例»
