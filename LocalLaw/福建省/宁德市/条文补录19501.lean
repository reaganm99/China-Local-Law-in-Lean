import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第二十七条（节选）　违反本条例第十九条第二项、第三项规定，未同步设计、同步建设、同步验收、同步交付配建幼儿园或者未无条件移交幼儿园和相关建设资料并协助办理不动产登记的，经主管部门责令整改，未整改到位的，作为失信行为记入企业征信系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_aa29410bbfca_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "违反本条例第十九条第二项、第三项规定，未同步设计、同步建设、同步验收、同步交付配建幼儿园或者未无条件移交幼儿园和相关建设资料并协助办理不动产登记的，经主管部门责令整改，未整改到位的" && !excepted && true then some "作为失信行为记入企业征信系统" else none
theorem rule_aa29410bbfca_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_aa29410bbfca_27 s c e stage).isSome = true ↔
    s = true ∧ c "违反本条例第十九条第二项、第三项规定，未同步设计、同步建设、同步验收、同步交付配建幼儿园或者未无条件移交幼儿园和相关建设资料并协助办理不动产登记的，经主管部门责令整改，未整改到位的" = true ∧ e = false := by
  simp [check_aa29410bbfca_27, and_assoc, apply_ite Option.isSome]
example : check_aa29410bbfca_27 true (fun _ => true) false 0 = some "作为失信行为记入企业征信系统" := rfl
example : check_aa29410bbfca_27 true (fun _ => false) false 0 = none := rfl
example : check_aa29410bbfca_27 true (fun _ => true) true 0 = none := rfl
example : check_aa29410bbfca_27 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
