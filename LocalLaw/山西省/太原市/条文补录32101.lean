import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第二十七条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_6db6170ec30e_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_6db6170ec30e_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6db6170ec30e_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_6db6170ec30e_27]
example : dept_6db6170ec30e_27 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_6db6170ec30e_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6db6170ec30e_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_6db6170ec30e_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三十条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_6db6170ec30e_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_6db6170ec30e_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_6db6170ec30e_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_6db6170ec30e_30]
example : dept_6db6170ec30e_30 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_6db6170ec30e_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_6db6170ec30e_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_6db6170ec30e_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二十九条（节选）　价格主管部门
部门的职能领域与原文称谓
-/
def dept_b700a3725558_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "主管部门" = some true)
theorem rule_b700a3725558_29 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b700a3725558_29 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "主管部门" = some true := by simp [dept_b700a3725558_29]
example : dept_b700a3725558_29 1 true (fun _ a f => some (a == "价格" && f == "主管部门")) = true := by decide
example : dept_b700a3725558_29 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b700a3725558_29 1 true (fun _ _ _ => none) = false := by decide
example : dept_b700a3725558_29 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第二十八条（节选）　交通运输行政主管部门
部门的职能领域与原文称谓
-/
def dept_3d90e3285a65_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "行政主管部门" = some true)
theorem rule_3d90e3285a65_28 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_3d90e3285a65_28 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "行政主管部门" = some true := by simp [dept_3d90e3285a65_28]
example : dept_3d90e3285a65_28 1 true (fun _ a f => some (a == "交通运输" && f == "行政主管部门")) = true := by decide
example : dept_3d90e3285a65_28 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_3d90e3285a65_28 1 true (fun _ _ _ => none) = false := by decide
example : dept_3d90e3285a65_28 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第十条（节选）　工商行政管理部门
部门的职能领域与原文称谓
-/
def dept_4bca7d91571b_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "工商行政" "管理部门" = some true)
theorem rule_4bca7d91571b_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_4bca7d91571b_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "工商行政" "管理部门" = some true := by simp [dept_4bca7d91571b_10]
example : dept_4bca7d91571b_10 1 true (fun _ a f => some (a == "工商行政" && f == "管理部门")) = true := by decide
example : dept_4bca7d91571b_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_4bca7d91571b_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_4bca7d91571b_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第七条（节选）　卫生监督机构
部门的职能领域与原文称谓
-/
def dept_dad72953b103_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "监督机构" = some true)
theorem rule_dad72953b103_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_dad72953b103_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "监督机构" = some true := by simp [dept_dad72953b103_7]
example : dept_dad72953b103_7 1 true (fun _ a f => some (a == "卫生" && f == "监督机构")) = true := by decide
example : dept_dad72953b103_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_dad72953b103_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_dad72953b103_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十二条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_58a46af76686_72 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_58a46af76686_72 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_58a46af76686_72 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_58a46af76686_72]
example : dept_58a46af76686_72 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_58a46af76686_72 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_58a46af76686_72 1 true (fun _ _ _ => none) = false := by decide
example : dept_58a46af76686_72 1 false (fun _ _ _ => some true) = false := by decide

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第十五条（节选）　气象主管机构
部门的职能领域与原文称谓
-/
def dept_16545f4b3045_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "气象" "主管机构" = some true)
theorem rule_16545f4b3045_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_16545f4b3045_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "气象" "主管机构" = some true := by simp [dept_16545f4b3045_15]
example : dept_16545f4b3045_15 1 true (fun _ a f => some (a == "气象" && f == "主管机构")) = true := by decide
example : dept_16545f4b3045_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_16545f4b3045_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_16545f4b3045_15 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
