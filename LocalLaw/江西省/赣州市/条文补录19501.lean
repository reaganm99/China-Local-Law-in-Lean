import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十八条（节选）　鼓励社会资金参与赣南客家围屋保护，单位和个人依照法律、法规的规定对赣南客家围屋的保护进行公益性捐赠的，依法享受税收方面的优惠。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c6344acd3aa4_38 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "鼓励社会资金参与赣南客家围屋保护，单位和个人依照法律、法规的规定对赣南客家围屋的保护进行公益性捐赠的" && !excepted && true then some "依法享受税收方面的优惠" else none
theorem rule_c6344acd3aa4_38 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c6344acd3aa4_38 s c e stage).isSome = true ↔
    s = true ∧ c "鼓励社会资金参与赣南客家围屋保护，单位和个人依照法律、法规的规定对赣南客家围屋的保护进行公益性捐赠的" = true ∧ e = false := by
  simp [check_c6344acd3aa4_38, and_assoc, apply_ite Option.isSome]
example : check_c6344acd3aa4_38 true (fun _ => true) false 0 = some "依法享受税收方面的优惠" := rfl
example : check_c6344acd3aa4_38 true (fun _ => false) false 0 = none := rfl
example : check_c6344acd3aa4_38 true (fun _ => true) true 0 = none := rfl
example : check_c6344acd3aa4_38 false (fun _ => true) false 1 = none := rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十四条（节选）　各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后，分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
前件和对应事项之事后办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b2672f70f034_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" && !excepted && (stage == 3) then some "分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议" else none
theorem rule_b2672f70f034_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b2672f70f034_44 s c e stage).isSome = true ↔
    s = true ∧ c "各方面提出的意见以及其他有关资料，由常务委员会法制工作机构收集整理后" = true ∧ e = false ∧ stage = 3 := by
  simp [check_b2672f70f034_44, and_assoc, apply_ite Option.isSome]
example : check_b2672f70f034_44 true (fun _ => true) false 3 = some "分送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议" := rfl
example : check_b2672f70f034_44 true (fun _ => false) false 3 = none := rfl
example : check_b2672f70f034_44 true (fun _ => true) true 3 = none := rfl
example : check_b2672f70f034_44 true (fun _ => true) false 0 = none := rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第十九条（节选）　确需进入的，车辆应当事先经公安机关批准，船舶应当事先经交通运输主管部门批准，并采取相应的防止污染措施。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_a65a7667c67c_19 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "确需进入的" && !excepted && true then some "车辆应当事先经公安机关批准，船舶应当事先经交通运输主管部门批准，并采取相应的防止污染措施" else none
theorem rule_a65a7667c67c_19 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_a65a7667c67c_19 s c e stage).isSome = true ↔
    s = true ∧ c "确需进入的" = true ∧ e = false := by
  simp [check_a65a7667c67c_19, and_assoc, apply_ite Option.isSome]
example : check_a65a7667c67c_19 true (fun _ => true) false 0 = some "车辆应当事先经公安机关批准，船舶应当事先经交通运输主管部门批准，并采取相应的防止污染措施" := rfl
example : check_a65a7667c67c_19 true (fun _ => false) false 0 = none := rfl
example : check_a65a7667c67c_19 true (fun _ => true) true 0 = none := rfl
example : check_a65a7667c67c_19 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
