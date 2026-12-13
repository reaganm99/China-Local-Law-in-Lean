import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第十六条（节选）　拒不改正的，予以警告或者通报批评。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_7226f18ca2a7_16 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "拒不改正的" && !excepted && true then some "予以警告或者通报批评" else none
theorem rule_7226f18ca2a7_16 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_7226f18ca2a7_16 s c e stage).isSome = true ↔
    s = true ∧ c "拒不改正的" = true ∧ e = false := by
  simp [check_7226f18ca2a7_16, and_assoc, apply_ite Option.isSome]
example : check_7226f18ca2a7_16 true (fun _ => true) false 0 = some "予以警告或者通报批评" := rfl
example : check_7226f18ca2a7_16 true (fun _ => false) false 0 = none := rfl
example : check_7226f18ca2a7_16 true (fun _ => true) true 0 = none := rfl
example : check_7226f18ca2a7_16 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
