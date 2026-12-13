import Std

/- 《宣城市民宿促进条例》
宣城市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
-/

namespace LocalLaw.«安徽省».«宣城市».«宣城市民宿促进条例»

/- 原文
第十三条　市、县（市、区）有关主管部门应当优化民宿开办流程，提高办事效率，除国家和省有关规定外，不得增设开办民宿限制性条件。
-/

/- 开办限制性条件的增设。国家和省有关规定以外的民宿开办限制性条件不得增设。 -/
def newRestrictionProhibited (added nationalBasis provincialBasis : Bool) : Bool := added && !nationalBasis && !provincialBasis
theorem newRestrictionProhibited_rule (added nationalBasis provincialBasis : Bool) : newRestrictionProhibited added nationalBasis provincialBasis = true ↔ (added = true ∧ nationalBasis = false) ∧ provincialBasis = false := by simp [newRestrictionProhibited]
example : newRestrictionProhibited true false false = true := by decide
example : newRestrictionProhibited true false true = false := by decide

end LocalLaw.«安徽省».«宣城市».«宣城市民宿促进条例»
