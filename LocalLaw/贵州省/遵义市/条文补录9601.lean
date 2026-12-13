import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四十三条（节选）　市、县级有关单位应当不断优化红色干部培训体系，开展红色文化培训内容研究，科学设置红色文化培训课程，推动红色文化培训产业有序发展。
核对同一事项的多项行动记录
-/
def check_44cd8f29d895_43 : Rule :=
  ⟨"市、县级有关单位应当", ["不断优化红色干部培训体系", "开展红色文化培训内容研究", "科学设置红色文化培训课程", "推动红色文化培训产业有序发展"]⟩
theorem rule_44cd8f29d895_43 (e : Evidence) :
    (review check_44cd8f29d895_43 e = .supported ↔
      check_44cd8f29d895_43.actions ≠ [] ∧ e.scope check_44cd8f29d895_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_44cd8f29d895_43.actions, e.action s = .yes) ∧
    (review check_44cd8f29d895_43 e = .gap ↔
      check_44cd8f29d895_43.actions ≠ [] ∧ e.scope check_44cd8f29d895_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_44cd8f29d895_43.actions, e.action s = .no) :=
  outcomes check_44cd8f29d895_43 e
example : tests check_44cd8f29d895_43 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第三条（节选）　现代山地特色高效农业促进工作应当坚持中国共产党的领导，坚持因地制宜、规划先行，坚持农民主体地位，坚持政府引导、市场主导、社会参与，坚持改革创新、融合发展，坚持绿色生态、安全高效。
核对同一事项的多项行动记录
-/
def check_6e353f3c5383_3 : Rule :=
  ⟨"现代山地特色高效农业促进工作应当", ["坚持中国共产党的领导", "坚持因地制宜、规划先行", "坚持农民主体地位", "坚持政府引导、市场主导、社会参与", "坚持改革创新、融合发展", "坚持绿色生态、安全高效"]⟩
theorem rule_6e353f3c5383_3 (e : Evidence) :
    (review check_6e353f3c5383_3 e = .supported ↔
      check_6e353f3c5383_3.actions ≠ [] ∧ e.scope check_6e353f3c5383_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e353f3c5383_3.actions, e.action s = .yes) ∧
    (review check_6e353f3c5383_3 e = .gap ↔
      check_6e353f3c5383_3.actions ≠ [] ∧ e.scope check_6e353f3c5383_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e353f3c5383_3.actions, e.action s = .no) :=
  outcomes check_6e353f3c5383_3 e
example : tests check_6e353f3c5383_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
