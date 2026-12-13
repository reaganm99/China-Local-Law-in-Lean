import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第三十五条（节选）　全民阅读设施管理单位未履行本条例第十八条第一项、第二项、第三项规定的使用和管理职责的,由其主管部门责令限期改正;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_880459fb8959_35 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "全民阅读设施管理单位未履行本条例第十八条第一项、第二项、第三项规定的使用和管理职责的" && !excepted && true then some "由其主管部门责令限期改正" else none
theorem rule_880459fb8959_35 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_880459fb8959_35 s c e stage).isSome = true ↔
    s = true ∧ c "全民阅读设施管理单位未履行本条例第十八条第一项、第二项、第三项规定的使用和管理职责的" = true ∧ e = false := by
  simp [check_880459fb8959_35, and_assoc, apply_ite Option.isSome]
example : check_880459fb8959_35 true (fun _ => true) false 0 = some "由其主管部门责令限期改正" := rfl
example : check_880459fb8959_35 true (fun _ => false) false 0 = none := rfl
example : check_880459fb8959_35 true (fun _ => true) true 0 = none := rfl
example : check_880459fb8959_35 false (fun _ => true) false 1 = none := rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第三十三条（节选）　车辆所有人联系不上、车辆所有人不明或者车辆未悬挂牌照的，自有关部门立案公告之日起计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_32d176ff7408_33 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "车辆所有人联系不上、车辆所有人不明或者车辆未悬挂牌照的" && !excepted && true then some "自有关部门立案公告之日起计算" else none
theorem rule_32d176ff7408_33 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_32d176ff7408_33 s c e stage).isSome = true ↔
    s = true ∧ c "车辆所有人联系不上、车辆所有人不明或者车辆未悬挂牌照的" = true ∧ e = false := by
  simp [check_32d176ff7408_33, and_assoc, apply_ite Option.isSome]
example : check_32d176ff7408_33 true (fun _ => true) false 0 = some "自有关部门立案公告之日起计算" := rfl
example : check_32d176ff7408_33 true (fun _ => false) false 0 = none := rfl
example : check_32d176ff7408_33 true (fun _ => true) true 0 = none := rfl
example : check_32d176ff7408_33 false (fun _ => true) false 1 = none := rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十九条（节选）　利用轨道交通用地开展地表、地上、地下空间综合开发的，可结合项目实际编制地块国土空间详细规划，依法分层设立建设用地使用权。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c206b574bfef_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用轨道交通用地开展地表、地上、地下空间综合开发的" && !excepted && true then some "可结合项目实际编制地块国土空间详细规划，依法分层设立建设用地使用权" else none
theorem rule_c206b574bfef_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c206b574bfef_19 s c e stage).isSome = true ↔
    s = true ∧ c "利用轨道交通用地开展地表、地上、地下空间综合开发的" = true ∧ e = false := by
  simp [check_c206b574bfef_19, and_assoc, apply_ite Option.isSome]
example : check_c206b574bfef_19 true (fun _ => true) false 0 = some "可结合项目实际编制地块国土空间详细规划，依法分层设立建设用地使用权" := rfl
example : check_c206b574bfef_19 true (fun _ => false) false 0 = none := rfl
example : check_c206b574bfef_19 true (fun _ => true) true 0 = none := rfl
example : check_c206b574bfef_19 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
