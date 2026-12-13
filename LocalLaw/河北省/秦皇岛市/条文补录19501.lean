import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第二十五条（节选）　市、县（区）公安机关在重大节日、举办重大活动或者执行特殊任务期间，可以确定临时禁止携犬出户时间，划定禁止犬只进入的区域并设立标识。
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f0827efcffa1_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市、县（区）公安机关在重大节日、举办重大活动或者执行特殊任务期间" && !excepted && (stage == 2) then some "可以确定临时禁止携犬出户时间，划定禁止犬只进入的区域并设立标识" else none
theorem rule_f0827efcffa1_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f0827efcffa1_25 s c e stage).isSome = true ↔
    s = true ∧ c "市、县（区）公安机关在重大节日、举办重大活动或者执行特殊任务期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_f0827efcffa1_25, and_assoc, apply_ite Option.isSome]
example : check_f0827efcffa1_25 true (fun _ => true) false 2 = some "可以确定临时禁止携犬出户时间，划定禁止犬只进入的区域并设立标识" := rfl
example : check_f0827efcffa1_25 true (fun _ => false) false 2 = none := rfl
example : check_f0827efcffa1_25 true (fun _ => true) true 2 = none := rfl
example : check_f0827efcffa1_25 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
