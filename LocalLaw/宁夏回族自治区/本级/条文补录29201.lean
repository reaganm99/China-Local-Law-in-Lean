import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第二十一条（节选）　由常务委员会任命
明示办理机关与程序步骤
-/
def check_68a99bfa92ab_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "任命" && sameMatter && scope && onRecord == some true
theorem rule_68a99bfa92ab_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_68a99bfa92ab_21 who act same scope status = true ↔ who = "常务委员会" ∧ act = "任命" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_68a99bfa92ab_21, and_assoc]
example : check_68a99bfa92ab_21 "常务委员会" "任命" true true (some true) = true := by decide
example : check_68a99bfa92ab_21 "常务委员会" "任命" true true (some false) = false := by decide
example : check_68a99bfa92ab_21 "常务委员会" "任命" true true none = false := by decide
example : check_68a99bfa92ab_21 "另一机关" "任命" true true (some true) = false := by decide
example : check_68a99bfa92ab_21 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十九条（节选）　向自治区人民代表大会常务委员会提出
向特定机关报告或申请
-/
def check_86c365e18969_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_86c365e18969_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_86c365e18969_29 who act same scope status = true ↔ who = "自治区人民代表大会常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_86c365e18969_29, and_assoc]
example : check_86c365e18969_29 "自治区人民代表大会常务委员会" "提出" true true (some true) = true := by decide
example : check_86c365e18969_29 "自治区人民代表大会常务委员会" "提出" true true (some false) = false := by decide
example : check_86c365e18969_29 "自治区人民代表大会常务委员会" "提出" true true none = false := by decide
example : check_86c365e18969_29 "另一机关" "提出" true true (some true) = false := by decide
example : check_86c365e18969_29 "自治区人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第八条（节选）　报自治区人民政府批准
报请办理环节与受文机关
-/
def check_d35b3c504bec_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_d35b3c504bec_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d35b3c504bec_8 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d35b3c504bec_8, and_assoc]
example : check_d35b3c504bec_8 "自治区人民政府" "报送批准" true true (some true) = true := by decide
example : check_d35b3c504bec_8 "自治区人民政府" "报送批准" true true (some false) = false := by decide
example : check_d35b3c504bec_8 "自治区人民政府" "报送批准" true true none = false := by decide
example : check_d35b3c504bec_8 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_d35b3c504bec_8 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第八条（节选）　由自治区人民政府农业农村主管部门提出
明示办理机关与程序步骤
-/
def check_4a2c796ccf81_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府农业农村主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_4a2c796ccf81_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4a2c796ccf81_8 who act same scope status = true ↔ who = "自治区人民政府农业农村主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_4a2c796ccf81_8, and_assoc]
example : check_4a2c796ccf81_8 "自治区人民政府农业农村主管部门" "提出" true true (some true) = true := by decide
example : check_4a2c796ccf81_8 "自治区人民政府农业农村主管部门" "提出" true true (some false) = false := by decide
example : check_4a2c796ccf81_8 "自治区人民政府农业农村主管部门" "提出" true true none = false := by decide
example : check_4a2c796ccf81_8 "另一机关" "提出" true true (some true) = false := by decide
example : check_4a2c796ccf81_8 "自治区人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第二十五条（节选）　经自治区人民政府批准
经指定机关办理的程序前提
-/
def check_4a2c796ccf81_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_4a2c796ccf81_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4a2c796ccf81_25 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_4a2c796ccf81_25, and_assoc]
example : check_4a2c796ccf81_25 "自治区人民政府" "批准" true true (some true) = true := by decide
example : check_4a2c796ccf81_25 "自治区人民政府" "批准" true true (some false) = false := by decide
example : check_4a2c796ccf81_25 "自治区人民政府" "批准" true true none = false := by decide
example : check_4a2c796ccf81_25 "另一机关" "批准" true true (some true) = false := by decide
example : check_4a2c796ccf81_25 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第五十二条（节选）　向有关主管部门报告
向特定机关报告或申请
-/
def check_cb084507879e_52 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_cb084507879e_52 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_cb084507879e_52 who act same scope status = true ↔ who = "有关主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_cb084507879e_52, and_assoc]
example : check_cb084507879e_52 "有关主管部门" "报告" true true (some true) = true := by decide
example : check_cb084507879e_52 "有关主管部门" "报告" true true (some false) = false := by decide
example : check_cb084507879e_52 "有关主管部门" "报告" true true none = false := by decide
example : check_cb084507879e_52 "另一机关" "报告" true true (some true) = false := by decide
example : check_cb084507879e_52 "有关主管部门" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十三条（节选）　向所在地县级人民政府市场监督管理部门提出申请
向特定机关报告或申请
-/
def check_acb9fa39af93_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府市场监督管理部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_acb9fa39af93_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_acb9fa39af93_43 who act same scope status = true ↔ who = "所在地县级人民政府市场监督管理部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_acb9fa39af93_43, and_assoc]
example : check_acb9fa39af93_43 "所在地县级人民政府市场监督管理部门" "提出申请" true true (some true) = true := by decide
example : check_acb9fa39af93_43 "所在地县级人民政府市场监督管理部门" "提出申请" true true (some false) = false := by decide
example : check_acb9fa39af93_43 "所在地县级人民政府市场监督管理部门" "提出申请" true true none = false := by decide
example : check_acb9fa39af93_43 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_acb9fa39af93_43 "所在地县级人民政府市场监督管理部门" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第二十七条（节选）　向所在地卫生健康主管部门报告
向特定机关报告或申请
-/
def check_ab2880f1a728_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地卫生健康主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_ab2880f1a728_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ab2880f1a728_27 who act same scope status = true ↔ who = "所在地卫生健康主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ab2880f1a728_27, and_assoc]
example : check_ab2880f1a728_27 "所在地卫生健康主管部门" "报告" true true (some true) = true := by decide
example : check_ab2880f1a728_27 "所在地卫生健康主管部门" "报告" true true (some false) = false := by decide
example : check_ab2880f1a728_27 "所在地卫生健康主管部门" "报告" true true none = false := by decide
example : check_ab2880f1a728_27 "另一机关" "报告" true true (some true) = false := by decide
example : check_ab2880f1a728_27 "所在地卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第十七条（节选）　报自治区人民政府卫生行政主管部门备案
报请办理环节与受文机关
-/
def check_e7c441122edf_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府卫生行政主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_e7c441122edf_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e7c441122edf_17 who act same scope status = true ↔ who = "自治区人民政府卫生行政主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e7c441122edf_17, and_assoc]
example : check_e7c441122edf_17 "自治区人民政府卫生行政主管部门" "报送备案" true true (some true) = true := by decide
example : check_e7c441122edf_17 "自治区人民政府卫生行政主管部门" "报送备案" true true (some false) = false := by decide
example : check_e7c441122edf_17 "自治区人民政府卫生行政主管部门" "报送备案" true true none = false := by decide
example : check_e7c441122edf_17 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_e7c441122edf_17 "自治区人民政府卫生行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十四条（节选）　向本级人民政府报告
向特定机关报告或申请
-/
def check_e7c441122edf_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_e7c441122edf_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e7c441122edf_24 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e7c441122edf_24, and_assoc]
example : check_e7c441122edf_24 "本级人民政府" "报告" true true (some true) = true := by decide
example : check_e7c441122edf_24 "本级人民政府" "报告" true true (some false) = false := by decide
example : check_e7c441122edf_24 "本级人民政府" "报告" true true none = false := by decide
example : check_e7c441122edf_24 "另一机关" "报告" true true (some true) = false := by decide
example : check_e7c441122edf_24 "本级人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
