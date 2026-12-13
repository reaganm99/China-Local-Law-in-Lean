import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第三十二条（节选）　本条例施行前已经办理的每户两只的养犬登记按期办理延续登记的，继续有效。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4f3fb5581378_32 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "本条例施行前已经办理的每户两只的养犬登记按期办理延续登记的" && !excepted && true then some "继续有效" else none
theorem rule_4f3fb5581378_32 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4f3fb5581378_32 s c e stage).isSome = true ↔
    s = true ∧ c "本条例施行前已经办理的每户两只的养犬登记按期办理延续登记的" = true ∧ e = false := by
  simp [check_4f3fb5581378_32, and_assoc, apply_ite Option.isSome]
example : check_4f3fb5581378_32 true (fun _ => true) false 0 = some "继续有效" := rfl
example : check_4f3fb5581378_32 true (fun _ => false) false 0 = none := rfl
example : check_4f3fb5581378_32 true (fun _ => true) true 0 = none := rfl
example : check_4f3fb5581378_32 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
