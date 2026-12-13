import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四十四条（节选）　建设由导向标识、介绍标识、展示标识、阐释标识等构成的，具有古城特色的标识系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_58cdca8ade8f_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设由导向标识、介绍标识、展示标识、阐释标识等构成的" && !excepted && true then some "具有古城特色的标识系统" else none
theorem rule_58cdca8ade8f_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_58cdca8ade8f_44 s c e stage).isSome = true ↔
    s = true ∧ c "建设由导向标识、介绍标识、展示标识、阐释标识等构成的" = true ∧ e = false := by
  simp [check_58cdca8ade8f_44, and_assoc, apply_ite Option.isSome]
example : check_58cdca8ade8f_44 true (fun _ => true) false 0 = some "具有古城特色的标识系统" := rfl
example : check_58cdca8ade8f_44 true (fun _ => false) false 0 = none := rfl
example : check_58cdca8ade8f_44 true (fun _ => true) true 0 = none := rfl
example : check_58cdca8ade8f_44 false (fun _ => true) false 1 = none := rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第四十六条（节选）　有条件的，应当在城市公共汽车车辆上张贴禁止携带违禁物品乘车的提示。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d78b5f33c4b_46 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有条件的" && !excepted && true then some "应当在城市公共汽车车辆上张贴禁止携带违禁物品乘车的提示" else none
theorem rule_5d78b5f33c4b_46 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d78b5f33c4b_46 s c e stage).isSome = true ↔
    s = true ∧ c "有条件的" = true ∧ e = false := by
  simp [check_5d78b5f33c4b_46, and_assoc, apply_ite Option.isSome]
example : check_5d78b5f33c4b_46 true (fun _ => true) false 0 = some "应当在城市公共汽车车辆上张贴禁止携带违禁物品乘车的提示" := rfl
example : check_5d78b5f33c4b_46 true (fun _ => false) false 0 = none := rfl
example : check_5d78b5f33c4b_46 true (fun _ => true) true 0 = none := rfl
example : check_5d78b5f33c4b_46 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
