import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第五条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_ca579b765dad_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_ca579b765dad_5 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ca579b765dad_5 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_ca579b765dad_5]
example : dept_ca579b765dad_5 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_ca579b765dad_5 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ca579b765dad_5 1 true (fun _ _ _ => none) = false := by decide
example : dept_ca579b765dad_5 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第六条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_ca579b765dad_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_ca579b765dad_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ca579b765dad_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_ca579b765dad_6]
example : dept_ca579b765dad_6 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_ca579b765dad_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ca579b765dad_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_ca579b765dad_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee
原文节选
第十三条（节选）　空中交通管理机构
部门的职能领域与原文称谓
-/
def dept_aa4864d0c08a_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "空中交通" "管理机构" = some true)
theorem rule_aa4864d0c08a_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_aa4864d0c08a_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "空中交通" "管理机构" = some true := by simp [dept_aa4864d0c08a_13]
example : dept_aa4864d0c08a_13 1 true (fun _ a f => some (a == "空中交通" && f == "管理机构")) = true := by decide
example : dept_aa4864d0c08a_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_aa4864d0c08a_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_aa4864d0c08a_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第六条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_6]
example : dept_eee1ab8ac9ee_6 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第十六条（节选）　建设行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "建设" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "建设" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_16]
example : dept_eee1ab8ac9ee_16 1 true (fun _ a f => some (a == "建设" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十一条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_21]
example : dept_eee1ab8ac9ee_21 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十三条（节选）　无线电管理部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "无线电" "管理部门" = some true)
theorem rule_eee1ab8ac9ee_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "无线电" "管理部门" = some true := by simp [dept_eee1ab8ac9ee_23]
example : dept_eee1ab8ac9ee_23 1 true (fun _ a f => some (a == "无线电" && f == "管理部门")) = true := by decide
example : dept_eee1ab8ac9ee_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第二十四条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_24]
example : dept_eee1ab8ac9ee_24 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十六条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_36]
example : dept_eee1ab8ac9ee_36 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十七条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_37]
example : dept_eee1ab8ac9ee_37 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十八条（节选）　教育行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_38 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_38 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_38]
example : dept_eee1ab8ac9ee_38 1 true (fun _ a f => some (a == "教育" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_38 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_38 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_38 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第三十九条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_39 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_39 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_39]
example : dept_eee1ab8ac9ee_39 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_39 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_39 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_39 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十一条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_41 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_41 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_41]
example : dept_eee1ab8ac9ee_41 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_41 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_41 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_41 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十二条（节选）　人民防空行政主管部门
部门的职能领域与原文称谓
-/
def dept_eee1ab8ac9ee_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true)
theorem rule_eee1ab8ac9ee_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_eee1ab8ac9ee_42 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "行政主管部门" = some true := by simp [dept_eee1ab8ac9ee_42]
example : dept_eee1ab8ac9ee_42 1 true (fun _ a f => some (a == "人民防空" && f == "行政主管部门")) = true := by decide
example : dept_eee1ab8ac9ee_42 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_eee1ab8ac9ee_42 1 true (fun _ _ _ => none) = false := by decide
example : dept_eee1ab8ac9ee_42 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十六条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_4729a5747ba5_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_4729a5747ba5_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4729a5747ba5_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_4729a5747ba5_16]
example : dept_4729a5747ba5_16 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_4729a5747ba5_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4729a5747ba5_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_4729a5747ba5_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十七条（节选）　公路管理机构
部门的职能领域与原文称谓
-/
def dept_4729a5747ba5_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公路" "管理机构" = some true)
theorem rule_4729a5747ba5_47 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4729a5747ba5_47 subject inScope competent = true ↔ inScope = true ∧ competent subject "公路" "管理机构" = some true := by simp [dept_4729a5747ba5_47]
example : dept_4729a5747ba5_47 1 true (fun _ a f => some (a == "公路" && f == "管理机构")) = true := by decide
example : dept_4729a5747ba5_47 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4729a5747ba5_47 1 true (fun _ _ _ => none) = false := by decide
example : dept_4729a5747ba5_47 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十五条（节选）　林业主管部门
部门的职能领域与原文称谓
-/
def dept_11f5a6be7026_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "主管部门" = some true)
theorem rule_11f5a6be7026_25 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_11f5a6be7026_25 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "主管部门" = some true := by simp [dept_11f5a6be7026_25]
example : dept_11f5a6be7026_25 1 true (fun _ a f => some (a == "林业" && f == "主管部门")) = true := by decide
example : dept_11f5a6be7026_25 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_11f5a6be7026_25 1 true (fun _ _ _ => none) = false := by decide
example : dept_11f5a6be7026_25 1 false (fun _ _ _ => some true) = false := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第三十条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_71629d58bdc4_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_71629d58bdc4_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_71629d58bdc4_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_71629d58bdc4_30]
example : dept_71629d58bdc4_30 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_71629d58bdc4_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_71629d58bdc4_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_71629d58bdc4_30 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
