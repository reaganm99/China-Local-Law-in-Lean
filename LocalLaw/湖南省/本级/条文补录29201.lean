import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第二十二条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_6b30b4b9e108_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_6b30b4b9e108_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6b30b4b9e108_22 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6b30b4b9e108_22, and_assoc]
example : check_6b30b4b9e108_22 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_6b30b4b9e108_22 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_6b30b4b9e108_22 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_6b30b4b9e108_22 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_6b30b4b9e108_22 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十二条（节选）　省人民代表大会会议选举
机关与会议行为对应
-/
def check_af71b7de1f3a_42 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会" && phase == "会议选举" && sameMatter && scope && onRecord == some true
theorem rule_af71b7de1f3a_42 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_af71b7de1f3a_42 who act same scope status = true ↔ who = "省人民代表大会" ∧ act = "会议选举" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_af71b7de1f3a_42, and_assoc]
example : check_af71b7de1f3a_42 "省人民代表大会" "会议选举" true true (some true) = true := by decide
example : check_af71b7de1f3a_42 "省人民代表大会" "会议选举" true true (some false) = false := by decide
example : check_af71b7de1f3a_42 "省人民代表大会" "会议选举" true true none = false := by decide
example : check_af71b7de1f3a_42 "另一机关" "会议选举" true true (some true) = false := by decide
example : check_af71b7de1f3a_42 "省人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十一条（节选）　常务委员会会议审议
机关与会议行为对应
-/
def check_fc8a9b27dd84_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_fc8a9b27dd84_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fc8a9b27dd84_21 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fc8a9b27dd84_21, and_assoc]
example : check_fc8a9b27dd84_21 "常务委员会" "会议审议" true true (some true) = true := by decide
example : check_fc8a9b27dd84_21 "常务委员会" "会议审议" true true (some false) = false := by decide
example : check_fc8a9b27dd84_21 "常务委员会" "会议审议" true true none = false := by decide
example : check_fc8a9b27dd84_21 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_fc8a9b27dd84_21 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第三十四条（节选）　由公路管理机构行使
明示办理机关与程序步骤
-/
def check_34628f8b2e6d_34 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "公路管理机构" && phase == "行使" && sameMatter && scope && onRecord == some true
theorem rule_34628f8b2e6d_34 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_34628f8b2e6d_34 who act same scope status = true ↔ who = "公路管理机构" ∧ act = "行使" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_34628f8b2e6d_34, and_assoc]
example : check_34628f8b2e6d_34 "公路管理机构" "行使" true true (some true) = true := by decide
example : check_34628f8b2e6d_34 "公路管理机构" "行使" true true (some false) = false := by decide
example : check_34628f8b2e6d_34 "公路管理机构" "行使" true true none = false := by decide
example : check_34628f8b2e6d_34 "另一机关" "行使" true true (some true) = false := by decide
example : check_34628f8b2e6d_34 "公路管理机构" "另一环节" true true (some true) = false := by decide

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第十七条（节选）　向所在地设区的市、自治州人民政府农业农村主管部门备案
向特定机关报告或申请
-/
def check_44f9854dd5e5_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地设区的市、自治州人民政府农业农村主管部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_44f9854dd5e5_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_44f9854dd5e5_17 who act same scope status = true ↔ who = "所在地设区的市、自治州人民政府农业农村主管部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_44f9854dd5e5_17, and_assoc]
example : check_44f9854dd5e5_17 "所在地设区的市、自治州人民政府农业农村主管部门" "备案" true true (some true) = true := by decide
example : check_44f9854dd5e5_17 "所在地设区的市、自治州人民政府农业农村主管部门" "备案" true true (some false) = false := by decide
example : check_44f9854dd5e5_17 "所在地设区的市、自治州人民政府农业农村主管部门" "备案" true true none = false := by decide
example : check_44f9854dd5e5_17 "另一机关" "备案" true true (some true) = false := by decide
example : check_44f9854dd5e5_17 "所在地设区的市、自治州人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第二十七条（节选）　县级以上人民政府设立
机关与会议行为对应
-/
def check_d836c11ece02_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_d836c11ece02_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d836c11ece02_27 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d836c11ece02_27, and_assoc]
example : check_d836c11ece02_27 "县级以上人民政府" "设立" true true (some true) = true := by decide
example : check_d836c11ece02_27 "县级以上人民政府" "设立" true true (some false) = false := by decide
example : check_d836c11ece02_27 "县级以上人民政府" "设立" true true none = false := by decide
example : check_d836c11ece02_27 "另一机关" "设立" true true (some true) = false := by decide
example : check_d836c11ece02_27 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖南省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f9ae26114
原文节选
第十七条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_796b1feae33f_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_796b1feae33f_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_796b1feae33f_17 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_796b1feae33f_17, and_assoc]
example : check_796b1feae33f_17 "省人民政府" "批准" true true (some true) = true := by decide
example : check_796b1feae33f_17 "省人民政府" "批准" true true (some false) = false := by decide
example : check_796b1feae33f_17 "省人民政府" "批准" true true none = false := by decide
example : check_796b1feae33f_17 "另一机关" "批准" true true (some true) = false := by decide
example : check_796b1feae33f_17 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十一条（节选）　向所在地县级人民政府科学技术主管部门报告
向特定机关报告或申请
-/
def check_6541e4dba106_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府科学技术主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_6541e4dba106_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6541e4dba106_11 who act same scope status = true ↔ who = "所在地县级人民政府科学技术主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6541e4dba106_11, and_assoc]
example : check_6541e4dba106_11 "所在地县级人民政府科学技术主管部门" "报告" true true (some true) = true := by decide
example : check_6541e4dba106_11 "所在地县级人民政府科学技术主管部门" "报告" true true (some false) = false := by decide
example : check_6541e4dba106_11 "所在地县级人民政府科学技术主管部门" "报告" true true none = false := by decide
example : check_6541e4dba106_11 "另一机关" "报告" true true (some true) = false := by decide
example : check_6541e4dba106_11 "所在地县级人民政府科学技术主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916d5d175e3e2b
原文节选
第十三条（节选）　向所在地县级人民政府农业农村主管部门和科学技术主管部门报告
向特定机关报告或申请
-/
def check_6541e4dba106_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府农业农村主管部门和科学技术主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_6541e4dba106_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6541e4dba106_13 who act same scope status = true ↔ who = "所在地县级人民政府农业农村主管部门和科学技术主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6541e4dba106_13, and_assoc]
example : check_6541e4dba106_13 "所在地县级人民政府农业农村主管部门和科学技术主管部门" "报告" true true (some true) = true := by decide
example : check_6541e4dba106_13 "所在地县级人民政府农业农村主管部门和科学技术主管部门" "报告" true true (some false) = false := by decide
example : check_6541e4dba106_13 "所在地县级人民政府农业农村主管部门和科学技术主管部门" "报告" true true none = false := by decide
example : check_6541e4dba106_13 "另一机关" "报告" true true (some true) = false := by decide
example : check_6541e4dba106_13 "所在地县级人民政府农业农村主管部门和科学技术主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第二十九条（节选）　向有关主管部门提出
向特定机关报告或申请
-/
def check_eea4adf1c38c_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_eea4adf1c38c_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_eea4adf1c38c_29 who act same scope status = true ↔ who = "有关主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_eea4adf1c38c_29, and_assoc]
example : check_eea4adf1c38c_29 "有关主管部门" "提出" true true (some true) = true := by decide
example : check_eea4adf1c38c_29 "有关主管部门" "提出" true true (some false) = false := by decide
example : check_eea4adf1c38c_29 "有关主管部门" "提出" true true none = false := by decide
example : check_eea4adf1c38c_29 "另一机关" "提出" true true (some true) = false := by decide
example : check_eea4adf1c38c_29 "有关主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十一条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_62f449e0197c_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_62f449e0197c_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_62f449e0197c_11 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_62f449e0197c_11, and_assoc]
example : check_62f449e0197c_11 "省人民政府" "批准" true true (some true) = true := by decide
example : check_62f449e0197c_11 "省人民政府" "批准" true true (some false) = false := by decide
example : check_62f449e0197c_11 "省人民政府" "批准" true true none = false := by decide
example : check_62f449e0197c_11 "另一机关" "批准" true true (some true) = false := by decide
example : check_62f449e0197c_11 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第十四条（节选）　报省人民政府农业农村主管部门同意
报请办理环节与受文机关
-/
def check_3b05063f65c1_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府农业农村主管部门" && phase == "报送同意" && sameMatter && scope && onRecord == some true
theorem rule_3b05063f65c1_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3b05063f65c1_14 who act same scope status = true ↔ who = "省人民政府农业农村主管部门" ∧ act = "报送同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3b05063f65c1_14, and_assoc]
example : check_3b05063f65c1_14 "省人民政府农业农村主管部门" "报送同意" true true (some true) = true := by decide
example : check_3b05063f65c1_14 "省人民政府农业农村主管部门" "报送同意" true true (some false) = false := by decide
example : check_3b05063f65c1_14 "省人民政府农业农村主管部门" "报送同意" true true none = false := by decide
example : check_3b05063f65c1_14 "另一机关" "报送同意" true true (some true) = false := by decide
example : check_3b05063f65c1_14 "省人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第十一条（节选）　经区人民政府同意
经指定机关办理的程序前提
-/
def check_74947b0dd3d5_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "区人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_74947b0dd3d5_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_74947b0dd3d5_11 who act same scope status = true ↔ who = "区人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_74947b0dd3d5_11, and_assoc]
example : check_74947b0dd3d5_11 "区人民政府" "同意" true true (some true) = true := by decide
example : check_74947b0dd3d5_11 "区人民政府" "同意" true true (some false) = false := by decide
example : check_74947b0dd3d5_11 "区人民政府" "同意" true true none = false := by decide
example : check_74947b0dd3d5_11 "另一机关" "同意" true true (some true) = false := by decide
example : check_74947b0dd3d5_11 "区人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第十八条（节选）　向所在地设区的市、自治州人民政府生态环境主管部门报告
向特定机关报告或申请
-/
def check_42e9a6b7bb1e_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地设区的市、自治州人民政府生态环境主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_42e9a6b7bb1e_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_42e9a6b7bb1e_18 who act same scope status = true ↔ who = "所在地设区的市、自治州人民政府生态环境主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_42e9a6b7bb1e_18, and_assoc]
example : check_42e9a6b7bb1e_18 "所在地设区的市、自治州人民政府生态环境主管部门" "报告" true true (some true) = true := by decide
example : check_42e9a6b7bb1e_18 "所在地设区的市、自治州人民政府生态环境主管部门" "报告" true true (some false) = false := by decide
example : check_42e9a6b7bb1e_18 "所在地设区的市、自治州人民政府生态环境主管部门" "报告" true true none = false := by decide
example : check_42e9a6b7bb1e_18 "另一机关" "报告" true true (some true) = false := by decide
example : check_42e9a6b7bb1e_18 "所在地设区的市、自治州人民政府生态环境主管部门" "另一环节" true true (some true) = false := by decide

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第三十二条（节选）　县级以上人民代表大会常务委员会听取和审议
机关与会议行为对应
-/
def check_6201debd981a_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民代表大会常务委员会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_6201debd981a_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6201debd981a_32 who act same scope status = true ↔ who = "县级以上人民代表大会常务委员会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6201debd981a_32, and_assoc]
example : check_6201debd981a_32 "县级以上人民代表大会常务委员会" "听取和审议" true true (some true) = true := by decide
example : check_6201debd981a_32 "县级以上人民代表大会常务委员会" "听取和审议" true true (some false) = false := by decide
example : check_6201debd981a_32 "县级以上人民代表大会常务委员会" "听取和审议" true true none = false := by decide
example : check_6201debd981a_32 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_6201debd981a_32 "县级以上人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十二条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_e14b7212c4f1_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_e14b7212c4f1_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e14b7212c4f1_12 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e14b7212c4f1_12, and_assoc]
example : check_e14b7212c4f1_12 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_e14b7212c4f1_12 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_e14b7212c4f1_12 "省人民政府" "报送批准" true true none = false := by decide
example : check_e14b7212c4f1_12 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_e14b7212c4f1_12 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《湖南省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84ec580e309c
原文节选
第十条（节选）　向省气象主管机构提出申请
向特定机关报告或申请
-/
def check_b42ffe59787e_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省气象主管机构" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_b42ffe59787e_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b42ffe59787e_10 who act same scope status = true ↔ who = "省气象主管机构" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b42ffe59787e_10, and_assoc]
example : check_b42ffe59787e_10 "省气象主管机构" "提出申请" true true (some true) = true := by decide
example : check_b42ffe59787e_10 "省气象主管机构" "提出申请" true true (some false) = false := by decide
example : check_b42ffe59787e_10 "省气象主管机构" "提出申请" true true none = false := by decide
example : check_b42ffe59787e_10 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_b42ffe59787e_10 "省气象主管机构" "另一环节" true true (some true) = false := by decide

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第二十五条（节选）　经风景名胜区管理机构审核
经指定机关办理的程序前提
-/
def check_5c502569772d_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "风景名胜区管理机构" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_5c502569772d_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5c502569772d_25 who act same scope status = true ↔ who = "风景名胜区管理机构" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5c502569772d_25, and_assoc]
example : check_5c502569772d_25 "风景名胜区管理机构" "审核" true true (some true) = true := by decide
example : check_5c502569772d_25 "风景名胜区管理机构" "审核" true true (some false) = false := by decide
example : check_5c502569772d_25 "风景名胜区管理机构" "审核" true true none = false := by decide
example : check_5c502569772d_25 "另一机关" "审核" true true (some true) = false := by decide
example : check_5c502569772d_25 "风景名胜区管理机构" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
