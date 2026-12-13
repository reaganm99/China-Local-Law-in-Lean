import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三条（节选）　全域公园城市建设管理应当坚持以人民为中心的发展思想，践行绿水青山就是金山银山的理念，坚持产城融合、彰显特色，坚持建管并重、统筹推进，构建政府主导、市场推进、社会参与的建设管理格局。
核对同一事项的多项行动记录
-/
def check_4e77e667146b_3 : Rule :=
  ⟨"全域公园城市建设管理应当", ["坚持以人民为中心的发展思想", "践行绿水青山就是金山银山的理念", "坚持产城融合、彰显特色", "坚持建管并重、统筹推进", "构建政府主导、市场推进、社会参与的建设管理格局"]⟩
theorem rule_4e77e667146b_3 (e : Evidence) :
    (review check_4e77e667146b_3 e = .supported ↔
      check_4e77e667146b_3.actions ≠ [] ∧ e.scope check_4e77e667146b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4e77e667146b_3.actions, e.action s = .yes) ∧
    (review check_4e77e667146b_3 e = .gap ↔
      check_4e77e667146b_3.actions ≠ [] ∧ e.scope check_4e77e667146b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4e77e667146b_3.actions, e.action s = .no) :=
  outcomes check_4e77e667146b_3 e
example : tests check_4e77e667146b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三条（节选）　市政基础设施管理应当坚持以人为本，遵循统筹规划、配套建设、建管并重、安全可靠的原则。
核对同一事项的多项行动记录
-/
def check_a706f4520460_3 : Rule :=
  ⟨"市政基础设施管理应当", ["坚持以人为本", "遵循统筹规划、配套建设、建管并重、安全可靠的原则"]⟩
theorem rule_a706f4520460_3 (e : Evidence) :
    (review check_a706f4520460_3 e = .supported ↔
      check_a706f4520460_3.actions ≠ [] ∧ e.scope check_a706f4520460_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a706f4520460_3.actions, e.action s = .yes) ∧
    (review check_a706f4520460_3 e = .gap ↔
      check_a706f4520460_3.actions ≠ [] ∧ e.scope check_a706f4520460_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a706f4520460_3.actions, e.action s = .no) :=
  outcomes check_a706f4520460_3 e
example : tests check_a706f4520460_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三条（节选）　房地产开发经营应当坚持经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设。
核对同一事项的多项行动记录
-/
def check_a18af50f8859_3 : Rule :=
  ⟨"房地产开发经营应当", ["坚持经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"]⟩
theorem rule_a18af50f8859_3 (e : Evidence) :
    (review check_a18af50f8859_3 e = .supported ↔
      check_a18af50f8859_3.actions ≠ [] ∧ e.scope check_a18af50f8859_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a18af50f8859_3.actions, e.action s = .yes) ∧
    (review check_a18af50f8859_3 e = .gap ↔
      check_a18af50f8859_3.actions ≠ [] ∧ e.scope check_a18af50f8859_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a18af50f8859_3.actions, e.action s = .no) :=
  outcomes check_a18af50f8859_3 e
example : tests check_a18af50f8859_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十六条（节选）　农田灌溉应当推广使用管道输水、防渗渠道输水，采取喷灌、滴灌、渗灌等节水灌溉措施，提高用水效率。
核对同一事项的多项行动记录
-/
def check_dc53312064fc_46 : Rule :=
  ⟨"农田灌溉应当", ["推广使用管道输水、防渗渠道输水", "采取喷灌、滴灌、渗灌等节水灌溉措施", "提高用水效率"]⟩
theorem rule_dc53312064fc_46 (e : Evidence) :
    (review check_dc53312064fc_46 e = .supported ↔
      check_dc53312064fc_46.actions ≠ [] ∧ e.scope check_dc53312064fc_46.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dc53312064fc_46.actions, e.action s = .yes) ∧
    (review check_dc53312064fc_46 e = .gap ↔
      check_dc53312064fc_46.actions ≠ [] ∧ e.scope check_dc53312064fc_46.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dc53312064fc_46.actions, e.action s = .no) :=
  outcomes check_dc53312064fc_46 e
example : tests check_dc53312064fc_46 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
