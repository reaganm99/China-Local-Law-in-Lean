import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十九条（节选）　向自治区人大常委会会议报告
向特定机关报告或申请
-/
def check_845ea936d5af_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人大常委会" && phase == "会议报告" && sameMatter && scope && onRecord == some true
theorem rule_845ea936d5af_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_845ea936d5af_19 who act same scope status = true ↔ who = "自治区人大常委会" ∧ act = "会议报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_845ea936d5af_19, and_assoc]
example : check_845ea936d5af_19 "自治区人大常委会" "会议报告" true true (some true) = true := by decide
example : check_845ea936d5af_19 "自治区人大常委会" "会议报告" true true (some false) = false := by decide
example : check_845ea936d5af_19 "自治区人大常委会" "会议报告" true true none = false := by decide
example : check_845ea936d5af_19 "另一机关" "会议报告" true true (some true) = false := by decide
example : check_845ea936d5af_19 "自治区人大常委会" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第四条（节选）　经自治区人民代表大会常务委员会主任会议通过
经指定机关办理的程序前提
-/
def check_f30a440b444a_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会常务委员会主任会议" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_f30a440b444a_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f30a440b444a_4 who act same scope status = true ↔ who = "自治区人民代表大会常务委员会主任会议" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f30a440b444a_4, and_assoc]
example : check_f30a440b444a_4 "自治区人民代表大会常务委员会主任会议" "通过" true true (some true) = true := by decide
example : check_f30a440b444a_4 "自治区人民代表大会常务委员会主任会议" "通过" true true (some false) = false := by decide
example : check_f30a440b444a_4 "自治区人民代表大会常务委员会主任会议" "通过" true true none = false := by decide
example : check_f30a440b444a_4 "另一机关" "通过" true true (some true) = false := by decide
example : check_f30a440b444a_4 "自治区人民代表大会常务委员会主任会议" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第二条（节选）　由自治区人民代表大会常务委员会讨论
明示办理机关与程序步骤
-/
def check_b64dcdc4c1c4_2 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会常务委员会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_b64dcdc4c1c4_2 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b64dcdc4c1c4_2 who act same scope status = true ↔ who = "自治区人民代表大会常务委员会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b64dcdc4c1c4_2, and_assoc]
example : check_b64dcdc4c1c4_2 "自治区人民代表大会常务委员会" "讨论" true true (some true) = true := by decide
example : check_b64dcdc4c1c4_2 "自治区人民代表大会常务委员会" "讨论" true true (some false) = false := by decide
example : check_b64dcdc4c1c4_2 "自治区人民代表大会常务委员会" "讨论" true true none = false := by decide
example : check_b64dcdc4c1c4_2 "另一机关" "讨论" true true (some true) = false := by decide
example : check_b64dcdc4c1c4_2 "自治区人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第十六条（节选）　向所在地县级人民政府司法行政部门备案
向特定机关报告或申请
-/
def check_396b79cd5006_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府司法行政部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_396b79cd5006_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_396b79cd5006_16 who act same scope status = true ↔ who = "所在地县级人民政府司法行政部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_396b79cd5006_16, and_assoc]
example : check_396b79cd5006_16 "所在地县级人民政府司法行政部门" "备案" true true (some true) = true := by decide
example : check_396b79cd5006_16 "所在地县级人民政府司法行政部门" "备案" true true (some false) = false := by decide
example : check_396b79cd5006_16 "所在地县级人民政府司法行政部门" "备案" true true none = false := by decide
example : check_396b79cd5006_16 "另一机关" "备案" true true (some true) = false := by decide
example : check_396b79cd5006_16 "所在地县级人民政府司法行政部门" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第十二条（节选）　县级以上人民政府建立
机关与会议行为对应
-/
def check_9996afb87eda_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "建立" && sameMatter && scope && onRecord == some true
theorem rule_9996afb87eda_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_9996afb87eda_12 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_9996afb87eda_12, and_assoc]
example : check_9996afb87eda_12 "县级以上人民政府" "建立" true true (some true) = true := by decide
example : check_9996afb87eda_12 "县级以上人民政府" "建立" true true (some false) = false := by decide
example : check_9996afb87eda_12 "县级以上人民政府" "建立" true true none = false := by decide
example : check_9996afb87eda_12 "另一机关" "建立" true true (some true) = false := by decide
example : check_9996afb87eda_12 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第二十五条（节选）　人大常委会每年审查
机关与会议行为对应
-/
def check_f88e84215aea_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人大常委会" && phase == "每年审查" && sameMatter && scope && onRecord == some true
theorem rule_f88e84215aea_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f88e84215aea_25 who act same scope status = true ↔ who = "人大常委会" ∧ act = "每年审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f88e84215aea_25, and_assoc]
example : check_f88e84215aea_25 "人大常委会" "每年审查" true true (some true) = true := by decide
example : check_f88e84215aea_25 "人大常委会" "每年审查" true true (some false) = false := by decide
example : check_f88e84215aea_25 "人大常委会" "每年审查" true true none = false := by decide
example : check_f88e84215aea_25 "另一机关" "每年审查" true true (some true) = false := by decide
example : check_f88e84215aea_25 "人大常委会" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十一条（节选）　向自治区人民政府农业农村主管部门提出申请
向特定机关报告或申请
-/
def check_ba9b2324490a_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府农业农村主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_ba9b2324490a_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ba9b2324490a_11 who act same scope status = true ↔ who = "自治区人民政府农业农村主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ba9b2324490a_11, and_assoc]
example : check_ba9b2324490a_11 "自治区人民政府农业农村主管部门" "提出申请" true true (some true) = true := by decide
example : check_ba9b2324490a_11 "自治区人民政府农业农村主管部门" "提出申请" true true (some false) = false := by decide
example : check_ba9b2324490a_11 "自治区人民政府农业农村主管部门" "提出申请" true true none = false := by decide
example : check_ba9b2324490a_11 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_ba9b2324490a_11 "自治区人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十五条（节选）　向有关主管部门报告
向特定机关报告或申请
-/
def check_40f5add89353_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_40f5add89353_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_40f5add89353_15 who act same scope status = true ↔ who = "有关主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_40f5add89353_15, and_assoc]
example : check_40f5add89353_15 "有关主管部门" "报告" true true (some true) = true := by decide
example : check_40f5add89353_15 "有关主管部门" "报告" true true (some false) = false := by decide
example : check_40f5add89353_15 "有关主管部门" "报告" true true none = false := by decide
example : check_40f5add89353_15 "另一机关" "报告" true true (some true) = false := by decide
example : check_40f5add89353_15 "有关主管部门" "另一环节" true true (some true) = false := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十五条（节选）　经自治区邮政管理机构认可和交通运输管理机构批准
经指定机关办理的程序前提
-/
def check_0d2d1d5d9e34_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区邮政管理机构认可和交通运输管理机构" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_0d2d1d5d9e34_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d1d5d9e34_35 who act same scope status = true ↔ who = "自治区邮政管理机构认可和交通运输管理机构" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d1d5d9e34_35, and_assoc]
example : check_0d2d1d5d9e34_35 "自治区邮政管理机构认可和交通运输管理机构" "批准" true true (some true) = true := by decide
example : check_0d2d1d5d9e34_35 "自治区邮政管理机构认可和交通运输管理机构" "批准" true true (some false) = false := by decide
example : check_0d2d1d5d9e34_35 "自治区邮政管理机构认可和交通运输管理机构" "批准" true true none = false := by decide
example : check_0d2d1d5d9e34_35 "另一机关" "批准" true true (some true) = false := by decide
example : check_0d2d1d5d9e34_35 "自治区邮政管理机构认可和交通运输管理机构" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
