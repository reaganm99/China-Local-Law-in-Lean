import Std

/- 《铁岭市畜禽养殖污染防治条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-12
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市畜禽养殖污染防治条例»

/- 原文
第十四条　因畜牧业发展规划、国土空间规划调整以及划定禁止养殖区域，或者因对污染严重的畜禽养殖密集区域进行综合整治，确需关闭或者搬迁现有畜禽养殖场所，致使其遭受经济损失的，应当依法予以补偿。
-/

/- 行政补偿要件。符合本条列举事由且确需关闭或者搬迁现有场所，并因此遭受经济损失的，应依法补偿。 -/
def compensationRequired (statutoryCause closureNecessary relocationNecessary lossCaused : Bool) : Bool :=
  statutoryCause && (closureNecessary || relocationNecessary) && lossCaused

theorem compensationRequired_iff (statutoryCause closureNecessary relocationNecessary lossCaused : Bool) :
    compensationRequired statutoryCause closureNecessary relocationNecessary lossCaused = true ↔
      statutoryCause = true ∧
        (closureNecessary = true ∨ relocationNecessary = true) ∧ lossCaused = true := by
  simp [compensationRequired, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : compensationRequired true true false true = true := by decide
example : compensationRequired true false true true = true := by decide
example : compensationRequired true true false false = false := by decide
example : compensationRequired false true false true = false := by decide
example : compensationRequired true false false true = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市畜禽养殖污染防治条例»
