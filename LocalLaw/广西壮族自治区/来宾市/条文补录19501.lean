import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十二条（节选）　提请市人民代表大会及其常务委员会会议审议的法规案，提案人应当在提请审议前，对法规案中有关执法主体的职责和权限划分等问题做好协调工作。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7e25c278474b_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "提请市人民代表大会及其常务委员会会议审议的法规案，提案人应当在提请审议前" && !excepted && (stage == 1) then some "对法规案中有关执法主体的职责和权限划分等问题做好协调工作" else none
theorem rule_7e25c278474b_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7e25c278474b_22 s c e stage).isSome = true ↔
    s = true ∧ c "提请市人民代表大会及其常务委员会会议审议的法规案，提案人应当在提请审议前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_7e25c278474b_22, and_assoc, apply_ite Option.isSome]
example : check_7e25c278474b_22 true (fun _ => true) false 1 = some "对法规案中有关执法主体的职责和权限划分等问题做好协调工作" := rfl
example : check_7e25c278474b_22 true (fun _ => false) false 1 = none := rfl
example : check_7e25c278474b_22 true (fun _ => true) true 1 = none := rfl
example : check_7e25c278474b_22 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
