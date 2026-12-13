import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第六条（节选）　特定地区的规划，经法定程序审批后，纳入城市总体规划、镇总体规划。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4e29d5ce8ad7_6 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "特定地区的规划，经法定程序审批后" && !excepted && (stage == 3) then some "纳入城市总体规划、镇总体规划" else none
theorem rule_4e29d5ce8ad7_6 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4e29d5ce8ad7_6 s c e stage).isSome = true ↔
    s = true ∧ c "特定地区的规划，经法定程序审批后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4e29d5ce8ad7_6, and_assoc, apply_ite Option.isSome]
example : check_4e29d5ce8ad7_6 true (fun _ => true) false 3 = some "纳入城市总体规划、镇总体规划" := rfl
example : check_4e29d5ce8ad7_6 true (fun _ => false) false 3 = none := rfl
example : check_4e29d5ce8ad7_6 true (fun _ => true) true 3 = none := rfl
example : check_4e29d5ce8ad7_6 true (fun _ => true) false 0 = none := rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第七条（节选）　单独编制的各类专项规划，经法定程序审批后，纳入城市总体规划、镇总体规划。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4e29d5ce8ad7_7 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "单独编制的各类专项规划，经法定程序审批后" && !excepted && (stage == 3) then some "纳入城市总体规划、镇总体规划" else none
theorem rule_4e29d5ce8ad7_7 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4e29d5ce8ad7_7 s c e stage).isSome = true ↔
    s = true ∧ c "单独编制的各类专项规划，经法定程序审批后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_4e29d5ce8ad7_7, and_assoc, apply_ite Option.isSome]
example : check_4e29d5ce8ad7_7 true (fun _ => true) false 3 = some "纳入城市总体规划、镇总体规划" := rfl
example : check_4e29d5ce8ad7_7 true (fun _ => false) false 3 = none := rfl
example : check_4e29d5ce8ad7_7 true (fun _ => true) true 3 = none := rfl
example : check_4e29d5ce8ad7_7 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
