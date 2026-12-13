import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十七条（节选）　常务委员会分组会议审议的意见和各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后，分送法制委员会和有关的专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_69034bfeb53f_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "常务委员会分组会议审议的意见和各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" && !excepted && (stage == 3) then some "分送法制委员会和有关的专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议" else none
theorem rule_69034bfeb53f_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_69034bfeb53f_37 s c e stage).isSome = true ↔
    s = true ∧ c "常务委员会分组会议审议的意见和各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_69034bfeb53f_37, and_assoc, apply_ite Option.isSome]
example : check_69034bfeb53f_37 true (fun _ => true) false 3 = some "分送法制委员会和有关的专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议" := rfl
example : check_69034bfeb53f_37 true (fun _ => false) false 3 = none := rfl
example : check_69034bfeb53f_37 true (fun _ => true) true 3 = none := rfl
example : check_69034bfeb53f_37 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
