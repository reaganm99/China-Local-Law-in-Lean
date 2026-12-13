import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第四十三条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_25adf47f94ad_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_25adf47f94ad_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_25adf47f94ad_43 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_25adf47f94ad_43, and_assoc]
example : check_25adf47f94ad_43 "省人民政府" "批准" true true (some true) = true := by decide
example : check_25adf47f94ad_43 "省人民政府" "批准" true true (some false) = false := by decide
example : check_25adf47f94ad_43 "省人民政府" "批准" true true none = false := by decide
example : check_25adf47f94ad_43 "另一机关" "批准" true true (some true) = false := by decide
example : check_25adf47f94ad_43 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第三条（节选）　报县（市、区）人民政府批准
报请办理环节与受文机关
-/
def check_6b19ac689f38_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县（市、区）人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_6b19ac689f38_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6b19ac689f38_3 who act same scope status = true ↔ who = "县（市、区）人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6b19ac689f38_3, and_assoc]
example : check_6b19ac689f38_3 "县（市、区）人民政府" "报送批准" true true (some true) = true := by decide
example : check_6b19ac689f38_3 "县（市、区）人民政府" "报送批准" true true (some false) = false := by decide
example : check_6b19ac689f38_3 "县（市、区）人民政府" "报送批准" true true none = false := by decide
example : check_6b19ac689f38_3 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_6b19ac689f38_3 "县（市、区）人民政府" "另一环节" true true (some true) = false := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第三十条（节选）　向省无线电管理机构申请
向特定机关报告或申请
-/
def check_64bbfdf49564_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省无线电管理机构" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_64bbfdf49564_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_64bbfdf49564_30 who act same scope status = true ↔ who = "省无线电管理机构" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_64bbfdf49564_30, and_assoc]
example : check_64bbfdf49564_30 "省无线电管理机构" "申请" true true (some true) = true := by decide
example : check_64bbfdf49564_30 "省无线电管理机构" "申请" true true (some false) = false := by decide
example : check_64bbfdf49564_30 "省无线电管理机构" "申请" true true none = false := by decide
example : check_64bbfdf49564_30 "另一机关" "申请" true true (some true) = false := by decide
example : check_64bbfdf49564_30 "省无线电管理机构" "另一环节" true true (some true) = false := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六十五条（节选）　向康复救助服务所在地县级人民政府教育行政部门申请
向特定机关报告或申请
-/
def check_bb709dcc5de3_65 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "康复救助服务所在地县级人民政府教育行政部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_bb709dcc5de3_65 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_bb709dcc5de3_65 who act same scope status = true ↔ who = "康复救助服务所在地县级人民政府教育行政部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_bb709dcc5de3_65, and_assoc]
example : check_bb709dcc5de3_65 "康复救助服务所在地县级人民政府教育行政部门" "申请" true true (some true) = true := by decide
example : check_bb709dcc5de3_65 "康复救助服务所在地县级人民政府教育行政部门" "申请" true true (some false) = false := by decide
example : check_bb709dcc5de3_65 "康复救助服务所在地县级人民政府教育行政部门" "申请" true true none = false := by decide
example : check_bb709dcc5de3_65 "另一机关" "申请" true true (some true) = false := by decide
example : check_bb709dcc5de3_65 "康复救助服务所在地县级人民政府教育行政部门" "另一环节" true true (some true) = false := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十五条（节选）　由省自然资源主管部门进行审核
明示办理机关与程序步骤
-/
def check_c01ec17fe3ce_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省自然资源主管部门" && phase == "进行审核" && sameMatter && scope && onRecord == some true
theorem rule_c01ec17fe3ce_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c01ec17fe3ce_35 who act same scope status = true ↔ who = "省自然资源主管部门" ∧ act = "进行审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c01ec17fe3ce_35, and_assoc]
example : check_c01ec17fe3ce_35 "省自然资源主管部门" "进行审核" true true (some true) = true := by decide
example : check_c01ec17fe3ce_35 "省自然资源主管部门" "进行审核" true true (some false) = false := by decide
example : check_c01ec17fe3ce_35 "省自然资源主管部门" "进行审核" true true none = false := by decide
example : check_c01ec17fe3ce_35 "另一机关" "进行审核" true true (some true) = false := by decide
example : check_c01ec17fe3ce_35 "省自然资源主管部门" "另一环节" true true (some true) = false := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第十二条（节选）　报管道所在地县级人民政府管道保护主管部门批准
报请办理环节与受文机关
-/
def check_f8adb0b432aa_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "管道所在地县级人民政府管道保护主管部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_f8adb0b432aa_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f8adb0b432aa_12 who act same scope status = true ↔ who = "管道所在地县级人民政府管道保护主管部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f8adb0b432aa_12, and_assoc]
example : check_f8adb0b432aa_12 "管道所在地县级人民政府管道保护主管部门" "报送批准" true true (some true) = true := by decide
example : check_f8adb0b432aa_12 "管道所在地县级人民政府管道保护主管部门" "报送批准" true true (some false) = false := by decide
example : check_f8adb0b432aa_12 "管道所在地县级人民政府管道保护主管部门" "报送批准" true true none = false := by decide
example : check_f8adb0b432aa_12 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_f8adb0b432aa_12 "管道所在地县级人民政府管道保护主管部门" "另一环节" true true (some true) = false := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第三十条（节选）　经管道所在地县级人民政府管道保护主管部门批准
经指定机关办理的程序前提
-/
def check_f8adb0b432aa_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "管道所在地县级人民政府管道保护主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_f8adb0b432aa_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f8adb0b432aa_30 who act same scope status = true ↔ who = "管道所在地县级人民政府管道保护主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f8adb0b432aa_30, and_assoc]
example : check_f8adb0b432aa_30 "管道所在地县级人民政府管道保护主管部门" "批准" true true (some true) = true := by decide
example : check_f8adb0b432aa_30 "管道所在地县级人民政府管道保护主管部门" "批准" true true (some false) = false := by decide
example : check_f8adb0b432aa_30 "管道所在地县级人民政府管道保护主管部门" "批准" true true none = false := by decide
example : check_f8adb0b432aa_30 "另一机关" "批准" true true (some true) = false := by decide
example : check_f8adb0b432aa_30 "管道所在地县级人民政府管道保护主管部门" "另一环节" true true (some true) = false := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第五条（节选）　由省人民政府卫生行政部门批准
明示办理机关与程序步骤
-/
def check_5dbd15b1fc65_5 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府卫生行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_5dbd15b1fc65_5 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5dbd15b1fc65_5 who act same scope status = true ↔ who = "省人民政府卫生行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5dbd15b1fc65_5, and_assoc]
example : check_5dbd15b1fc65_5 "省人民政府卫生行政部门" "批准" true true (some true) = true := by decide
example : check_5dbd15b1fc65_5 "省人民政府卫生行政部门" "批准" true true (some false) = false := by decide
example : check_5dbd15b1fc65_5 "省人民政府卫生行政部门" "批准" true true none = false := by decide
example : check_5dbd15b1fc65_5 "另一机关" "批准" true true (some true) = false := by decide
example : check_5dbd15b1fc65_5 "省人民政府卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十六条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_6858842852fa_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_6858842852fa_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6858842852fa_26 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6858842852fa_26, and_assoc]
example : check_6858842852fa_26 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_6858842852fa_26 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_6858842852fa_26 "省人民政府" "报送批准" true true none = false := by decide
example : check_6858842852fa_26 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_6858842852fa_26 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十三条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_da4d6a09815e_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_da4d6a09815e_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_da4d6a09815e_13 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_da4d6a09815e_13, and_assoc]
example : check_da4d6a09815e_13 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_da4d6a09815e_13 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_da4d6a09815e_13 "省人民政府" "报送批准" true true none = false := by decide
example : check_da4d6a09815e_13 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_da4d6a09815e_13 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
