import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十九条（节选）　学校对发生的学生人身伤害事故，已履行相应教育、管理职责，行为并无不当的，不承担赔偿责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_328fb01f80c8_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "学校对发生的学生人身伤害事故，已履行相应教育、管理职责，行为并无不当的" && !excepted && true then some "不承担赔偿责任" else none
theorem rule_328fb01f80c8_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_328fb01f80c8_29 s c e stage).isSome = true ↔
    s = true ∧ c "学校对发生的学生人身伤害事故，已履行相应教育、管理职责，行为并无不当的" = true ∧ e = false := by
  simp [check_328fb01f80c8_29, and_assoc, apply_ite Option.isSome]
example : check_328fb01f80c8_29 true (fun _ => true) false 0 = some "不承担赔偿责任" := rfl
example : check_328fb01f80c8_29 true (fun _ => false) false 0 = none := rfl
example : check_328fb01f80c8_29 true (fun _ => true) true 0 = none := rfl
example : check_328fb01f80c8_29 false (fun _ => true) false 1 = none := rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十五条（节选）　没有工作单位的，从见义勇为专项基金（资金）中给予适当补助。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9043f43d9c55_15 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "没有工作单位的" && !excepted && true then some "从见义勇为专项基金（资金）中给予适当补助" else none
theorem rule_9043f43d9c55_15 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9043f43d9c55_15 s c e stage).isSome = true ↔
    s = true ∧ c "没有工作单位的" = true ∧ e = false := by
  simp [check_9043f43d9c55_15, and_assoc, apply_ite Option.isSome]
example : check_9043f43d9c55_15 true (fun _ => true) false 0 = some "从见义勇为专项基金（资金）中给予适当补助" := rfl
example : check_9043f43d9c55_15 true (fun _ => false) false 0 = none := rfl
example : check_9043f43d9c55_15 true (fun _ => true) true 0 = none := rfl
example : check_9043f43d9c55_15 false (fun _ => true) false 1 = none := rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十九条（节选）　见义勇为人员和见义勇为牺牲、完全丧失劳动能力人员的子女，在本市义务教育公办学校就读期间，免收一切费用；
前件和对应事项之期间办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_9043f43d9c55_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "见义勇为人员和见义勇为牺牲、完全丧失劳动能力人员的子女，在本市义务教育公办学校就读期间" && !excepted && (stage == 2) then some "免收一切费用" else none
theorem rule_9043f43d9c55_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_9043f43d9c55_19 s c e stage).isSome = true ↔
    s = true ∧ c "见义勇为人员和见义勇为牺牲、完全丧失劳动能力人员的子女，在本市义务教育公办学校就读期间" = true ∧ e = false ∧ stage = 2 := by
  simp [check_9043f43d9c55_19, and_assoc, apply_ite Option.isSome]
example : check_9043f43d9c55_19 true (fun _ => true) false 2 = some "免收一切费用" := rfl
example : check_9043f43d9c55_19 true (fun _ => false) false 2 = none := rfl
example : check_9043f43d9c55_19 true (fun _ => true) true 2 = none := rfl
example : check_9043f43d9c55_19 true (fun _ => true) false 0 = none := rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三十一条（节选）　违反本条例第二十三条第四项规定，无正当理由不与招标人签订合同的，或者不按照相关文件要求提交履约保证金的，取消其中标资格，保证金不予退还。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ce3e65f7da7d_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第二十三条第四项规定，无正当理由不与招标人签订合同的，或者不按照相关文件要求提交履约保证金的" && !excepted && true then some "取消其中标资格，保证金不予退还" else none
theorem rule_ce3e65f7da7d_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ce3e65f7da7d_31 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第二十三条第四项规定，无正当理由不与招标人签订合同的，或者不按照相关文件要求提交履约保证金的" = true ∧ e = false := by
  simp [check_ce3e65f7da7d_31, and_assoc, apply_ite Option.isSome]
example : check_ce3e65f7da7d_31 true (fun _ => true) false 0 = some "取消其中标资格，保证金不予退还" := rfl
example : check_ce3e65f7da7d_31 true (fun _ => false) false 0 = none := rfl
example : check_ce3e65f7da7d_31 true (fun _ => true) true 0 = none := rfl
example : check_ce3e65f7da7d_31 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
