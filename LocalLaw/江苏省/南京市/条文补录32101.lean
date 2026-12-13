import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第五十一条（节选）　畜牧兽医主管部门
部门的职能领域与原文称谓
-/
def dept_7856588b0f28_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true)
theorem rule_7856588b0f28_51 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7856588b0f28_51 subject inScope competent = true ↔ inScope = true ∧ competent subject "畜牧兽医" "主管部门" = some true := by simp [dept_7856588b0f28_51]
example : dept_7856588b0f28_51 1 true (fun _ a f => some (a == "畜牧兽医" && f == "主管部门")) = true := by decide
example : dept_7856588b0f28_51 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7856588b0f28_51 1 true (fun _ _ _ => none) = false := by decide
example : dept_7856588b0f28_51 1 false (fun _ _ _ => some true) = false := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十八条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_7d869faea8dd_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_7d869faea8dd_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_7d869faea8dd_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_7d869faea8dd_28]
example : dept_7d869faea8dd_28 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_7d869faea8dd_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_7d869faea8dd_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_7d869faea8dd_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十四条（节选）　交通运输行政主管部门
部门的职能领域与原文称谓
-/
def dept_44474dc3f795_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "行政主管部门" = some true)
theorem rule_44474dc3f795_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_44474dc3f795_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "行政主管部门" = some true := by simp [dept_44474dc3f795_24]
example : dept_44474dc3f795_24 1 true (fun _ a f => some (a == "交通运输" && f == "行政主管部门")) = true := by decide
example : dept_44474dc3f795_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_44474dc3f795_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_44474dc3f795_24 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
