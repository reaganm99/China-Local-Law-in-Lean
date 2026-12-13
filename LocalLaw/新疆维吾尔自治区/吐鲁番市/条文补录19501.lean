import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十九条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_e0cec71978f7_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的" && !excepted && true then some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" else none
theorem rule_e0cec71978f7_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_e0cec71978f7_49 s c e stage).isSome = true ↔
    s = true ∧ c "市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的" = true ∧ e = false := by
  simp [check_e0cec71978f7_49, and_assoc, apply_ite Option.isSome]
example : check_e0cec71978f7_49 true (fun _ => true) false 0 = some "其常务委员会组成人员、专门委员会组成人员的职务相应终止" := rfl
example : check_e0cec71978f7_49 true (fun _ => false) false 0 = none := rfl
example : check_e0cec71978f7_49 true (fun _ => true) true 0 = none := rfl
example : check_e0cec71978f7_49 false (fun _ => true) false 1 = none := rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十七条（节选）　不再批准延期的，区（县）人民政府水行政主管部门注销取水许可证。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ae5f29ab3957_17 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不再批准延期的" && !excepted && true then some "区（县）人民政府水行政主管部门注销取水许可证" else none
theorem rule_ae5f29ab3957_17 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ae5f29ab3957_17 s c e stage).isSome = true ↔
    s = true ∧ c "不再批准延期的" = true ∧ e = false := by
  simp [check_ae5f29ab3957_17, and_assoc, apply_ite Option.isSome]
example : check_ae5f29ab3957_17 true (fun _ => true) false 0 = some "区（县）人民政府水行政主管部门注销取水许可证" := rfl
example : check_ae5f29ab3957_17 true (fun _ => false) false 0 = none := rfl
example : check_ae5f29ab3957_17 true (fun _ => true) true 0 = none := rfl
example : check_ae5f29ab3957_17 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
