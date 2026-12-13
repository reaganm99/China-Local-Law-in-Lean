import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第六十三条（节选）　各地区、各部门在探索优化营商环境创新举措中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的，对有关单位和个人依法予以免责或者减轻责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_1b1079f1390b_63 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "各地区、各部门在探索优化营商环境创新举措中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的" && !excepted && true then some "对有关单位和个人依法予以免责或者减轻责任" else none
theorem rule_1b1079f1390b_63 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_1b1079f1390b_63 s c e stage).isSome = true ↔
    s = true ∧ c "各地区、各部门在探索优化营商环境创新举措中出现失误或者偏差，符合规定条件且勤勉尽责、未牟取私利的" = true ∧ e = false := by
  simp [check_1b1079f1390b_63, and_assoc, apply_ite Option.isSome]
example : check_1b1079f1390b_63 true (fun _ => true) false 0 = some "对有关单位和个人依法予以免责或者减轻责任" := rfl
example : check_1b1079f1390b_63 true (fun _ => false) false 0 = none := rfl
example : check_1b1079f1390b_63 true (fun _ => true) true 0 = none := rfl
example : check_1b1079f1390b_63 false (fun _ => true) false 1 = none := rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十六条（节选）　建设单位出售、泄露、非法提供业主信息或者对物业承接查验过程中发现的工程质量问题拒不整改的，认定为失信行为，录入市物业管理信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8e68550ffb2_66 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "建设单位出售、泄露、非法提供业主信息或者对物业承接查验过程中发现的工程质量问题拒不整改的" && !excepted && true then some "认定为失信行为，录入市物业管理信用信息系统" else none
theorem rule_b8e68550ffb2_66 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8e68550ffb2_66 s c e stage).isSome = true ↔
    s = true ∧ c "建设单位出售、泄露、非法提供业主信息或者对物业承接查验过程中发现的工程质量问题拒不整改的" = true ∧ e = false := by
  simp [check_b8e68550ffb2_66, and_assoc, apply_ite Option.isSome]
example : check_b8e68550ffb2_66 true (fun _ => true) false 0 = some "认定为失信行为，录入市物业管理信用信息系统" := rfl
example : check_b8e68550ffb2_66 true (fun _ => false) false 0 = none := rfl
example : check_b8e68550ffb2_66 true (fun _ => true) true 0 = none := rfl
example : check_b8e68550ffb2_66 false (fun _ => true) false 1 = none := rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十八条（节选）　业主委员会成员、物业管理委员会成员有本条例第二十七条规定行为且情节严重的，认定为失信行为，录入市物业管理信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8e68550ffb2_68 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "业主委员会成员、物业管理委员会成员有本条例第二十七条规定行为且情节严重的" && !excepted && true then some "认定为失信行为，录入市物业管理信用信息系统" else none
theorem rule_b8e68550ffb2_68 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8e68550ffb2_68 s c e stage).isSome = true ↔
    s = true ∧ c "业主委员会成员、物业管理委员会成员有本条例第二十七条规定行为且情节严重的" = true ∧ e = false := by
  simp [check_b8e68550ffb2_68, and_assoc, apply_ite Option.isSome]
example : check_b8e68550ffb2_68 true (fun _ => true) false 0 = some "认定为失信行为，录入市物业管理信用信息系统" := rfl
example : check_b8e68550ffb2_68 true (fun _ => false) false 0 = none := rfl
example : check_b8e68550ffb2_68 true (fun _ => true) true 0 = none := rfl
example : check_b8e68550ffb2_68 false (fun _ => true) false 1 = none := rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第六十九条（节选）　业主有欠交物业费行为，经生效的司法裁判文书、仲裁裁决确认后拒不履行的，认定为失信行为，录入市物业管理信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8e68550ffb2_69 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "业主有欠交物业费行为，经生效的司法裁判文书、仲裁裁决确认后拒不履行的" && !excepted && true then some "认定为失信行为，录入市物业管理信用信息系统" else none
theorem rule_b8e68550ffb2_69 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8e68550ffb2_69 s c e stage).isSome = true ↔
    s = true ∧ c "业主有欠交物业费行为，经生效的司法裁判文书、仲裁裁决确认后拒不履行的" = true ∧ e = false := by
  simp [check_b8e68550ffb2_69, and_assoc, apply_ite Option.isSome]
example : check_b8e68550ffb2_69 true (fun _ => true) false 0 = some "认定为失信行为，录入市物业管理信用信息系统" := rfl
example : check_b8e68550ffb2_69 true (fun _ => false) false 0 = none := rfl
example : check_b8e68550ffb2_69 true (fun _ => true) true 0 = none := rfl
example : check_b8e68550ffb2_69 false (fun _ => true) false 1 = none := rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第七十条（节选）　第三方机构在物业管理活动中弄虚作假、误导性陈述或者存在重大遗漏，出具的报告不符合客观实际的，认定为失信行为，录入市物业管理信用信息系统。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b8e68550ffb2_70 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "第三方机构在物业管理活动中弄虚作假、误导性陈述或者存在重大遗漏，出具的报告不符合客观实际的" && !excepted && true then some "认定为失信行为，录入市物业管理信用信息系统" else none
theorem rule_b8e68550ffb2_70 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b8e68550ffb2_70 s c e stage).isSome = true ↔
    s = true ∧ c "第三方机构在物业管理活动中弄虚作假、误导性陈述或者存在重大遗漏，出具的报告不符合客观实际的" = true ∧ e = false := by
  simp [check_b8e68550ffb2_70, and_assoc, apply_ite Option.isSome]
example : check_b8e68550ffb2_70 true (fun _ => true) false 0 = some "认定为失信行为，录入市物业管理信用信息系统" := rfl
example : check_b8e68550ffb2_70 true (fun _ => false) false 0 = none := rfl
example : check_b8e68550ffb2_70 true (fun _ => true) true 0 = none := rfl
example : check_b8e68550ffb2_70 false (fun _ => true) false 1 = none := rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第七十五条（节选）　利用财政性资金设立的科研机构、高等学校和企业，在推进科技创新过程中，作出的决策未能实现预期目标或者因成果转化后续价值发生变化造成损失，负有责任的领导人员和直接责任人员已经履行勤勉尽责义务，未牟取非法利益，决策和实施程序符合规定的，不作负面评价，免除其决策责任。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_b13862ed2e0b_75 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "利用财政性资金设立的科研机构、高等学校和企业，在推进科技创新过程中，作出的决策未能实现预期目标或者因成果转化后续价值发生变化造成损失，负有责任的领导人员和直接责任人员已经履行勤勉尽责义务，未牟取非法利益，决策和实施程序符合规定的" && !excepted && true then some "不作负面评价，免除其决策责任" else none
theorem rule_b13862ed2e0b_75 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_b13862ed2e0b_75 s c e stage).isSome = true ↔
    s = true ∧ c "利用财政性资金设立的科研机构、高等学校和企业，在推进科技创新过程中，作出的决策未能实现预期目标或者因成果转化后续价值发生变化造成损失，负有责任的领导人员和直接责任人员已经履行勤勉尽责义务，未牟取非法利益，决策和实施程序符合规定的" = true ∧ e = false := by
  simp [check_b13862ed2e0b_75, and_assoc, apply_ite Option.isSome]
example : check_b13862ed2e0b_75 true (fun _ => true) false 0 = some "不作负面评价，免除其决策责任" := rfl
example : check_b13862ed2e0b_75 true (fun _ => false) false 0 = none := rfl
example : check_b13862ed2e0b_75 true (fun _ => true) true 0 = none := rfl
example : check_b13862ed2e0b_75 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
