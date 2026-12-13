import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十五条（节选）　在推进移风易俗、树立文明新风方面，倡导下列文明行为：（一）崇尚节俭，举办婚宴、寿宴、乔迁宴、弥月宴、升学宴等注重文明内涵，喜事简办；（二）践行厚养薄葬，绿色殡葬，文明祭奠，环保祭祀；（三）不参与封建迷信、非法宗教活动，抵制各类邪教组织；崇尚科学，抵制腐朽落后文化，培养文明健康的生活方式；（四）其他推进移风易俗、树立文明新风行为。
列举事项的分项归属
-/
def check_f9df0532b0de_25 : Rule :=
  ⟨"在推进移风易俗、树立文明新风方面，倡导下列文明行为：", .candidate, ["崇尚节俭，举办婚宴、寿宴、乔迁宴、弥月宴、升学宴等注重文明内涵，喜事简办", "践行厚养薄葬，绿色殡葬，文明祭奠，环保祭祀", "不参与封建迷信、非法宗教活动，抵制各类邪教组织；崇尚科学，抵制腐朽落后文化，培养文明健康的生活方式", "其他推进移风易俗、树立文明新风行为"]⟩
theorem rule_f9df0532b0de_25 (e : Evidence) :
    confirmed check_f9df0532b0de_25 e = true ↔ e.sameCase = true ∧ e.common check_f9df0532b0de_25.head = .yes ∧
      (∃ s ∈ check_f9df0532b0de_25.items, matched check_f9df0532b0de_25 e s = true) ∧
      (requiresAll check_f9df0532b0de_25.mode = true → ∀ s ∈ check_f9df0532b0de_25.items, accounted check_f9df0532b0de_25 e s = true) :=
  confirmed_iff check_f9df0532b0de_25 e
set_option maxRecDepth 4096 in
example : tests check_f9df0532b0de_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
