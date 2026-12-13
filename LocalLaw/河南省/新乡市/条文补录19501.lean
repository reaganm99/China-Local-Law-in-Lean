import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第五十五条（节选）　依照本条例规定按面积处以罚款的，不足一平方米的按照一平方米计算。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_bb090d543ca6_55 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依照本条例规定按面积处以罚款的" && !excepted && true then some "不足一平方米的按照一平方米计算" else none
theorem rule_bb090d543ca6_55 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_bb090d543ca6_55 s c e stage).isSome = true ↔
    s = true ∧ c "依照本条例规定按面积处以罚款的" = true ∧ e = false := by
  simp [check_bb090d543ca6_55, and_assoc, apply_ite Option.isSome]
example : check_bb090d543ca6_55 true (fun _ => true) false 0 = some "不足一平方米的按照一平方米计算" := rfl
example : check_bb090d543ca6_55 true (fun _ => false) false 0 = none := rfl
example : check_bb090d543ca6_55 true (fun _ => true) true 0 = none := rfl
example : check_bb090d543ca6_55 false (fun _ => true) false 1 = none := rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十五条（节选）　违反本条例规定应当受到罚款处罚的，违法行为人可以向拟实施处罚的行政执法部门申请参加与文明行为促进工作相关的社会服务，经拟实施处罚的行政执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免予罚款。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7455332e5ef5_25 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例规定应当受到罚款处罚的，违法行为人可以向拟实施处罚的行政执法部门申请参加与文明行为促进工作相关的社会服务，经拟实施处罚的行政执法部门同意并完成相应社会服务的" && !excepted && true then some "可以依法从轻、减轻或者免予罚款" else none
theorem rule_7455332e5ef5_25 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7455332e5ef5_25 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例规定应当受到罚款处罚的，违法行为人可以向拟实施处罚的行政执法部门申请参加与文明行为促进工作相关的社会服务，经拟实施处罚的行政执法部门同意并完成相应社会服务的" = true ∧ e = false := by
  simp [check_7455332e5ef5_25, and_assoc, apply_ite Option.isSome]
example : check_7455332e5ef5_25 true (fun _ => true) false 0 = some "可以依法从轻、减轻或者免予罚款" := rfl
example : check_7455332e5ef5_25 true (fun _ => false) false 0 = none := rfl
example : check_7455332e5ef5_25 true (fun _ => true) true 0 = none := rfl
example : check_7455332e5ef5_25 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
