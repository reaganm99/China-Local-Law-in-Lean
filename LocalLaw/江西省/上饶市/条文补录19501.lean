import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十二条（节选）　各方面提出的意见以及其他有关资料，由市人民代表大会常务委员会法制工作机构收集整理后，分送市人民代表大会法制委员会和有关专门委员会或者市人民代表大会常务委员会有关工作机构，并根据需要，印发市人民代表大会常务委员会会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_fd807b6b9127_42 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各方面提出的意见以及其他有关资料，由市人民代表大会常务委员会法制工作机构收集整理后" && !excepted && (stage == 3) then some "分送市人民代表大会法制委员会和有关专门委员会或者市人民代表大会常务委员会有关工作机构，并根据需要，印发市人民代表大会常务委员会会议" else none
theorem rule_fd807b6b9127_42 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_fd807b6b9127_42 s c e stage).isSome = true ↔
    s = true ∧ c "各方面提出的意见以及其他有关资料，由市人民代表大会常务委员会法制工作机构收集整理后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_fd807b6b9127_42, and_assoc, apply_ite Option.isSome]
example : check_fd807b6b9127_42 true (fun _ => true) false 3 = some "分送市人民代表大会法制委员会和有关专门委员会或者市人民代表大会常务委员会有关工作机构，并根据需要，印发市人民代表大会常务委员会会议" := rfl
example : check_fd807b6b9127_42 true (fun _ => false) false 3 = none := rfl
example : check_fd807b6b9127_42 true (fun _ => true) true 3 = none := rfl
example : check_fd807b6b9127_42 true (fun _ => true) false 0 = none := rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第八条（节选）　任何单位和个人都有权劝导、举报道路交通安全违法行为，报告道路交通安全隐患和交通事故，公安机关交通管理部门以及其他有关部门接到举报或者报告后，应当依法及时处理。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_5d7f81370d13_8 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "任何单位和个人都有权劝导、举报道路交通安全违法行为，报告道路交通安全隐患和交通事故，公安机关交通管理部门以及其他有关部门接到举报或者报告后" && !excepted && (stage == 3) then some "应当依法及时处理" else none
theorem rule_5d7f81370d13_8 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_5d7f81370d13_8 s c e stage).isSome = true ↔
    s = true ∧ c "任何单位和个人都有权劝导、举报道路交通安全违法行为，报告道路交通安全隐患和交通事故，公安机关交通管理部门以及其他有关部门接到举报或者报告后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_5d7f81370d13_8, and_assoc, apply_ite Option.isSome]
example : check_5d7f81370d13_8 true (fun _ => true) false 3 = some "应当依法及时处理" := rfl
example : check_5d7f81370d13_8 true (fun _ => false) false 3 = none := rfl
example : check_5d7f81370d13_8 true (fun _ => true) true 3 = none := rfl
example : check_5d7f81370d13_8 true (fun _ => true) false 0 = none := rfl

end LocalLaw.Supplement
