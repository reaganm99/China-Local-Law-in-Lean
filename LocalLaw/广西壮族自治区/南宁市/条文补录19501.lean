import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三十九条（节选）　街道办事处管辖区域属一般管理区范围的，其养犬管理的职责适用本条例有关乡（镇）人民政府的规定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_858182c09009_39 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "街道办事处管辖区域属一般管理区范围的" && !excepted && true then some "其养犬管理的职责适用本条例有关乡（镇）人民政府的规定" else none
theorem rule_858182c09009_39 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_858182c09009_39 s c e stage).isSome = true ↔
    s = true ∧ c "街道办事处管辖区域属一般管理区范围的" = true ∧ e = false := by
  simp [check_858182c09009_39, and_assoc, apply_ite Option.isSome]
example : check_858182c09009_39 true (fun _ => true) false 0 = some "其养犬管理的职责适用本条例有关乡（镇）人民政府的规定" := rfl
example : check_858182c09009_39 true (fun _ => false) false 0 = none := rfl
example : check_858182c09009_39 true (fun _ => true) true 0 = none := rfl
example : check_858182c09009_39 false (fun _ => true) false 1 = none := rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第十一条（节选）　管廊列入年度城建计划并开工建设后，管线单位申请在管廊以外新建按照规划应当入廊的管线的，相关部门不予许可。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a61a62e2ed06_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "管廊列入年度城建计划并开工建设后，管线单位申请在管廊以外新建按照规划应当入廊的管线的" && !excepted && true then some "相关部门不予许可" else none
theorem rule_a61a62e2ed06_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a61a62e2ed06_11 s c e stage).isSome = true ↔
    s = true ∧ c "管廊列入年度城建计划并开工建设后，管线单位申请在管廊以外新建按照规划应当入廊的管线的" = true ∧ e = false := by
  simp [check_a61a62e2ed06_11, and_assoc, apply_ite Option.isSome]
example : check_a61a62e2ed06_11 true (fun _ => true) false 0 = some "相关部门不予许可" := rfl
example : check_a61a62e2ed06_11 true (fun _ => false) false 0 = none := rfl
example : check_a61a62e2ed06_11 true (fun _ => true) true 0 = none := rfl
example : check_a61a62e2ed06_11 false (fun _ => true) false 1 = none := rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第十条（节选）　见义勇为人员牺牲或者去世的，市社会治安综治统筹部门协调殡葬管理机构为其免费提供基本殡葬服务、安排公益性公墓墓位进行安葬，并在公墓使用期间免收公墓墓位维护管理费。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3a0b07802f0_10 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员牺牲或者去世的" && !excepted && true then some "市社会治安综治统筹部门协调殡葬管理机构为其免费提供基本殡葬服务、安排公益性公墓墓位进行安葬，并在公墓使用期间免收公墓墓位维护管理费" else none
theorem rule_d3a0b07802f0_10 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3a0b07802f0_10 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员牺牲或者去世的" = true ∧ e = false := by
  simp [check_d3a0b07802f0_10, and_assoc, apply_ite Option.isSome]
example : check_d3a0b07802f0_10 true (fun _ => true) false 0 = some "市社会治安综治统筹部门协调殡葬管理机构为其免费提供基本殡葬服务、安排公益性公墓墓位进行安葬，并在公墓使用期间免收公墓墓位维护管理费" := rfl
example : check_d3a0b07802f0_10 true (fun _ => false) false 0 = none := rfl
example : check_d3a0b07802f0_10 true (fun _ => true) true 0 = none := rfl
example : check_d3a0b07802f0_10 false (fun _ => true) false 1 = none := rfl

/- 《南宁市宾阳炮龙文化保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a25582c8674d0
原文节选
第二十一条（节选）　宾阳炮龙节期间，有关镇人民政府负责绘制炮龙活动示意图，标注炮龙活动路线，在显著位置设置交通指示牌，并向社会公布。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b451cc6968c0_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "宾阳炮龙节期间" && !excepted && (stage == 2) then some "有关镇人民政府负责绘制炮龙活动示意图，标注炮龙活动路线，在显著位置设置交通指示牌，并向社会公布" else none
theorem rule_b451cc6968c0_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b451cc6968c0_21 s c e stage).isSome = true ↔
    s = true ∧ c "宾阳炮龙节期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_b451cc6968c0_21, and_assoc, apply_ite Option.isSome]
example : check_b451cc6968c0_21 true (fun _ => true) false 2 = some "有关镇人民政府负责绘制炮龙活动示意图，标注炮龙活动路线，在显著位置设置交通指示牌，并向社会公布" := rfl
example : check_b451cc6968c0_21 true (fun _ => false) false 2 = none := rfl
example : check_b451cc6968c0_21 true (fun _ => true) true 2 = none := rfl
example : check_b451cc6968c0_21 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
