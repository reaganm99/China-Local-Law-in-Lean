import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十二条（节选）　出版行政部门
部门的职能领域与原文称谓
-/
def dept_b45572ad6059_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "出版" "行政部门" = some true)
theorem rule_b45572ad6059_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b45572ad6059_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "出版" "行政部门" = some true := by simp [dept_b45572ad6059_22]
example : dept_b45572ad6059_22 1 true (fun _ a f => some (a == "出版" && f == "行政部门")) = true := by decide
example : dept_b45572ad6059_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b45572ad6059_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_b45572ad6059_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十二条（节选）　城乡规划主管部门
部门的职能领域与原文称谓
-/
def dept_d03b7849f840_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城乡规划" "主管部门" = some true)
theorem rule_d03b7849f840_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d03b7849f840_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "城乡规划" "主管部门" = some true := by simp [dept_d03b7849f840_22]
example : dept_d03b7849f840_22 1 true (fun _ a f => some (a == "城乡规划" && f == "主管部门")) = true := by decide
example : dept_d03b7849f840_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d03b7849f840_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_d03b7849f840_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十六条（节选）　城乡规划主管部门
部门的职能领域与原文称谓
-/
def dept_d03b7849f840_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城乡规划" "主管部门" = some true)
theorem rule_d03b7849f840_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d03b7849f840_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "城乡规划" "主管部门" = some true := by simp [dept_d03b7849f840_26]
example : dept_d03b7849f840_26 1 true (fun _ a f => some (a == "城乡规划" && f == "主管部门")) = true := by decide
example : dept_d03b7849f840_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d03b7849f840_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_d03b7849f840_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第二十九条（节选）　金融监督管理部门
部门的职能领域与原文称谓
-/
def dept_c6df7d35eabf_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "金融" "监督管理部门" = some true)
theorem rule_c6df7d35eabf_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c6df7d35eabf_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "金融" "监督管理部门" = some true := by simp [dept_c6df7d35eabf_29]
example : dept_c6df7d35eabf_29 1 true (fun _ a f => some (a == "金融" && f == "监督管理部门")) = true := by decide
example : dept_c6df7d35eabf_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c6df7d35eabf_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_c6df7d35eabf_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十二条（节选）　城市管理部门
部门的职能领域与原文称谓
-/
def dept_3812ede41d41_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市" "管理部门" = some true)
theorem rule_3812ede41d41_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3812ede41d41_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市" "管理部门" = some true := by simp [dept_3812ede41d41_32]
example : dept_3812ede41d41_32 1 true (fun _ a f => some (a == "城市" && f == "管理部门")) = true := by decide
example : dept_3812ede41d41_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3812ede41d41_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_3812ede41d41_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第三十二条（节选）　公安交通管理部门
部门的职能领域与原文称谓
-/
def dept_7628bfb9f148_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安交通" "管理部门" = some true)
theorem rule_7628bfb9f148_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7628bfb9f148_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安交通" "管理部门" = some true := by simp [dept_7628bfb9f148_32]
example : dept_7628bfb9f148_32 1 true (fun _ a f => some (a == "公安交通" && f == "管理部门")) = true := by decide
example : dept_7628bfb9f148_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7628bfb9f148_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_7628bfb9f148_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_4 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_4 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_4]
example : dept_c64f659481e4_4 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_4 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_4 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_4 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_11 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_11 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_11]
example : dept_c64f659481e4_11 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_11 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_11 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_11 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第十七条（节选）　城市规划主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市规划" "主管部门" = some true)
theorem rule_c64f659481e4_17 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_17 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市规划" "主管部门" = some true := by simp [dept_c64f659481e4_17]
example : dept_c64f659481e4_17 1 true (fun _ a f => some (a == "城市规划" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_17 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_17 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_17 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十一条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_21]
example : dept_c64f659481e4_21 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_26]
example : dept_c64f659481e4_26 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第三十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_30]
example : dept_c64f659481e4_30 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第三十四条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_c64f659481e4_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_c64f659481e4_34 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_c64f659481e4_34 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_c64f659481e4_34]
example : dept_c64f659481e4_34 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_c64f659481e4_34 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_c64f659481e4_34 1 true (fun _ _ _ => none) = false := by decide
example : dept_c64f659481e4_34 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
