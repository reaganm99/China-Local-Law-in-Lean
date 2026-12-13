import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十六条（节选）　水库大坝坝顶一般不得兼做公路，确需兼做公路的，须经科学论证和有管辖权的水行政主管部门批准，并采取相应的安全维护措施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c1e708df34f_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水库大坝坝顶一般不得兼做公路，确需兼做公路的" && !excepted && true then some "须经科学论证和有管辖权的水行政主管部门批准，并采取相应的安全维护措施" else none
theorem rule_5c1e708df34f_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c1e708df34f_16 s c e stage).isSome = true ↔
    s = true ∧ c "水库大坝坝顶一般不得兼做公路，确需兼做公路的" = true ∧ e = false := by
  simp [check_5c1e708df34f_16, and_assoc, apply_ite Option.isSome]
example : check_5c1e708df34f_16 true (fun _ => true) false 0 = some "须经科学论证和有管辖权的水行政主管部门批准，并采取相应的安全维护措施" := rfl
example : check_5c1e708df34f_16 true (fun _ => false) false 0 = none := rfl
example : check_5c1e708df34f_16 true (fun _ => true) true 0 = none := rfl
example : check_5c1e708df34f_16 false (fun _ => true) false 1 = none := rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第二十六条（节选）　水行政主管部门或者其他有关部门以及水利工程管理单位及其工作人员，不履行监督职责，或者发现违法行为不予查处，尚不够刑事处罚的，依法给予行政处分；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5c1e708df34f_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水行政主管部门或者其他有关部门以及水利工程管理单位及其工作人员，不履行监督职责，或者发现违法行为不予查处，尚不够刑事处罚的" && !excepted && true then some "依法给予行政处分" else none
theorem rule_5c1e708df34f_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5c1e708df34f_26 s c e stage).isSome = true ↔
    s = true ∧ c "水行政主管部门或者其他有关部门以及水利工程管理单位及其工作人员，不履行监督职责，或者发现违法行为不予查处，尚不够刑事处罚的" = true ∧ e = false := by
  simp [check_5c1e708df34f_26, and_assoc, apply_ite Option.isSome]
example : check_5c1e708df34f_26 true (fun _ => true) false 0 = some "依法给予行政处分" := rfl
example : check_5c1e708df34f_26 true (fun _ => false) false 0 = none := rfl
example : check_5c1e708df34f_26 true (fun _ => true) true 0 = none := rfl
example : check_5c1e708df34f_26 false (fun _ => true) false 1 = none := rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十五条（节选）　水网管理范围内的建设项目在施工过程中可能损坏水利工程、设置或者留置阻水障碍物的，建设单位在开工前与水利工程管理单位签订相关的责任协议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f6018a5a9fe2_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "水网管理范围内的建设项目在施工过程中可能损坏水利工程、设置或者留置阻水障碍物的" && !excepted && true then some "建设单位在开工前与水利工程管理单位签订相关的责任协议" else none
theorem rule_f6018a5a9fe2_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f6018a5a9fe2_15 s c e stage).isSome = true ↔
    s = true ∧ c "水网管理范围内的建设项目在施工过程中可能损坏水利工程、设置或者留置阻水障碍物的" = true ∧ e = false := by
  simp [check_f6018a5a9fe2_15, and_assoc, apply_ite Option.isSome]
example : check_f6018a5a9fe2_15 true (fun _ => true) false 0 = some "建设单位在开工前与水利工程管理单位签订相关的责任协议" := rfl
example : check_f6018a5a9fe2_15 true (fun _ => false) false 0 = none := rfl
example : check_f6018a5a9fe2_15 true (fun _ => true) true 0 = none := rfl
example : check_f6018a5a9fe2_15 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
