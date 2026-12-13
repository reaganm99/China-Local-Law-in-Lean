import Std

/- 条文只译明示的法律条件。适用事实与专业结论由外部提供。
省略号标明未引录部分。示例只测试所述分支，不作个案认定。 -/

namespace LocalLaw.Supplement

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第十四条（节选）　作业人员应当具备下列技术能力：……（一）……（二）……（三）……
三项资格结论的并列关系
只组合按原条三项分别给出的外部资格结论。任何一项明确未满足即有缺项，全部肯定才齐备，其他情形保持待核。
-/
def check_b2d3751c88c0_14 (a b c : Option Bool) : Option Bool :=
  if a = some false ∨ b = some false ∨ c = some false then some false
  else if a = some true ∧ b = some true ∧ c = some true then some true
  else none

theorem rule_b2d3751c88c0_14 (a b c : Option Bool) :
    (check_b2d3751c88c0_14 a b c = some true ↔ a = some true ∧ b = some true ∧ c = some true) ∧
    (check_b2d3751c88c0_14 a b c = some false ↔ a = some false ∨ b = some false ∨ c = some false) := by
  constructor
  · constructor
    · intro h
      unfold check_b2d3751c88c0_14 at h
      split at h
      · contradiction
      · split at h
        · assumption
        · contradiction
    · rintro ⟨rfl, rfl, rfl⟩
      decide
  · unfold check_b2d3751c88c0_14
    split
    · simp_all
    · split <;> simp_all
example : check_b2d3751c88c0_14 (some true) (some true) (some true) = some true := by decide
example : check_b2d3751c88c0_14 (some true) none (some true) = none := by decide
example : check_b2d3751c88c0_14 none (some false) (some true) = some false := by decide
example : check_b2d3751c88c0_14 (some false) none none = some false := by decide
example : check_b2d3751c88c0_14 (some true) (some true) (some false) = some false := by decide

end LocalLaw.Supplement
