import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第四十条（节选）　卫生行政管理部门
部门的职能领域与原文称谓
-/
def dept_ee63266b09b3_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生" "行政管理部门" = some true)
theorem rule_ee63266b09b3_40 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_ee63266b09b3_40 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生" "行政管理部门" = some true := by simp [dept_ee63266b09b3_40]
example : dept_ee63266b09b3_40 1 true (fun _ a f => some (a == "卫生" && f == "行政管理部门")) = true := by decide
example : dept_ee63266b09b3_40 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_ee63266b09b3_40 1 true (fun _ _ _ => none) = false := by decide
example : dept_ee63266b09b3_40 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第九条（节选）　农牧主管部门
部门的职能领域与原文称谓
-/
def dept_f5708e579131_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农牧" "主管部门" = some true)
theorem rule_f5708e579131_9 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_f5708e579131_9 subject inScope competent = true ↔ inScope = true ∧ competent subject "农牧" "主管部门" = some true := by simp [dept_f5708e579131_9]
example : dept_f5708e579131_9 1 true (fun _ a f => some (a == "农牧" && f == "主管部门")) = true := by decide
example : dept_f5708e579131_9 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_f5708e579131_9 1 true (fun _ _ _ => none) = false := by decide
example : dept_f5708e579131_9 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第三十七条（节选）　农牧主管部门
部门的职能领域与原文称谓
-/
def dept_5ece0de69ede_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农牧" "主管部门" = some true)
theorem rule_5ece0de69ede_37 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5ece0de69ede_37 subject inScope competent = true ↔ inScope = true ∧ competent subject "农牧" "主管部门" = some true := by simp [dept_5ece0de69ede_37]
example : dept_5ece0de69ede_37 1 true (fun _ a f => some (a == "农牧" && f == "主管部门")) = true := by decide
example : dept_5ece0de69ede_37 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5ece0de69ede_37 1 true (fun _ _ _ => none) = false := by decide
example : dept_5ece0de69ede_37 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第四十三条（节选）　农业农村主管部门
部门的职能领域与原文称谓
-/
def dept_5ece0de69ede_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "农业农村" "主管部门" = some true)
theorem rule_5ece0de69ede_43 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_5ece0de69ede_43 subject inScope competent = true ↔ inScope = true ∧ competent subject "农业农村" "主管部门" = some true := by simp [dept_5ece0de69ede_43]
example : dept_5ece0de69ede_43 1 true (fun _ a f => some (a == "农业农村" && f == "主管部门")) = true := by decide
example : dept_5ece0de69ede_43 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_5ece0de69ede_43 1 true (fun _ _ _ => none) = false := by decide
example : dept_5ece0de69ede_43 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22a48bca0e13
原文节选
第七条（节选）　国防教育主管部门
部门的职能领域与原文称谓
-/
def dept_1c798feebd99_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "国防教育" "主管部门" = some true)
theorem rule_1c798feebd99_7 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1c798feebd99_7 subject inScope competent = true ↔ inScope = true ∧ competent subject "国防教育" "主管部门" = some true := by simp [dept_1c798feebd99_7]
example : dept_1c798feebd99_7 1 true (fun _ a f => some (a == "国防教育" && f == "主管部门")) = true := by decide
example : dept_1c798feebd99_7 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1c798feebd99_7 1 true (fun _ _ _ => none) = false := by decide
example : dept_1c798feebd99_7 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第十五条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ea174deb3c7_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ea174deb3c7_15 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ea174deb3c7_15 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ea174deb3c7_15]
example : dept_1ea174deb3c7_15 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ea174deb3c7_15 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ea174deb3c7_15 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ea174deb3c7_15 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ea174deb3c7_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ea174deb3c7_32 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ea174deb3c7_32 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ea174deb3c7_32]
example : dept_1ea174deb3c7_32 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ea174deb3c7_32 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ea174deb3c7_32 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ea174deb3c7_32 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十五条（节选）　教育主管部门
部门的职能领域与原文称谓
-/
def dept_1ea174deb3c7_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "教育" "主管部门" = some true)
theorem rule_1ea174deb3c7_35 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ea174deb3c7_35 subject inScope competent = true ↔ inScope = true ∧ competent subject "教育" "主管部门" = some true := by simp [dept_1ea174deb3c7_35]
example : dept_1ea174deb3c7_35 1 true (fun _ a f => some (a == "教育" && f == "主管部门")) = true := by decide
example : dept_1ea174deb3c7_35 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ea174deb3c7_35 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ea174deb3c7_35 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b50d745121d92
原文节选
第三十六条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_1ea174deb3c7_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_1ea174deb3c7_36 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1ea174deb3c7_36 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_1ea174deb3c7_36]
example : dept_1ea174deb3c7_36 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_1ea174deb3c7_36 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1ea174deb3c7_36 1 true (fun _ _ _ => none) = false := by decide
example : dept_1ea174deb3c7_36 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056a40e407275
原文节选
第十九条（节选）　反洗钱行政主管部门
部门的职能领域与原文称谓
-/
def dept_54f2369f4c56_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true)
theorem rule_54f2369f4c56_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_54f2369f4c56_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "反洗钱" "行政主管部门" = some true := by simp [dept_54f2369f4c56_19]
example : dept_54f2369f4c56_19 1 true (fun _ a f => some (a == "反洗钱" && f == "行政主管部门")) = true := by decide
example : dept_54f2369f4c56_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_54f2369f4c56_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_54f2369f4c56_19 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十二条（节选）　卫生健康主管部门
部门的职能领域与原文称谓
-/
def dept_1465f11e94df_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "卫生健康" "主管部门" = some true)
theorem rule_1465f11e94df_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_1465f11e94df_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "卫生健康" "主管部门" = some true := by simp [dept_1465f11e94df_12]
example : dept_1465f11e94df_12 1 true (fun _ a f => some (a == "卫生健康" && f == "主管部门")) = true := by decide
example : dept_1465f11e94df_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_1465f11e94df_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_1465f11e94df_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二十四条（节选）　公安机关交通管理部门
部门的职能领域与原文称谓
-/
def dept_01492ff1935c_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true)
theorem rule_01492ff1935c_24 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_01492ff1935c_24 subject inScope competent = true ↔ inScope = true ∧ competent subject "公安机关交通" "管理部门" = some true := by simp [dept_01492ff1935c_24]
example : dept_01492ff1935c_24 1 true (fun _ a f => some (a == "公安机关交通" && f == "管理部门")) = true := by decide
example : dept_01492ff1935c_24 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_01492ff1935c_24 1 true (fun _ _ _ => none) = false := by decide
example : dept_01492ff1935c_24 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三十三条（节选）　电力主管部门
部门的职能领域与原文称谓
-/
def dept_cf1ce8b61574_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "电力" "主管部门" = some true)
theorem rule_cf1ce8b61574_33 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_cf1ce8b61574_33 subject inScope competent = true ↔ inScope = true ∧ competent subject "电力" "主管部门" = some true := by simp [dept_cf1ce8b61574_33]
example : dept_cf1ce8b61574_33 1 true (fun _ a f => some (a == "电力" && f == "主管部门")) = true := by decide
example : dept_cf1ce8b61574_33 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_cf1ce8b61574_33 1 true (fun _ _ _ => none) = false := by decide
example : dept_cf1ce8b61574_33 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第二十七条（节选）　交通运输主管部门
部门的职能领域与原文称谓
-/
def dept_71cb0ec0684f_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "交通运输" "主管部门" = some true)
theorem rule_71cb0ec0684f_27 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_71cb0ec0684f_27 subject inScope competent = true ↔ inScope = true ∧ competent subject "交通运输" "主管部门" = some true := by simp [dept_71cb0ec0684f_27]
example : dept_71cb0ec0684f_27 1 true (fun _ a f => some (a == "交通运输" && f == "主管部门")) = true := by decide
example : dept_71cb0ec0684f_27 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_71cb0ec0684f_27 1 true (fun _ _ _ => none) = false := by decide
example : dept_71cb0ec0684f_27 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十二条（节选）　人民防空主管部门
部门的职能领域与原文称谓
-/
def dept_460ee8a1af61_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "人民防空" "主管部门" = some true)
theorem rule_460ee8a1af61_12 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_460ee8a1af61_12 subject inScope competent = true ↔ inScope = true ∧ competent subject "人民防空" "主管部门" = some true := by simp [dept_460ee8a1af61_12]
example : dept_460ee8a1af61_12 1 true (fun _ a f => some (a == "人民防空" && f == "主管部门")) = true := by decide
example : dept_460ee8a1af61_12 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_460ee8a1af61_12 1 true (fun _ _ _ => none) = false := by decide
example : dept_460ee8a1af61_12 1 false (fun _ _ _ => some true) = false := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第十九条（节选）　价格行政管理部门
部门的职能领域与原文称谓
-/
def dept_e2c2f9f0e4c1_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) : Bool :=
  decide (inScope = true ∧ competent subject "价格" "行政管理部门" = some true)
theorem rule_e2c2f9f0e4c1_19 (subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool) :
    dept_e2c2f9f0e4c1_19 subject inScope competent = true ↔ inScope = true ∧ competent subject "价格" "行政管理部门" = some true := by simp [dept_e2c2f9f0e4c1_19]
example : dept_e2c2f9f0e4c1_19 1 true (fun _ a f => some (a == "价格" && f == "行政管理部门")) = true := by decide
example : dept_e2c2f9f0e4c1_19 1 true (fun _ _ f => some (f == "其他机构")) = false := by decide
example : dept_e2c2f9f0e4c1_19 1 true (fun _ _ _ => none) = false := by decide
example : dept_e2c2f9f0e4c1_19 1 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
