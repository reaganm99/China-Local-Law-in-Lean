import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第十七条（节选）　养犬人无正当理由逾期不认领的，视为弃养犬；
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e9d04fe8975e_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "养犬人无正当理由逾期不认领的" && !excepted && true then some "视为弃养犬" else none
theorem rule_e9d04fe8975e_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e9d04fe8975e_17 s c e stage).isSome = true ↔
    s = true ∧ c "养犬人无正当理由逾期不认领的" = true ∧ e = false := by
  simp [check_e9d04fe8975e_17, and_assoc, apply_ite Option.isSome]
example : check_e9d04fe8975e_17 true (fun _ => true) false 0 = some "视为弃养犬" := rfl
example : check_e9d04fe8975e_17 true (fun _ => false) false 0 = none := rfl
example : check_e9d04fe8975e_17 true (fun _ => true) true 0 = none := rfl
example : check_e9d04fe8975e_17 false (fun _ => true) false 1 = none := rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十九条（节选）　检察机关在履行职责中发现破坏古树名木资源、古树名木生长环境等损害国家利益或者社会公共利益行为的，依法提出检察建议、支持起诉或者提起公益诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_0a9fe1ffa936_29 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "检察机关在履行职责中发现破坏古树名木资源、古树名木生长环境等损害国家利益或者社会公共利益行为的" && !excepted && true then some "依法提出检察建议、支持起诉或者提起公益诉讼" else none
theorem rule_0a9fe1ffa936_29 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_0a9fe1ffa936_29 s c e stage).isSome = true ↔
    s = true ∧ c "检察机关在履行职责中发现破坏古树名木资源、古树名木生长环境等损害国家利益或者社会公共利益行为的" = true ∧ e = false := by
  simp [check_0a9fe1ffa936_29, and_assoc, apply_ite Option.isSome]
example : check_0a9fe1ffa936_29 true (fun _ => true) false 0 = some "依法提出检察建议、支持起诉或者提起公益诉讼" := rfl
example : check_0a9fe1ffa936_29 true (fun _ => false) false 0 = none := rfl
example : check_0a9fe1ffa936_29 true (fun _ => true) true 0 = none := rfl
example : check_0a9fe1ffa936_29 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
