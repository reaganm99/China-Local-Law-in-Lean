import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十六条（节选）　法规草案形成后，代表大会有关专门委员会和州人民政府有关部门要及时完成向上级国家机关的汇报、协调、征求意见等工作。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_820c4fada633_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "法规草案形成后" && !excepted && (stage == 3) then some "代表大会有关专门委员会和州人民政府有关部门要及时完成向上级国家机关的汇报、协调、征求意见等工作" else none
theorem rule_820c4fada633_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_820c4fada633_16 s c e stage).isSome = true ↔
    s = true ∧ c "法规草案形成后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_820c4fada633_16, and_assoc, apply_ite Option.isSome]
example : check_820c4fada633_16 true (fun _ => true) false 3 = some "代表大会有关专门委员会和州人民政府有关部门要及时完成向上级国家机关的汇报、协调、征求意见等工作" := rfl
example : check_820c4fada633_16 true (fun _ => false) false 3 = none := rfl
example : check_820c4fada633_16 true (fun _ => true) true 3 = none := rfl
example : check_820c4fada633_16 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
