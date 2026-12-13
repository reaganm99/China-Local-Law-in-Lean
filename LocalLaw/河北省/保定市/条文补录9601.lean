import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第三条（节选）　城市园林绿化应当突出本地特色，坚持以人为本、生态优先、绿色发展、节约资源、政府主导、全民参与、科学规划、严格保护、建管并重、共建共享的原则。
核对同一事项的多项行动记录
-/
def check_c0c1300d0bb2_3 : Rule :=
  ⟨"城市园林绿化应当", ["突出本地特色", "坚持以人为本、生态优先、绿色发展、节约资源、政府主导、全民参与、科学规划、严格保护、建管并重、共建共享的原则"]⟩
theorem rule_c0c1300d0bb2_3 (e : Evidence) :
    (review check_c0c1300d0bb2_3 e = .supported ↔
      check_c0c1300d0bb2_3.actions ≠ [] ∧ e.scope check_c0c1300d0bb2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0c1300d0bb2_3.actions, e.action s = .yes) ∧
    (review check_c0c1300d0bb2_3 e = .gap ↔
      check_c0c1300d0bb2_3.actions ≠ [] ∧ e.scope check_c0c1300d0bb2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0c1300d0bb2_3.actions, e.action s = .no) :=
  outcomes check_c0c1300d0bb2_3 e
example : tests check_c0c1300d0bb2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第五条（节选）　依法成立的快递行业协会应当发挥职能作用，维护经营快递业务的企业和快递从业人员的合法权益，制定快递行业规范公约，加强行业自律，引导企业守法、诚信、安全、绿色经营，促进快递业健康发展。
核对同一事项的多项行动记录
-/
def check_21a3c99fbc5d_5 : Rule :=
  ⟨"依法成立的快递行业协会应当", ["发挥职能作用", "维护经营快递业务的企业和快递从业人员的合法权益", "制定快递行业规范公约", "加强行业自律", "引导企业守法、诚信、安全、绿色经营", "促进快递业健康发展"]⟩
theorem rule_21a3c99fbc5d_5 (e : Evidence) :
    (review check_21a3c99fbc5d_5 e = .supported ↔
      check_21a3c99fbc5d_5.actions ≠ [] ∧ e.scope check_21a3c99fbc5d_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_21a3c99fbc5d_5.actions, e.action s = .yes) ∧
    (review check_21a3c99fbc5d_5 e = .gap ↔
      check_21a3c99fbc5d_5.actions ≠ [] ∧ e.scope check_21a3c99fbc5d_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_21a3c99fbc5d_5.actions, e.action s = .no) :=
  outcomes check_21a3c99fbc5d_5 e
example : tests check_21a3c99fbc5d_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第三条（节选）　职业教育产教融合应当坚持中国共产党的领导，坚持以教促产、以产助教，实行政府推动、市场引导、行业指导、校企合作、社会参与的工作机制。
核对同一事项的多项行动记录
-/
def check_47a37fefe171_3 : Rule :=
  ⟨"职业教育产教融合应当", ["坚持中国共产党的领导", "坚持以教促产、以产助教", "实行政府推动、市场引导、行业指导、校企合作、社会参与的工作机制"]⟩
theorem rule_47a37fefe171_3 (e : Evidence) :
    (review check_47a37fefe171_3 e = .supported ↔
      check_47a37fefe171_3.actions ≠ [] ∧ e.scope check_47a37fefe171_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47a37fefe171_3.actions, e.action s = .yes) ∧
    (review check_47a37fefe171_3 e = .gap ↔
      check_47a37fefe171_3.actions ≠ [] ∧ e.scope check_47a37fefe171_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47a37fefe171_3.actions, e.action s = .no) :=
  outcomes check_47a37fefe171_3 e
example : tests check_47a37fefe171_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
