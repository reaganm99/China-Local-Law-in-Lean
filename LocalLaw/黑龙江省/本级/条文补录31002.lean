import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第三十一条（节选）　依照前款规定，在紧急防汛期所采取的应急措施，在汛期结束后，依照有关法律法规向有关部门补办手续、依法补偿或作其他处理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d2e42380659c_31 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "依照前款规定，在紧急防汛期所采取的应急措施，在汛期结束后" && !excepted && (stage == 3) then some "依照有关法律法规向有关部门补办手续、依法补偿或作其他处理" else none
theorem rule_d2e42380659c_31 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d2e42380659c_31 s c e stage).isSome = true ↔
    s = true ∧ c "依照前款规定，在紧急防汛期所采取的应急措施，在汛期结束后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_d2e42380659c_31, and_assoc, apply_ite Option.isSome]
example : check_d2e42380659c_31 true (fun _ => true) false 3 = some "依照有关法律法规向有关部门补办手续、依法补偿或作其他处理" := rfl
example : check_d2e42380659c_31 true (fun _ => false) false 3 = none := rfl
example : check_d2e42380659c_31 true (fun _ => true) true 3 = none := rfl
example : check_d2e42380659c_31 true (fun _ => true) false 0 = none := rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第四十三条（节选）　阻碍、威胁防汛指挥机构、水行政主管部门或者流域管理机构的工作人员依法执行职务，构成犯罪的，依法追究刑事责任;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d2e42380659c_43 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "阻碍、威胁防汛指挥机构、水行政主管部门或者流域管理机构的工作人员依法执行职务，构成犯罪的" && !excepted && true then some "依法追究刑事责任" else none
theorem rule_d2e42380659c_43 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d2e42380659c_43 s c e stage).isSome = true ↔
    s = true ∧ c "阻碍、威胁防汛指挥机构、水行政主管部门或者流域管理机构的工作人员依法执行职务，构成犯罪的" = true ∧ e = false := by
  simp [check_d2e42380659c_43, and_assoc, apply_ite Option.isSome]
example : check_d2e42380659c_43 true (fun _ => true) false 0 = some "依法追究刑事责任" := rfl
example : check_d2e42380659c_43 true (fun _ => false) false 0 = none := rfl
example : check_d2e42380659c_43 true (fun _ => true) true 0 = none := rfl
example : check_d2e42380659c_43 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
