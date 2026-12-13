import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
原文节选
第二十二条（节选）　市人民政府在编制年度财政预算时，对梅里斯达斡尔族区的财政收支按定补额给予补贴，其定补额可视情况逐年提高。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9ebc8a4e6165_22 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "市人民政府在编制年度财政预算时" && !excepted && (stage == 2) then some "对梅里斯达斡尔族区的财政收支按定补额给予补贴，其定补额可视情况逐年提高" else none
theorem rule_9ebc8a4e6165_22 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9ebc8a4e6165_22 s c e stage).isSome = true ↔
    s = true ∧ c "市人民政府在编制年度财政预算时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9ebc8a4e6165_22, and_assoc, apply_ite Option.isSome]
example : check_9ebc8a4e6165_22 true (fun _ => true) false 2 = some "对梅里斯达斡尔族区的财政收支按定补额给予补贴，其定补额可视情况逐年提高" := rfl
example : check_9ebc8a4e6165_22 true (fun _ => false) false 2 = none := rfl
example : check_9ebc8a4e6165_22 true (fun _ => true) true 2 = none := rfl
example : check_9ebc8a4e6165_22 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
