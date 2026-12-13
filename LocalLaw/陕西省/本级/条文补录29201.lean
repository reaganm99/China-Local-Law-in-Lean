import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第八条（节选）　省人民政府设立
机关与会议行为对应
-/
def check_614625c854e5_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_614625c854e5_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_614625c854e5_8 who act same scope status = true ↔ who = "省人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_614625c854e5_8, and_assoc]
example : check_614625c854e5_8 "省人民政府" "设立" true true (some true) = true := by decide
example : check_614625c854e5_8 "省人民政府" "设立" true true (some false) = false := by decide
example : check_614625c854e5_8 "省人民政府" "设立" true true none = false := by decide
example : check_614625c854e5_8 "另一机关" "设立" true true (some true) = false := by decide
example : check_614625c854e5_8 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十五条（节选）　提请常务委员会审议
提请议决的对象和环节
-/
def check_c57462ae784f_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请审议" && sameMatter && scope && onRecord == some true
theorem rule_c57462ae784f_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c57462ae784f_15 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c57462ae784f_15, and_assoc]
example : check_c57462ae784f_15 "常务委员会" "提请审议" true true (some true) = true := by decide
example : check_c57462ae784f_15 "常务委员会" "提请审议" true true (some false) = false := by decide
example : check_c57462ae784f_15 "常务委员会" "提请审议" true true none = false := by decide
example : check_c57462ae784f_15 "另一机关" "提请审议" true true (some true) = false := by decide
example : check_c57462ae784f_15 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十二条（节选）　常务委员会任免
机关与会议行为对应
-/
def check_c57462ae784f_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_c57462ae784f_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c57462ae784f_22 who act same scope status = true ↔ who = "常务委员会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c57462ae784f_22, and_assoc]
example : check_c57462ae784f_22 "常务委员会" "任免" true true (some true) = true := by decide
example : check_c57462ae784f_22 "常务委员会" "任免" true true (some false) = false := by decide
example : check_c57462ae784f_22 "常务委员会" "任免" true true none = false := by decide
example : check_c57462ae784f_22 "另一机关" "任免" true true (some true) = false := by decide
example : check_c57462ae784f_22 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十六条（节选）　向设区的市、县（市）城乡规划主管部门申请
向特定机关报告或申请
-/
def check_ec7ce2025d74_46 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "设区的市、县（市）城乡规划主管部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_ec7ce2025d74_46 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ec7ce2025d74_46 who act same scope status = true ↔ who = "设区的市、县（市）城乡规划主管部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ec7ce2025d74_46, and_assoc]
example : check_ec7ce2025d74_46 "设区的市、县（市）城乡规划主管部门" "申请" true true (some true) = true := by decide
example : check_ec7ce2025d74_46 "设区的市、县（市）城乡规划主管部门" "申请" true true (some false) = false := by decide
example : check_ec7ce2025d74_46 "设区的市、县（市）城乡规划主管部门" "申请" true true none = false := by decide
example : check_ec7ce2025d74_46 "另一机关" "申请" true true (some true) = false := by decide
example : check_ec7ce2025d74_46 "设区的市、县（市）城乡规划主管部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十六条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_ea4629deffd2_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_ea4629deffd2_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ea4629deffd2_26 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ea4629deffd2_26, and_assoc]
example : check_ea4629deffd2_26 "省人民政府" "批准" true true (some true) = true := by decide
example : check_ea4629deffd2_26 "省人民政府" "批准" true true (some false) = false := by decide
example : check_ea4629deffd2_26 "省人民政府" "批准" true true none = false := by decide
example : check_ea4629deffd2_26 "另一机关" "批准" true true (some true) = false := by decide
example : check_ea4629deffd2_26 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十八条（节选）　人民法院受理
机关与会议行为对应
-/
def check_9820746e7b81_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人民法院" && phase == "受理" && sameMatter && scope && onRecord == some true
theorem rule_9820746e7b81_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_9820746e7b81_28 who act same scope status = true ↔ who = "人民法院" ∧ act = "受理" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_9820746e7b81_28, and_assoc]
example : check_9820746e7b81_28 "人民法院" "受理" true true (some true) = true := by decide
example : check_9820746e7b81_28 "人民法院" "受理" true true (some false) = false := by decide
example : check_9820746e7b81_28 "人民法院" "受理" true true none = false := by decide
example : check_9820746e7b81_28 "另一机关" "受理" true true (some true) = false := by decide
example : check_9820746e7b81_28 "人民法院" "另一环节" true true (some true) = false := by decide

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十三条（节选）　报本级人民政府批准
报请办理环节与受文机关
-/
def check_0c9f6a7a60d7_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_0c9f6a7a60d7_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0c9f6a7a60d7_13 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0c9f6a7a60d7_13, and_assoc]
example : check_0c9f6a7a60d7_13 "本级人民政府" "报送批准" true true (some true) = true := by decide
example : check_0c9f6a7a60d7_13 "本级人民政府" "报送批准" true true (some false) = false := by decide
example : check_0c9f6a7a60d7_13 "本级人民政府" "报送批准" true true none = false := by decide
example : check_0c9f6a7a60d7_13 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_0c9f6a7a60d7_13 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十条（节选）　报省级以上生态环境主管部门审查批准
报请办理环节与受文机关
-/
def check_66410aa3f088_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省级以上生态环境主管部门" && phase == "报送审查批准" && sameMatter && scope && onRecord == some true
theorem rule_66410aa3f088_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_66410aa3f088_10 who act same scope status = true ↔ who = "省级以上生态环境主管部门" ∧ act = "报送审查批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_66410aa3f088_10, and_assoc]
example : check_66410aa3f088_10 "省级以上生态环境主管部门" "报送审查批准" true true (some true) = true := by decide
example : check_66410aa3f088_10 "省级以上生态环境主管部门" "报送审查批准" true true (some false) = false := by decide
example : check_66410aa3f088_10 "省级以上生态环境主管部门" "报送审查批准" true true none = false := by decide
example : check_66410aa3f088_10 "另一机关" "报送审查批准" true true (some true) = false := by decide
example : check_66410aa3f088_10 "省级以上生态环境主管部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十八条（节选）　向作业地设区的市生态环境主管部门备案
向特定机关报告或申请
-/
def check_66410aa3f088_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "作业地设区的市生态环境主管部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_66410aa3f088_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_66410aa3f088_18 who act same scope status = true ↔ who = "作业地设区的市生态环境主管部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_66410aa3f088_18, and_assoc]
example : check_66410aa3f088_18 "作业地设区的市生态环境主管部门" "备案" true true (some true) = true := by decide
example : check_66410aa3f088_18 "作业地设区的市生态环境主管部门" "备案" true true (some false) = false := by decide
example : check_66410aa3f088_18 "作业地设区的市生态环境主管部门" "备案" true true none = false := by decide
example : check_66410aa3f088_18 "另一机关" "备案" true true (some true) = false := by decide
example : check_66410aa3f088_18 "作业地设区的市生态环境主管部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十条（节选）　报县级以上林业行政主管部门同意
报请办理环节与受文机关
-/
def check_c71534bd0c83_40 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上林业行政主管部门" && phase == "报送同意" && sameMatter && scope && onRecord == some true
theorem rule_c71534bd0c83_40 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c71534bd0c83_40 who act same scope status = true ↔ who = "县级以上林业行政主管部门" ∧ act = "报送同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c71534bd0c83_40, and_assoc]
example : check_c71534bd0c83_40 "县级以上林业行政主管部门" "报送同意" true true (some true) = true := by decide
example : check_c71534bd0c83_40 "县级以上林业行政主管部门" "报送同意" true true (some false) = false := by decide
example : check_c71534bd0c83_40 "县级以上林业行政主管部门" "报送同意" true true none = false := by decide
example : check_c71534bd0c83_40 "另一机关" "报送同意" true true (some true) = false := by decide
example : check_c71534bd0c83_40 "县级以上林业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第二十六条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_b0d0a0fc89a5_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_b0d0a0fc89a5_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b0d0a0fc89a5_26 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b0d0a0fc89a5_26, and_assoc]
example : check_b0d0a0fc89a5_26 "省人民政府" "批准" true true (some true) = true := by decide
example : check_b0d0a0fc89a5_26 "省人民政府" "批准" true true (some false) = false := by decide
example : check_b0d0a0fc89a5_26 "省人民政府" "批准" true true none = false := by decide
example : check_b0d0a0fc89a5_26 "另一机关" "批准" true true (some true) = false := by decide
example : check_b0d0a0fc89a5_26 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十四条（节选）　经省卫生和计划生育行政部门批准
经指定机关办理的程序前提
-/
def check_cd25b39cb4e5_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省卫生和计划生育行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_cd25b39cb4e5_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_cd25b39cb4e5_24 who act same scope status = true ↔ who = "省卫生和计划生育行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_cd25b39cb4e5_24, and_assoc]
example : check_cd25b39cb4e5_24 "省卫生和计划生育行政部门" "批准" true true (some true) = true := by decide
example : check_cd25b39cb4e5_24 "省卫生和计划生育行政部门" "批准" true true (some false) = false := by decide
example : check_cd25b39cb4e5_24 "省卫生和计划生育行政部门" "批准" true true none = false := by decide
example : check_cd25b39cb4e5_24 "另一机关" "批准" true true (some true) = false := by decide
example : check_cd25b39cb4e5_24 "省卫生和计划生育行政部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十八条（节选）　向卫生和计划生育行政部门报告
向特定机关报告或申请
-/
def check_cd25b39cb4e5_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "卫生和计划生育行政部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_cd25b39cb4e5_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_cd25b39cb4e5_28 who act same scope status = true ↔ who = "卫生和计划生育行政部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_cd25b39cb4e5_28, and_assoc]
example : check_cd25b39cb4e5_28 "卫生和计划生育行政部门" "报告" true true (some true) = true := by decide
example : check_cd25b39cb4e5_28 "卫生和计划生育行政部门" "报告" true true (some false) = false := by decide
example : check_cd25b39cb4e5_28 "卫生和计划生育行政部门" "报告" true true none = false := by decide
example : check_cd25b39cb4e5_28 "另一机关" "报告" true true (some true) = false := by decide
example : check_cd25b39cb4e5_28 "卫生和计划生育行政部门" "另一环节" true true (some true) = false := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十二条（节选）　经省、设区的市、县（市、区）人民政府决定
经指定机关办理的程序前提
-/
def check_3a6329e2eed0_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省、设区的市、县（市、区）人民政府" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_3a6329e2eed0_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3a6329e2eed0_22 who act same scope status = true ↔ who = "省、设区的市、县（市、区）人民政府" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3a6329e2eed0_22, and_assoc]
example : check_3a6329e2eed0_22 "省、设区的市、县（市、区）人民政府" "决定" true true (some true) = true := by decide
example : check_3a6329e2eed0_22 "省、设区的市、县（市、区）人民政府" "决定" true true (some false) = false := by decide
example : check_3a6329e2eed0_22 "省、设区的市、县（市、区）人民政府" "决定" true true none = false := by decide
example : check_3a6329e2eed0_22 "另一机关" "决定" true true (some true) = false := by decide
example : check_3a6329e2eed0_22 "省、设区的市、县（市、区）人民政府" "另一环节" true true (some true) = false := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十九条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_0e4ea36d8450_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_0e4ea36d8450_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0e4ea36d8450_29 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0e4ea36d8450_29, and_assoc]
example : check_0e4ea36d8450_29 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_0e4ea36d8450_29 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_0e4ea36d8450_29 "省人民政府" "报送批准" true true none = false := by decide
example : check_0e4ea36d8450_29 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_0e4ea36d8450_29 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
