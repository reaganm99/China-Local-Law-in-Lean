import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二十条（节选）　专门委员会提出
机关与会议行为对应
-/
def check_5030e1fb82bc_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "专门委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_5030e1fb82bc_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5030e1fb82bc_20 who act same scope status = true ↔ who = "专门委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5030e1fb82bc_20, and_assoc]
example : check_5030e1fb82bc_20 "专门委员会" "提出" true true (some true) = true := by decide
example : check_5030e1fb82bc_20 "专门委员会" "提出" true true (some false) = false := by decide
example : check_5030e1fb82bc_20 "专门委员会" "提出" true true none = false := by decide
example : check_5030e1fb82bc_20 "另一机关" "提出" true true (some true) = false := by decide
example : check_5030e1fb82bc_20 "专门委员会" "另一环节" true true (some true) = false := by decide

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十九条（节选）　提请省人大常委会会议审议
提请议决的对象和环节
-/
def check_eeb93629a5ec_39 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人大常委会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_eeb93629a5ec_39 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_eeb93629a5ec_39 who act same scope status = true ↔ who = "省人大常委会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_eeb93629a5ec_39, and_assoc]
example : check_eeb93629a5ec_39 "省人大常委会" "提请会议审议" true true (some true) = true := by decide
example : check_eeb93629a5ec_39 "省人大常委会" "提请会议审议" true true (some false) = false := by decide
example : check_eeb93629a5ec_39 "省人大常委会" "提请会议审议" true true none = false := by decide
example : check_eeb93629a5ec_39 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_eeb93629a5ec_39 "省人大常委会" "另一环节" true true (some true) = false := by decide

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十七条（节选）　由县级以上人民政府设立
明示办理机关与程序步骤
-/
def check_42ea0b1b1720_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_42ea0b1b1720_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_42ea0b1b1720_27 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_42ea0b1b1720_27, and_assoc]
example : check_42ea0b1b1720_27 "县级以上人民政府" "设立" true true (some true) = true := by decide
example : check_42ea0b1b1720_27 "县级以上人民政府" "设立" true true (some false) = false := by decide
example : check_42ea0b1b1720_27 "县级以上人民政府" "设立" true true none = false := by decide
example : check_42ea0b1b1720_27 "另一机关" "设立" true true (some true) = false := by decide
example : check_42ea0b1b1720_27 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十七条（节选）　报请同级人民政府决定
报请议决环节与受文机关
-/
def check_7cfaf9c5b680_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "同级人民政府" && phase == "报请决定" && sameMatter && scope && onRecord == some true
theorem rule_7cfaf9c5b680_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7cfaf9c5b680_17 who act same scope status = true ↔ who = "同级人民政府" ∧ act = "报请决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7cfaf9c5b680_17, and_assoc]
example : check_7cfaf9c5b680_17 "同级人民政府" "报请决定" true true (some true) = true := by decide
example : check_7cfaf9c5b680_17 "同级人民政府" "报请决定" true true (some false) = false := by decide
example : check_7cfaf9c5b680_17 "同级人民政府" "报请决定" true true none = false := by decide
example : check_7cfaf9c5b680_17 "另一机关" "报请决定" true true (some true) = false := by decide
example : check_7cfaf9c5b680_17 "同级人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第二十二条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_7cfaf9c5b680_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_7cfaf9c5b680_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7cfaf9c5b680_22 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7cfaf9c5b680_22, and_assoc]
example : check_7cfaf9c5b680_22 "省人民政府" "批准" true true (some true) = true := by decide
example : check_7cfaf9c5b680_22 "省人民政府" "批准" true true (some false) = false := by decide
example : check_7cfaf9c5b680_22 "省人民政府" "批准" true true none = false := by decide
example : check_7cfaf9c5b680_22 "另一机关" "批准" true true (some true) = false := by decide
example : check_7cfaf9c5b680_22 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第八条（节选）　经审批机关批准
经指定机关办理的程序前提
-/
def check_2ff30bc3e53e_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "审批机关" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_2ff30bc3e53e_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2ff30bc3e53e_8 who act same scope status = true ↔ who = "审批机关" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2ff30bc3e53e_8, and_assoc]
example : check_2ff30bc3e53e_8 "审批机关" "批准" true true (some true) = true := by decide
example : check_2ff30bc3e53e_8 "审批机关" "批准" true true (some false) = false := by decide
example : check_2ff30bc3e53e_8 "审批机关" "批准" true true none = false := by decide
example : check_2ff30bc3e53e_8 "另一机关" "批准" true true (some true) = false := by decide
example : check_2ff30bc3e53e_8 "审批机关" "另一环节" true true (some true) = false := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第二十三条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_58f859f8a158_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_58f859f8a158_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_58f859f8a158_23 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_58f859f8a158_23, and_assoc]
example : check_58f859f8a158_23 "省人民政府" "批准" true true (some true) = true := by decide
example : check_58f859f8a158_23 "省人民政府" "批准" true true (some false) = false := by decide
example : check_58f859f8a158_23 "省人民政府" "批准" true true none = false := by decide
example : check_58f859f8a158_23 "另一机关" "批准" true true (some true) = false := by decide
example : check_58f859f8a158_23 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十五条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_56719b7be624_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_56719b7be624_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_56719b7be624_15 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_56719b7be624_15, and_assoc]
example : check_56719b7be624_15 "省人民政府" "批准" true true (some true) = true := by decide
example : check_56719b7be624_15 "省人民政府" "批准" true true (some false) = false := by decide
example : check_56719b7be624_15 "省人民政府" "批准" true true none = false := by decide
example : check_56719b7be624_15 "另一机关" "批准" true true (some true) = false := by decide
example : check_56719b7be624_15 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十四条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_1dfc8830a085_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1dfc8830a085_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1dfc8830a085_14 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1dfc8830a085_14, and_assoc]
example : check_1dfc8830a085_14 "省人民政府" "批准" true true (some true) = true := by decide
example : check_1dfc8830a085_14 "省人民政府" "批准" true true (some false) = false := by decide
example : check_1dfc8830a085_14 "省人民政府" "批准" true true none = false := by decide
example : check_1dfc8830a085_14 "另一机关" "批准" true true (some true) = false := by decide
example : check_1dfc8830a085_14 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十四条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_64bafba1d763_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_64bafba1d763_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_64bafba1d763_24 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_64bafba1d763_24, and_assoc]
example : check_64bafba1d763_24 "省人民政府" "批准" true true (some true) = true := by decide
example : check_64bafba1d763_24 "省人民政府" "批准" true true (some false) = false := by decide
example : check_64bafba1d763_24 "省人民政府" "批准" true true none = false := by decide
example : check_64bafba1d763_24 "另一机关" "批准" true true (some true) = false := by decide
example : check_64bafba1d763_24 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第十五条（节选）　报国务院农业农村主管部门备案
报请办理环节与受文机关
-/
def check_f4d2cdaac189_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院农业农村主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_f4d2cdaac189_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f4d2cdaac189_15 who act same scope status = true ↔ who = "国务院农业农村主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f4d2cdaac189_15, and_assoc]
example : check_f4d2cdaac189_15 "国务院农业农村主管部门" "报送备案" true true (some true) = true := by decide
example : check_f4d2cdaac189_15 "国务院农业农村主管部门" "报送备案" true true (some false) = false := by decide
example : check_f4d2cdaac189_15 "国务院农业农村主管部门" "报送备案" true true none = false := by decide
example : check_f4d2cdaac189_15 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_f4d2cdaac189_15 "国务院农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第十九条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_cfdbd5f9f651_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_cfdbd5f9f651_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_cfdbd5f9f651_19 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_cfdbd5f9f651_19, and_assoc]
example : check_cfdbd5f9f651_19 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_cfdbd5f9f651_19 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_cfdbd5f9f651_19 "省人民政府" "报送批准" true true none = false := by decide
example : check_cfdbd5f9f651_19 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_cfdbd5f9f651_19 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第十七条（节选）　经同级人民政府同意
经指定机关办理的程序前提
-/
def check_4e4c26197269_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "同级人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_4e4c26197269_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4e4c26197269_17 who act same scope status = true ↔ who = "同级人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_4e4c26197269_17, and_assoc]
example : check_4e4c26197269_17 "同级人民政府" "同意" true true (some true) = true := by decide
example : check_4e4c26197269_17 "同级人民政府" "同意" true true (some false) = false := by decide
example : check_4e4c26197269_17 "同级人民政府" "同意" true true none = false := by decide
example : check_4e4c26197269_17 "另一机关" "同意" true true (some true) = false := by decide
example : check_4e4c26197269_17 "同级人民政府" "另一环节" true true (some true) = false := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十一条（节选）　向当地计量行政主管部门申请
向特定机关报告或申请
-/
def check_12406aee531a_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地计量行政主管部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_12406aee531a_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_12406aee531a_21 who act same scope status = true ↔ who = "当地计量行政主管部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_12406aee531a_21, and_assoc]
example : check_12406aee531a_21 "当地计量行政主管部门" "申请" true true (some true) = true := by decide
example : check_12406aee531a_21 "当地计量行政主管部门" "申请" true true (some false) = false := by decide
example : check_12406aee531a_21 "当地计量行政主管部门" "申请" true true none = false := by decide
example : check_12406aee531a_21 "另一机关" "申请" true true (some true) = false := by decide
example : check_12406aee531a_21 "当地计量行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
