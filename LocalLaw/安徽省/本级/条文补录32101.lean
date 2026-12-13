import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十条（节选）　商务主管部门
部门的职能领域与原文称谓
-/
def dept_9698b9dfea35_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "商务" "主管部门" = some true)
theorem rule_9698b9dfea35_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_9698b9dfea35_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "商务" "主管部门" = some true := by simp [dept_9698b9dfea35_10]
example : dept_9698b9dfea35_10 1 true (fun _ a f => some (a == "商务" && f == "主管部门")) = true := by decide
example : dept_9698b9dfea35_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_9698b9dfea35_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_9698b9dfea35_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十八条（节选）　建设主管部门
部门的职能领域与原文称谓
-/
def dept_4d620c48defe_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "主管部门" = some true)
theorem rule_4d620c48defe_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4d620c48defe_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "建设" "主管部门" = some true := by simp [dept_4d620c48defe_28]
example : dept_4d620c48defe_28 1 true (fun _ a f => some (a == "建设" && f == "主管部门")) = true := by decide
example : dept_4d620c48defe_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4d620c48defe_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_4d620c48defe_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_13a30ea78c84_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_13a30ea78c84_5]
example : dept_13a30ea78c84_5 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_13a30ea78c84_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_13a30ea78c84_7]
example : dept_13a30ea78c84_7 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_13a30ea78c84_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_13a30ea78c84_10]
example : dept_13a30ea78c84_10 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第十九条（节选）　自然资源主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "自然资源" "主管部门" = some true)
theorem rule_13a30ea78c84_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "自然资源" "主管部门" = some true := by simp [dept_13a30ea78c84_19]
example : dept_13a30ea78c84_19 1 true (fun _ a f => some (a == "自然资源" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第二十七条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_13a30ea78c84_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_13a30ea78c84_27]
example : dept_13a30ea78c84_27 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第四十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_13a30ea78c84_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_13a30ea78c84_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_13a30ea78c84_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_13a30ea78c84_40]
example : dept_13a30ea78c84_40 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_13a30ea78c84_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_13a30ea78c84_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_13a30ea78c84_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十八条（节选）　渔业行政主管部门
部门的职能领域与原文称谓
-/
def dept_8d566647e2ed_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "渔业" "行政主管部门" = some true)
theorem rule_8d566647e2ed_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_8d566647e2ed_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "渔业" "行政主管部门" = some true := by simp [dept_8d566647e2ed_28]
example : dept_8d566647e2ed_28 1 true (fun _ a f => some (a == "渔业" && f == "行政主管部门")) = true := by decide
example : dept_8d566647e2ed_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_8d566647e2ed_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_8d566647e2ed_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十八条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_aef7a980b8d3_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_aef7a980b8d3_58 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_aef7a980b8d3_58 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_aef7a980b8d3_58]
example : dept_aef7a980b8d3_58 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_aef7a980b8d3_58 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_aef7a980b8d3_58 1 true (fun _ _ _ => none) = false := by decide
example : dept_aef7a980b8d3_58 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五十一条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_c64f875be52e_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_c64f875be52e_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f875be52e_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_c64f875be52e_51]
example : dept_c64f875be52e_51 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_c64f875be52e_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f875be52e_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f875be52e_51 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第十九条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_60c97001bf12_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_60c97001bf12_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_60c97001bf12_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_60c97001bf12_19]
example : dept_60c97001bf12_19 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_60c97001bf12_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_60c97001bf12_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_60c97001bf12_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_a0207cd7bf41_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_a0207cd7bf41_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a0207cd7bf41_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_a0207cd7bf41_4]
example : dept_a0207cd7bf41_4 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_a0207cd7bf41_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a0207cd7bf41_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_a0207cd7bf41_4 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
