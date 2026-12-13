import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十四条（节选）　拟订年度立法计划时，确定一定数量的立法论证项目。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4aa6790e2e10_64 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "拟订年度立法计划时" && !excepted && (stage == 2) then some "确定一定数量的立法论证项目" else none
theorem rule_4aa6790e2e10_64 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4aa6790e2e10_64 s c e stage).isSome = true ↔
    s = true ∧ c "拟订年度立法计划时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4aa6790e2e10_64, and_assoc, apply_ite Option.isSome]
example : check_4aa6790e2e10_64 true (fun _ => true) false 2 = some "确定一定数量的立法论证项目" := rfl
example : check_4aa6790e2e10_64 true (fun _ => false) false 2 = none := rfl
example : check_4aa6790e2e10_64 true (fun _ => true) true 2 = none := rfl
example : check_4aa6790e2e10_64 true (fun _ => true) false 0 = none := rfl

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第二十一条（节选）　各级政府机关和有关部门、单位违反本条例规定，有损害营商环境行为的，由监察机关根据有关规定给予相应处理;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0533ce8fba7_21 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "各级政府机关和有关部门、单位违反本条例规定，有损害营商环境行为的" && !excepted && true then some "由监察机关根据有关规定给予相应处理" else none
theorem rule_f0533ce8fba7_21 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0533ce8fba7_21 s c e stage).isSome = true ↔
    s = true ∧ c "各级政府机关和有关部门、单位违反本条例规定，有损害营商环境行为的" = true ∧ e = false := by
  simp [check_f0533ce8fba7_21, and_assoc, apply_ite Option.isSome]
example : check_f0533ce8fba7_21 true (fun _ => true) false 0 = some "由监察机关根据有关规定给予相应处理" := rfl
example : check_f0533ce8fba7_21 true (fun _ => false) false 0 = none := rfl
example : check_f0533ce8fba7_21 true (fun _ => true) true 0 = none := rfl
example : check_f0533ce8fba7_21 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
