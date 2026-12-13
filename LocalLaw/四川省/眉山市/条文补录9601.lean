import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十七条（节选）　进驻政务服务场所的有关部门应当合理配置工作人员并充分授权，确保进驻的政务服务事项在政务服务场所有效运行。
核对同一事项的多项行动记录
-/
def check_3d593e3ad18e_27 : Rule :=
  ⟨"进驻政务服务场所的有关部门应当", ["合理配置工作人员并充分授权", "确保进驻的政务服务事项在政务服务场所有效运行"]⟩
theorem rule_3d593e3ad18e_27 (e : Evidence) :
    (review check_3d593e3ad18e_27 e = .supported ↔
      check_3d593e3ad18e_27.actions ≠ [] ∧ e.scope check_3d593e3ad18e_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3d593e3ad18e_27.actions, e.action s = .yes) ∧
    (review check_3d593e3ad18e_27 e = .gap ↔
      check_3d593e3ad18e_27.actions ≠ [] ∧ e.scope check_3d593e3ad18e_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3d593e3ad18e_27.actions, e.action s = .no) :=
  outcomes check_3d593e3ad18e_27 e
example : tests check_3d593e3ad18e_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十二条（节选）　车辆出场应当进行冲洗，防止带泥行驶污染路面。
核对同一事项的多项行动记录
-/
def check_97d3876da6a5_42 : Rule :=
  ⟨"车辆出场应当", ["进行冲洗", "防止带泥行驶污染路面"]⟩
theorem rule_97d3876da6a5_42 (e : Evidence) :
    (review check_97d3876da6a5_42 e = .supported ↔
      check_97d3876da6a5_42.actions ≠ [] ∧ e.scope check_97d3876da6a5_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97d3876da6a5_42.actions, e.action s = .yes) ∧
    (review check_97d3876da6a5_42 e = .gap ↔
      check_97d3876da6a5_42.actions ≠ [] ∧ e.scope check_97d3876da6a5_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97d3876da6a5_42.actions, e.action s = .no) :=
  outcomes check_97d3876da6a5_42 e
example : tests check_97d3876da6a5_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第二十五条（节选）　船舶污染物应当收集转运至集中式饮用水水源准保护区外妥善处置，防止重金属、电解质溶液、油污水、生活垃圾等污染水质。
核对同一事项的多项行动记录
-/
def check_004236776583_25 : Rule :=
  ⟨"船舶污染物应当", ["收集转运至集中式饮用水水源准保护区外妥善处置", "防止重金属、电解质溶液、油污水、生活垃圾等污染水质"]⟩
theorem rule_004236776583_25 (e : Evidence) :
    (review check_004236776583_25 e = .supported ↔
      check_004236776583_25.actions ≠ [] ∧ e.scope check_004236776583_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_004236776583_25.actions, e.action s = .yes) ∧
    (review check_004236776583_25 e = .gap ↔
      check_004236776583_25.actions ≠ [] ∧ e.scope check_004236776583_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_004236776583_25.actions, e.action s = .no) :=
  outcomes check_004236776583_25 e
example : tests check_004236776583_25 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
