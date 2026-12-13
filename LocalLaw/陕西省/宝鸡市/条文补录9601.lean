import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第二十五条（节选）　市人大常委会应当建立健全与市委、市人民政府、市监察委员会、市中级人民法院、市人民检察院的备案审查衔接联动机制，发挥备案审查制度合力，加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作，增强备案审查工作整体效能。
核对同一事项的多项行动记录
-/
def check_f87f02e04862_25 : Rule :=
  ⟨"市人大常委会应当", ["建立健全与市委、市人民政府、市监察委员会、市中级人民法院、市人民检察院的备案审查衔接联动机制", "发挥备案审查制度合力", "加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作", "增强备案审查工作整体效能"]⟩
theorem rule_f87f02e04862_25 (e : Evidence) :
    (review check_f87f02e04862_25 e = .supported ↔
      check_f87f02e04862_25.actions ≠ [] ∧ e.scope check_f87f02e04862_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f87f02e04862_25.actions, e.action s = .yes) ∧
    (review check_f87f02e04862_25 e = .gap ↔
      check_f87f02e04862_25.actions ≠ [] ∧ e.scope check_f87f02e04862_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f87f02e04862_25.actions, e.action s = .no) :=
  outcomes check_f87f02e04862_25 e
example : tests check_f87f02e04862_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第三条（节选）　城市公共交通工作应当坚持中国共产党的领导，坚持以人民为中心，坚持城市公共交通公益属性，落实城市公共交通优先发展战略，构建安全、便捷、高效、绿色、经济的城市公共交通体系。
核对同一事项的多项行动记录
-/
def check_9eb9a0c108b6_3 : Rule :=
  ⟨"城市公共交通工作应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持城市公共交通公益属性", "落实城市公共交通优先发展战略", "构建安全、便捷、高效、绿色、经济的城市公共交通体系"]⟩
theorem rule_9eb9a0c108b6_3 (e : Evidence) :
    (review check_9eb9a0c108b6_3 e = .supported ↔
      check_9eb9a0c108b6_3.actions ≠ [] ∧ e.scope check_9eb9a0c108b6_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9eb9a0c108b6_3.actions, e.action s = .yes) ∧
    (review check_9eb9a0c108b6_3 e = .gap ↔
      check_9eb9a0c108b6_3.actions ≠ [] ∧ e.scope check_9eb9a0c108b6_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9eb9a0c108b6_3.actions, e.action s = .no) :=
  outcomes check_9eb9a0c108b6_3 e
example : tests check_9eb9a0c108b6_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
