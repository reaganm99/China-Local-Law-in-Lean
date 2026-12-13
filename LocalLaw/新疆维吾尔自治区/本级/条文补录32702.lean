import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第六条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_6 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_6 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_6]
example : dept_4bcab60e3e1d_6 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_6 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_6 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_6 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十二条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_12]
example : dept_4bcab60e3e1d_12 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十六条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_16]
example : dept_4bcab60e3e1d_16 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十三条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_23]
example : dept_4bcab60e3e1d_23 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十七条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_27]
example : dept_4bcab60e3e1d_27 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第二十八条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_28]
example : dept_4bcab60e3e1d_28 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三十一条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_31 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_31 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_31]
example : dept_4bcab60e3e1d_31 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_31 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_31 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_31 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第三十五条（节选）　林业和草原行政主管部门
部门的职能领域与原文称谓
-/
def dept_4bcab60e3e1d_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true)
theorem rule_4bcab60e3e1d_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bcab60e3e1d_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业和草原" "行政主管部门" = some true := by simp [dept_4bcab60e3e1d_35]
example : dept_4bcab60e3e1d_35 1 true (fun _ a f => some (a == "林业和草原" && f == "行政主管部门")) = true := by decide
example : dept_4bcab60e3e1d_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bcab60e3e1d_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bcab60e3e1d_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第八条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_8]
example : dept_76852e1327f0_8 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_10]
example : dept_76852e1327f0_10 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十三条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_13 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_13 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_13]
example : dept_76852e1327f0_13 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_13 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_13 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_13 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十八条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_18]
example : dept_76852e1327f0_18 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十二条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_22 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_22 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_22]
example : dept_76852e1327f0_22 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_22 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_22 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_22 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十三条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_23 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_23 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_23]
example : dept_76852e1327f0_23 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_23 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_23 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_23 1 false (fun _ _ _ => some true) = false := by decide

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第二十四条（节选）　文化行政主管部门
部门的职能领域与原文称谓
-/
def dept_76852e1327f0_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "文化" "行政主管部门" = some true)
theorem rule_76852e1327f0_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_76852e1327f0_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "文化" "行政主管部门" = some true := by simp [dept_76852e1327f0_24]
example : dept_76852e1327f0_24 1 true (fun _ a f => some (a == "文化" && f == "行政主管部门")) = true := by decide
example : dept_76852e1327f0_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_76852e1327f0_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_76852e1327f0_24 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
