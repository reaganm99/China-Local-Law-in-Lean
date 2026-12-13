import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十九条（节选）　因违反本条例规定应当受到罚款处罚的违法行为人，自愿参加并按要求完成行政执法部门安排的社会服务的，行政执法部门可以对其从轻、减轻或者免予处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_cee220edd7db_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "因违反本条例规定应当受到罚款处罚的违法行为人，自愿参加并按要求完成行政执法部门安排的社会服务的" && !excepted && true then some "行政执法部门可以对其从轻、减轻或者免予处罚" else none
theorem rule_cee220edd7db_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_cee220edd7db_49 s c e stage).isSome = true ↔
    s = true ∧ c "因违反本条例规定应当受到罚款处罚的违法行为人，自愿参加并按要求完成行政执法部门安排的社会服务的" = true ∧ e = false := by
  simp [check_cee220edd7db_49, and_assoc, apply_ite Option.isSome]
example : check_cee220edd7db_49 true (fun _ => true) false 0 = some "行政执法部门可以对其从轻、减轻或者免予处罚" := rfl
example : check_cee220edd7db_49 true (fun _ => false) false 0 = none := rfl
example : check_cee220edd7db_49 true (fun _ => true) true 0 = none := rfl
example : check_cee220edd7db_49 false (fun _ => true) false 1 = none := rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第二十六条（节选）　电梯使用单位为物业服务企业的，电梯维护保养费用由电梯所有权人和物业服务企业在物业服务合同中约定。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_47ce0af61449_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "电梯使用单位为物业服务企业的" && !excepted && true then some "电梯维护保养费用由电梯所有权人和物业服务企业在物业服务合同中约定" else none
theorem rule_47ce0af61449_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_47ce0af61449_26 s c e stage).isSome = true ↔
    s = true ∧ c "电梯使用单位为物业服务企业的" = true ∧ e = false := by
  simp [check_47ce0af61449_26, and_assoc, apply_ite Option.isSome]
example : check_47ce0af61449_26 true (fun _ => true) false 0 = some "电梯维护保养费用由电梯所有权人和物业服务企业在物业服务合同中约定" := rfl
example : check_47ce0af61449_26 true (fun _ => false) false 0 = none := rfl
example : check_47ce0af61449_26 true (fun _ => true) true 0 = none := rfl
example : check_47ce0af61449_26 false (fun _ => true) false 1 = none := rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第二十六条（节选）　革命遗址和纪念设施的所有人或者使用人是保护管理责任人，所有人或者使用人不明确的，所在地的镇人民政府或者街道办事处是保护管理责任人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5af94f86c7f5_26 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "革命遗址和纪念设施的所有人或者使用人是保护管理责任人，所有人或者使用人不明确的" && !excepted && true then some "所在地的镇人民政府或者街道办事处是保护管理责任人" else none
theorem rule_5af94f86c7f5_26 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5af94f86c7f5_26 s c e stage).isSome = true ↔
    s = true ∧ c "革命遗址和纪念设施的所有人或者使用人是保护管理责任人，所有人或者使用人不明确的" = true ∧ e = false := by
  simp [check_5af94f86c7f5_26, and_assoc, apply_ite Option.isSome]
example : check_5af94f86c7f5_26 true (fun _ => true) false 0 = some "所在地的镇人民政府或者街道办事处是保护管理责任人" := rfl
example : check_5af94f86c7f5_26 true (fun _ => false) false 0 = none := rfl
example : check_5af94f86c7f5_26 true (fun _ => true) true 0 = none := rfl
example : check_5af94f86c7f5_26 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
