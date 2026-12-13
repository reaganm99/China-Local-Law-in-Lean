import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第七条（节选）　报刊、广播、电视、网络等新闻媒体应当采取多种形式，开展热线工作以及相关法律、法规的宣传普及，引导公众形成正确认识和合理预期。
核对同一事项的多项行动记录
-/
def check_53de64e33115_7 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体应当", ["采取多种形式", "开展热线工作以及相关法律、法规的宣传普及", "引导公众形成正确认识和合理预期"]⟩
theorem rule_53de64e33115_7 (e : Evidence) :
    (review check_53de64e33115_7 e = .supported ↔
      check_53de64e33115_7.actions ≠ [] ∧ e.scope check_53de64e33115_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_53de64e33115_7.actions, e.action s = .yes) ∧
    (review check_53de64e33115_7 e = .gap ↔
      check_53de64e33115_7.actions ≠ [] ∧ e.scope check_53de64e33115_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_53de64e33115_7.actions, e.action s = .no) :=
  outcomes check_53de64e33115_7 e
example : tests check_53de64e33115_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第三条（节选）　土壤污染防治应当坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用。
核对同一事项的多项行动记录
-/
def check_b2a94ee0afa3_3 : Rule :=
  ⟨"土壤污染防治应当", ["坚持风险管控", "保障农产品质量安全、人居环境安全", "推动土壤资源永续利用"]⟩
theorem rule_b2a94ee0afa3_3 (e : Evidence) :
    (review check_b2a94ee0afa3_3 e = .supported ↔
      check_b2a94ee0afa3_3.actions ≠ [] ∧ e.scope check_b2a94ee0afa3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2a94ee0afa3_3.actions, e.action s = .yes) ∧
    (review check_b2a94ee0afa3_3 e = .gap ↔
      check_b2a94ee0afa3_3.actions ≠ [] ∧ e.scope check_b2a94ee0afa3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2a94ee0afa3_3.actions, e.action s = .no) :=
  outcomes check_b2a94ee0afa3_3 e
example : tests check_b2a94ee0afa3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
