import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十八条（节选）　在受质询机关答复前，提案人要求撤回质询案的，质询即行终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7984eee300de_58 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "在受质询机关答复前，提案人要求撤回质询案的" && !excepted && true then some "质询即行终止" else none
theorem rule_7984eee300de_58 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7984eee300de_58 s c e stage).isSome = true ↔
    s = true ∧ c "在受质询机关答复前，提案人要求撤回质询案的" = true ∧ e = false := by
  simp [check_7984eee300de_58, and_assoc, apply_ite Option.isSome]
example : check_7984eee300de_58 true (fun _ => true) false 0 = some "质询即行终止" := rfl
example : check_7984eee300de_58 true (fun _ => false) false 0 = none := rfl
example : check_7984eee300de_58 true (fun _ => true) true 0 = none := rfl
example : check_7984eee300de_58 false (fun _ => true) false 1 = none := rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六十六条（节选）　全体会议进行表决和选举时，代表不进行大会发言。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7984eee300de_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "全体会议进行表决和选举时" && !excepted && (stage == 2) then some "代表不进行大会发言" else none
theorem rule_7984eee300de_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7984eee300de_66 s c e stage).isSome = true ↔
    s = true ∧ c "全体会议进行表决和选举时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_7984eee300de_66, and_assoc, apply_ite Option.isSome]
example : check_7984eee300de_66 true (fun _ => true) false 2 = some "代表不进行大会发言" := rfl
example : check_7984eee300de_66 true (fun _ => false) false 2 = none := rfl
example : check_7984eee300de_66 true (fun _ => true) true 2 = none := rfl
example : check_7984eee300de_66 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
