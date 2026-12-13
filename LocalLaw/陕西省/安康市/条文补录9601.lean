import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第三条（节选）　12345热线工作应当坚持以人民为中心的发展思想，遵循党委领导、政府负责、部门协同、公众参与、主动治理的工作原则。
核对同一事项的多项行动记录
-/
def check_59eb8441898c_3 : Rule :=
  ⟨"12345热线工作应当", ["坚持以人民为中心的发展思想", "遵循党委领导、政府负责、部门协同、公众参与、主动治理的工作原则"]⟩
theorem rule_59eb8441898c_3 (e : Evidence) :
    (review check_59eb8441898c_3 e = .supported ↔
      check_59eb8441898c_3.actions ≠ [] ∧ e.scope check_59eb8441898c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_59eb8441898c_3.actions, e.action s = .yes) ∧
    (review check_59eb8441898c_3 e = .gap ↔
      check_59eb8441898c_3.actions ≠ [] ∧ e.scope check_59eb8441898c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_59eb8441898c_3.actions, e.action s = .no) :=
  outcomes check_59eb8441898c_3 e
example : tests check_59eb8441898c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第十二条（节选）　家庭应当增强劳动安全意识，做好中小学生家庭劳动安全保障。
核对同一事项的多项行动记录
-/
def check_5861900f2674_12 : Rule :=
  ⟨"家庭应当", ["增强劳动安全意识", "做好中小学生家庭劳动安全保障"]⟩
theorem rule_5861900f2674_12 (e : Evidence) :
    (review check_5861900f2674_12 e = .supported ↔
      check_5861900f2674_12.actions ≠ [] ∧ e.scope check_5861900f2674_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5861900f2674_12.actions, e.action s = .yes) ∧
    (review check_5861900f2674_12 e = .gap ↔
      check_5861900f2674_12.actions ≠ [] ∧ e.scope check_5861900f2674_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5861900f2674_12.actions, e.action s = .no) :=
  outcomes check_5861900f2674_12 e
example : tests check_5861900f2674_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十二条（节选）　在历史文化街区的核心保护范围内进行建设活动的，自然资源等主管部门在核发建设工程规划许可证、乡村建设规划许可证前，应当依法进行审查，并征求历史文化街区保护主管部门和文物保护主管部门的意见。
核对同一事项的多项行动记录
-/
def check_32044757cabb_22 : Rule :=
  ⟨"在历史文化街区的核心保护范围内进行建设活动的，自然资源等主管部门在核发建设工程规划许可证、乡村建设规划许可证前，应当", ["依法进行审查", "并征求历史文化街区保护主管部门和文物保护主管部门的意见"]⟩
theorem rule_32044757cabb_22 (e : Evidence) :
    (review check_32044757cabb_22 e = .supported ↔
      check_32044757cabb_22.actions ≠ [] ∧ e.scope check_32044757cabb_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_32044757cabb_22.actions, e.action s = .yes) ∧
    (review check_32044757cabb_22 e = .gap ↔
      check_32044757cabb_22.actions ≠ [] ∧ e.scope check_32044757cabb_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_32044757cabb_22.actions, e.action s = .no) :=
  outcomes check_32044757cabb_22 e
example : tests check_32044757cabb_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第三条（节选）　文明行为促进工作应当坚持以习近平新时代中国特色社会主义思想为指导，坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则。
核对同一事项的多项行动记录
-/
def check_a08ed858e78d_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、奖励与惩戒相结合的原则"]⟩
theorem rule_a08ed858e78d_3 (e : Evidence) :
    (review check_a08ed858e78d_3 e = .supported ↔
      check_a08ed858e78d_3.actions ≠ [] ∧ e.scope check_a08ed858e78d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a08ed858e78d_3.actions, e.action s = .yes) ∧
    (review check_a08ed858e78d_3 e = .gap ↔
      check_a08ed858e78d_3.actions ≠ [] ∧ e.scope check_a08ed858e78d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a08ed858e78d_3.actions, e.action s = .no) :=
  outcomes check_a08ed858e78d_3 e
example : tests check_a08ed858e78d_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
