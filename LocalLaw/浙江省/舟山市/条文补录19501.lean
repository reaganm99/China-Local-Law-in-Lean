import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十三条（节选）　列入《国家危险废物名录》或者根据国家危险废物鉴别标准及方法认定属于危险废物的，按照危险废物实施管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_490b523c692c_13 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "列入《国家危险废物名录》或者根据国家危险废物鉴别标准及方法认定属于危险废物的" && !excepted && true then some "按照危险废物实施管理" else none
theorem rule_490b523c692c_13 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_490b523c692c_13 s c e stage).isSome = true ↔
    s = true ∧ c "列入《国家危险废物名录》或者根据国家危险废物鉴别标准及方法认定属于危险废物的" = true ∧ e = false := by
  simp [check_490b523c692c_13, and_assoc, apply_ite Option.isSome]
example : check_490b523c692c_13 true (fun _ => true) false 0 = some "按照危险废物实施管理" := rfl
example : check_490b523c692c_13 true (fun _ => false) false 0 = none := rfl
example : check_490b523c692c_13 true (fun _ => true) true 0 = none := rfl
example : check_490b523c692c_13 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
