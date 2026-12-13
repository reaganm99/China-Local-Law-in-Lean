import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当弘扬社会主义核心价值观，宣传敬老、养老、助老的传统美德，倡导尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_fa42ff21b7f9_8 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体应当", ["弘扬社会主义核心价值观", "宣传敬老、养老、助老的传统美德", "倡导尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_fa42ff21b7f9_8 (e : Evidence) :
    (review check_fa42ff21b7f9_8 e = .supported ↔
      check_fa42ff21b7f9_8.actions ≠ [] ∧ e.scope check_fa42ff21b7f9_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fa42ff21b7f9_8.actions, e.action s = .yes) ∧
    (review check_fa42ff21b7f9_8 e = .gap ↔
      check_fa42ff21b7f9_8.actions ≠ [] ∧ e.scope check_fa42ff21b7f9_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fa42ff21b7f9_8.actions, e.action s = .no) :=
  outcomes check_fa42ff21b7f9_8 e
example : tests check_fa42ff21b7f9_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第三条（节选）　市容和环境卫生管理工作应当坚持以人民为中心，遵循统一领导、分级管理、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_0159163edfa0_3 : Rule :=
  ⟨"市容和环境卫生管理工作应当", ["坚持以人民为中心", "遵循统一领导、分级管理、公众参与、社会监督的原则"]⟩
theorem rule_0159163edfa0_3 (e : Evidence) :
    (review check_0159163edfa0_3 e = .supported ↔
      check_0159163edfa0_3.actions ≠ [] ∧ e.scope check_0159163edfa0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0159163edfa0_3.actions, e.action s = .yes) ∧
    (review check_0159163edfa0_3 e = .gap ↔
      check_0159163edfa0_3.actions ≠ [] ∧ e.scope check_0159163edfa0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0159163edfa0_3.actions, e.action s = .no) :=
  outcomes check_0159163edfa0_3 e
example : tests check_0159163edfa0_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
