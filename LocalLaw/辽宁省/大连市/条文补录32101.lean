import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十一条（节选）　劳动保障行政部门
部门的职能领域与原文称谓
-/
def dept_2b221d147d5a_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动保障" "行政部门" = some true)
theorem rule_2b221d147d5a_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2b221d147d5a_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动保障" "行政部门" = some true := by simp [dept_2b221d147d5a_21]
example : dept_2b221d147d5a_21 1 true (fun _ a f => some (a == "劳动保障" && f == "行政部门")) = true := by decide
example : dept_2b221d147d5a_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2b221d147d5a_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_2b221d147d5a_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十条（节选）　自然资源主管部门
部门的职能领域与原文称谓
-/
def dept_a10de80f26eb_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "自然资源" "主管部门" = some true)
theorem rule_a10de80f26eb_50 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a10de80f26eb_50 subject inScope competent = true ↔ inScope = true ∧ competent subject "自然资源" "主管部门" = some true := by simp [dept_a10de80f26eb_50]
example : dept_a10de80f26eb_50 1 true (fun _ a f => some (a == "自然资源" && f == "主管部门")) = true := by decide
example : dept_a10de80f26eb_50 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a10de80f26eb_50 1 true (fun _ _ _ => none) = false := by decide
example : dept_a10de80f26eb_50 1 false (fun _ _ _ => some true) = false := by decide

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十四条（节选）　城市管理主管部门
部门的职能领域与原文称谓
-/
def dept_a3e1d093d421_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市管理" "主管部门" = some true)
theorem rule_a3e1d093d421_14 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a3e1d093d421_14 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市管理" "主管部门" = some true := by simp [dept_a3e1d093d421_14]
example : dept_a3e1d093d421_14 1 true (fun _ a f => some (a == "城市管理" && f == "主管部门")) = true := by decide
example : dept_a3e1d093d421_14 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a3e1d093d421_14 1 true (fun _ _ _ => none) = false := by decide
example : dept_a3e1d093d421_14 1 false (fun _ _ _ => some true) = false := by decide

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十六条（节选）　城市管理主管部门
部门的职能领域与原文称谓
-/
def dept_a3e1d093d421_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城市管理" "主管部门" = some true)
theorem rule_a3e1d093d421_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_a3e1d093d421_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "城市管理" "主管部门" = some true := by simp [dept_a3e1d093d421_16]
example : dept_a3e1d093d421_16 1 true (fun _ a f => some (a == "城市管理" && f == "主管部门")) = true := by decide
example : dept_a3e1d093d421_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_a3e1d093d421_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_a3e1d093d421_16 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
