import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第五十六条（节选）　对地方性法规的解释要求，需要进行解释的，由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_43791976b6d3_56 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "对地方性法规的解释要求，需要进行解释的" && !excepted && true then some "由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程" else none
theorem rule_43791976b6d3_56 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_43791976b6d3_56 s c e stage).isSome = true ↔
    s = true ∧ c "对地方性法规的解释要求，需要进行解释的" = true ∧ e = false := by
  simp [check_43791976b6d3_56, and_assoc, apply_ite Option.isSome]
example : check_43791976b6d3_56 true (fun _ => true) false 0 = some "由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程" := rfl
example : check_43791976b6d3_56 true (fun _ => false) false 0 = none := rfl
example : check_43791976b6d3_56 true (fun _ => true) true 0 = none := rfl
example : check_43791976b6d3_56 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
