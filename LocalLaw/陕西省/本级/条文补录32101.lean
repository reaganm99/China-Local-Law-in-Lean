import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第八条（节选）　国防教育主管部门
部门的职能领域与原文称谓
-/
def dept_828322b7f24b_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "国防教育" "主管部门" = some true)
theorem rule_828322b7f24b_8 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_828322b7f24b_8 subject inScope competent = true ↔ inScope = true ∧ competent subject "国防教育" "主管部门" = some true := by simp [dept_828322b7f24b_8]
example : dept_828322b7f24b_8 1 true (fun _ a f => some (a == "国防教育" && f == "主管部门")) = true := by decide
example : dept_828322b7f24b_8 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_828322b7f24b_8 1 true (fun _ _ _ => none) = false := by decide
example : dept_828322b7f24b_8 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十二条（节选）　城乡规划主管部门
部门的职能领域与原文称谓
-/
def dept_ec7ce2025d74_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "城乡规划" "主管部门" = some true)
theorem rule_ec7ce2025d74_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ec7ce2025d74_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "城乡规划" "主管部门" = some true := by simp [dept_ec7ce2025d74_32]
example : dept_ec7ce2025d74_32 1 true (fun _ a f => some (a == "城乡规划" && f == "主管部门")) = true := by decide
example : dept_ec7ce2025d74_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ec7ce2025d74_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_ec7ce2025d74_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十一条（节选）　劳动行政部门
部门的职能领域与原文称谓
-/
def dept_2445d4f8a228_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "劳动" "行政部门" = some true)
theorem rule_2445d4f8a228_21 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_2445d4f8a228_21 subject inScope competent = true ↔ inScope = true ∧ competent subject "劳动" "行政部门" = some true := by simp [dept_2445d4f8a228_21]
example : dept_2445d4f8a228_21 1 true (fun _ a f => some (a == "劳动" && f == "行政部门")) = true := by decide
example : dept_2445d4f8a228_21 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_2445d4f8a228_21 1 true (fun _ _ _ => none) = false := by decide
example : dept_2445d4f8a228_21 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第九条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_b125842349c3_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_b125842349c3_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b125842349c3_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_b125842349c3_9]
example : dept_b125842349c3_9 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_b125842349c3_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b125842349c3_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_b125842349c3_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_b125842349c3_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_b125842349c3_10 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b125842349c3_10 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_b125842349c3_10]
example : dept_b125842349c3_10 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_b125842349c3_10 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b125842349c3_10 1 true (fun _ _ _ => none) = false := by decide
example : dept_b125842349c3_10 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十八条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_b125842349c3_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_b125842349c3_18 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_b125842349c3_18 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_b125842349c3_18]
example : dept_b125842349c3_18 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_b125842349c3_18 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_b125842349c3_18 1 true (fun _ _ _ => none) = false := by decide
example : dept_b125842349c3_18 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第九条（节选）　农业农村行政主管部门
部门的职能领域与原文称谓
-/
def dept_ea4629deffd2_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "行政主管部门" = some true)
theorem rule_ea4629deffd2_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ea4629deffd2_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "行政主管部门" = some true := by simp [dept_ea4629deffd2_9]
example : dept_ea4629deffd2_9 1 true (fun _ a f => some (a == "农业农村" && f == "行政主管部门")) = true := by decide
example : dept_ea4629deffd2_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ea4629deffd2_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_ea4629deffd2_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四十二条（节选）　农业农村行政主管部门
部门的职能领域与原文称谓
-/
def dept_ea4629deffd2_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "行政主管部门" = some true)
theorem rule_ea4629deffd2_42 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ea4629deffd2_42 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "行政主管部门" = some true := by simp [dept_ea4629deffd2_42]
example : dept_ea4629deffd2_42 1 true (fun _ a f => some (a == "农业农村" && f == "行政主管部门")) = true := by decide
example : dept_ea4629deffd2_42 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ea4629deffd2_42 1 true (fun _ _ _ => none) = false := by decide
example : dept_ea4629deffd2_42 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十三条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_d4eb0b0ee6bd_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_d4eb0b0ee6bd_63 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_d4eb0b0ee6bd_63 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_d4eb0b0ee6bd_63]
example : dept_d4eb0b0ee6bd_63 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_d4eb0b0ee6bd_63 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_d4eb0b0ee6bd_63 1 true (fun _ _ _ => none) = false := by decide
example : dept_d4eb0b0ee6bd_63 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十条（节选）　林业行政主管部门
部门的职能领域与原文称谓
-/
def dept_47c4715ba7f8_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "林业" "行政主管部门" = some true)
theorem rule_47c4715ba7f8_30 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_47c4715ba7f8_30 subject inScope competent = true ↔ inScope = true ∧ competent subject "林业" "行政主管部门" = some true := by simp [dept_47c4715ba7f8_30]
example : dept_47c4715ba7f8_30 1 true (fun _ a f => some (a == "林业" && f == "行政主管部门")) = true := by decide
example : dept_47c4715ba7f8_30 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_47c4715ba7f8_30 1 true (fun _ _ _ => none) = false := by decide
example : dept_47c4715ba7f8_30 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十六条（节选）　环境保护行政部门
部门的职能领域与原文称谓
-/
def dept_ac633ebc2004_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "环境保护" "行政部门" = some true)
theorem rule_ac633ebc2004_16 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ac633ebc2004_16 subject inScope competent = true ↔ inScope = true ∧ competent subject "环境保护" "行政部门" = some true := by simp [dept_ac633ebc2004_16]
example : dept_ac633ebc2004_16 1 true (fun _ a f => some (a == "环境保护" && f == "行政部门")) = true := by decide
example : dept_ac633ebc2004_16 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ac633ebc2004_16 1 true (fun _ _ _ => none) = false := by decide
example : dept_ac633ebc2004_16 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十二条（节选）　农业行政管理部门
部门的职能领域与原文称谓
-/
def dept_e3264b2340ff_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业" "行政管理部门" = some true)
theorem rule_e3264b2340ff_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e3264b2340ff_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业" "行政管理部门" = some true := by simp [dept_e3264b2340ff_12]
example : dept_e3264b2340ff_12 1 true (fun _ a f => some (a == "农业" && f == "行政管理部门")) = true := by decide
example : dept_e3264b2340ff_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e3264b2340ff_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_e3264b2340ff_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十六条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_cd25b39cb4e5_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_cd25b39cb4e5_26 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cd25b39cb4e5_26 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_cd25b39cb4e5_26]
example : dept_cd25b39cb4e5_26 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_cd25b39cb4e5_26 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cd25b39cb4e5_26 1 true (fun _ _ _ => none) = false := by decide
example : dept_cd25b39cb4e5_26 1 false (fun _ _ _ => some true) = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十六条（节选）　司法行政部门
部门的职能领域与原文称谓
-/
def dept_cd25b39cb4e5_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "司法" "行政部门" = some true)
theorem rule_cd25b39cb4e5_46 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cd25b39cb4e5_46 subject inScope competent = true ↔ inScope = true ∧ competent subject "司法" "行政部门" = some true := by simp [dept_cd25b39cb4e5_46]
example : dept_cd25b39cb4e5_46 1 true (fun _ a f => some (a == "司法" && f == "行政部门")) = true := by decide
example : dept_cd25b39cb4e5_46 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cd25b39cb4e5_46 1 true (fun _ _ _ => none) = false := by decide
example : dept_cd25b39cb4e5_46 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
