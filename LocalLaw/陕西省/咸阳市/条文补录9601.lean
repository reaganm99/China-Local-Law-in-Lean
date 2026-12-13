import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十六条（节选）　市人大常委会应当建立健全与市委、市人民政府、市监察委员会、市中级人民法院、市人民检察院的备案审查衔接联动机制，发挥备案审查制度合力，加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作，增强备案审查工作整体效能。
核对同一事项的多项行动记录
-/
def check_3d27038124b3_26 : Rule :=
  ⟨"市人大常委会应当", ["建立健全与市委、市人民政府、市监察委员会、市中级人民法院、市人民检察院的备案审查衔接联动机制", "发挥备案审查制度合力", "加强在双重备案联动、移送审查、会商协调、信息共享、能力提升等方面的配合协作", "增强备案审查工作整体效能"]⟩
theorem rule_3d27038124b3_26 (e : Evidence) :
    (review check_3d27038124b3_26 e = .supported ↔
      check_3d27038124b3_26.actions ≠ [] ∧ e.scope check_3d27038124b3_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d27038124b3_26.actions, e.action s = .yes) ∧
    (review check_3d27038124b3_26 e = .gap ↔
      check_3d27038124b3_26.actions ≠ [] ∧ e.scope check_3d27038124b3_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d27038124b3_26.actions, e.action s = .no) :=
  outcomes check_3d27038124b3_26 e
example : tests check_3d27038124b3_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十八条（节选）　各级政务服务机构应当设置专门窗口，及时协调解决企业和群众办事过程中的疑难问题。
核对同一事项的多项行动记录
-/
def check_5ba6611f49a4_28 : Rule :=
  ⟨"各级政务服务机构应当", ["设置专门窗口", "及时协调解决企业和群众办事过程中的疑难问题"]⟩
theorem rule_5ba6611f49a4_28 (e : Evidence) :
    (review check_5ba6611f49a4_28 e = .supported ↔
      check_5ba6611f49a4_28.actions ≠ [] ∧ e.scope check_5ba6611f49a4_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5ba6611f49a4_28.actions, e.action s = .yes) ∧
    (review check_5ba6611f49a4_28 e = .gap ↔
      check_5ba6611f49a4_28.actions ≠ [] ∧ e.scope check_5ba6611f49a4_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5ba6611f49a4_28.actions, e.action s = .no) :=
  outcomes check_5ba6611f49a4_28 e
example : tests check_5ba6611f49a4_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四条（节选）　生活垃圾分类管理工作，应当坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，提高生活垃圾减量化、资源化、无害化水平。
核对同一事项的多项行动记录
-/
def check_ae5fe15a34b6_4 : Rule :=
  ⟨"生活垃圾分类管理工作，应当", ["坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则", "提高生活垃圾减量化、资源化、无害化水平"]⟩
theorem rule_ae5fe15a34b6_4 (e : Evidence) :
    (review check_ae5fe15a34b6_4 e = .supported ↔
      check_ae5fe15a34b6_4.actions ≠ [] ∧ e.scope check_ae5fe15a34b6_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ae5fe15a34b6_4.actions, e.action s = .yes) ∧
    (review check_ae5fe15a34b6_4 e = .gap ↔
      check_ae5fe15a34b6_4.actions ≠ [] ∧ e.scope check_ae5fe15a34b6_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ae5fe15a34b6_4.actions, e.action s = .no) :=
  outcomes check_ae5fe15a34b6_4 e
example : tests check_ae5fe15a34b6_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
