import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十八条（节选）　向本级人民代表大会报告
向特定机关报告或申请
-/
def check_b2708d2804de_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民代表大会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_b2708d2804de_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b2708d2804de_28 who act same scope status = true ↔ who = "本级人民代表大会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b2708d2804de_28, and_assoc]
example : check_b2708d2804de_28 "本级人民代表大会" "报告" true true (some true) = true := by decide
example : check_b2708d2804de_28 "本级人民代表大会" "报告" true true (some false) = false := by decide
example : check_b2708d2804de_28 "本级人民代表大会" "报告" true true none = false := by decide
example : check_b2708d2804de_28 "另一机关" "报告" true true (some true) = false := by decide
example : check_b2708d2804de_28 "本级人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二条（节选）　向省人民代表大会常务委员会提出
向特定机关报告或申请
-/
def check_dc69ed600c13_2 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_dc69ed600c13_2 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_dc69ed600c13_2 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_dc69ed600c13_2, and_assoc]
example : check_dc69ed600c13_2 "省人民代表大会常务委员会" "提出" true true (some true) = true := by decide
example : check_dc69ed600c13_2 "省人民代表大会常务委员会" "提出" true true (some false) = false := by decide
example : check_dc69ed600c13_2 "省人民代表大会常务委员会" "提出" true true none = false := by decide
example : check_dc69ed600c13_2 "另一机关" "提出" true true (some true) = false := by decide
example : check_dc69ed600c13_2 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第三条（节选）　向省人民代表大会及其常务委员会提出
向特定机关报告或申请
-/
def check_dc69ed600c13_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会及其常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_dc69ed600c13_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_dc69ed600c13_3 who act same scope status = true ↔ who = "省人民代表大会及其常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_dc69ed600c13_3, and_assoc]
example : check_dc69ed600c13_3 "省人民代表大会及其常务委员会" "提出" true true (some true) = true := by decide
example : check_dc69ed600c13_3 "省人民代表大会及其常务委员会" "提出" true true (some false) = false := by decide
example : check_dc69ed600c13_3 "省人民代表大会及其常务委员会" "提出" true true none = false := by decide
example : check_dc69ed600c13_3 "另一机关" "提出" true true (some true) = false := by decide
example : check_dc69ed600c13_3 "省人民代表大会及其常务委员会" "另一环节" true true (some true) = false := by decide

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二十三条（节选）　报国务院农业农村主管部门备案
报请办理环节与受文机关
-/
def check_712c51b3bf79_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院农业农村主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_712c51b3bf79_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_712c51b3bf79_23 who act same scope status = true ↔ who = "国务院农业农村主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_712c51b3bf79_23, and_assoc]
example : check_712c51b3bf79_23 "国务院农业农村主管部门" "报送备案" true true (some true) = true := by decide
example : check_712c51b3bf79_23 "国务院农业农村主管部门" "报送备案" true true (some false) = false := by decide
example : check_712c51b3bf79_23 "国务院农业农村主管部门" "报送备案" true true none = false := by decide
example : check_712c51b3bf79_23 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_712c51b3bf79_23 "国务院农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第四十五条（节选）　常务委员会审议
机关与会议行为对应
-/
def check_b6c8d2f959a6_45 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "审议" && sameMatter && scope && onRecord == some true
theorem rule_b6c8d2f959a6_45 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b6c8d2f959a6_45 who act same scope status = true ↔ who = "常务委员会" ∧ act = "审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b6c8d2f959a6_45, and_assoc]
example : check_b6c8d2f959a6_45 "常务委员会" "审议" true true (some true) = true := by decide
example : check_b6c8d2f959a6_45 "常务委员会" "审议" true true (some false) = false := by decide
example : check_b6c8d2f959a6_45 "常务委员会" "审议" true true none = false := by decide
example : check_b6c8d2f959a6_45 "另一机关" "审议" true true (some true) = false := by decide
example : check_b6c8d2f959a6_45 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第六条（节选）　由当地政府卫生行政部门确定
明示办理机关与程序步骤
-/
def check_2393661c19f3_6 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地政府卫生行政部门" && phase == "确定" && sameMatter && scope && onRecord == some true
theorem rule_2393661c19f3_6 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2393661c19f3_6 who act same scope status = true ↔ who = "当地政府卫生行政部门" ∧ act = "确定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2393661c19f3_6, and_assoc]
example : check_2393661c19f3_6 "当地政府卫生行政部门" "确定" true true (some true) = true := by decide
example : check_2393661c19f3_6 "当地政府卫生行政部门" "确定" true true (some false) = false := by decide
example : check_2393661c19f3_6 "当地政府卫生行政部门" "确定" true true none = false := by decide
example : check_2393661c19f3_6 "另一机关" "确定" true true (some true) = false := by decide
example : check_2393661c19f3_6 "当地政府卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《江苏省实施《中华人民共和国传染病防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3
原文节选
第二十七条（节选）　经当地人民政府同意
经指定机关办理的程序前提
-/
def check_2393661c19f3_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_2393661c19f3_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2393661c19f3_27 who act same scope status = true ↔ who = "当地人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2393661c19f3_27, and_assoc]
example : check_2393661c19f3_27 "当地人民政府" "同意" true true (some true) = true := by decide
example : check_2393661c19f3_27 "当地人民政府" "同意" true true (some false) = false := by decide
example : check_2393661c19f3_27 "当地人民政府" "同意" true true none = false := by decide
example : check_2393661c19f3_27 "另一机关" "同意" true true (some true) = false := by decide
example : check_2393661c19f3_27 "当地人民政府" "另一环节" true true (some true) = false := by decide

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第三十三条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_e69e766c658f_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_e69e766c658f_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e69e766c658f_33 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e69e766c658f_33, and_assoc]
example : check_e69e766c658f_33 "省人民政府" "批准" true true (some true) = true := by decide
example : check_e69e766c658f_33 "省人民政府" "批准" true true (some false) = false := by decide
example : check_e69e766c658f_33 "省人民政府" "批准" true true none = false := by decide
example : check_e69e766c658f_33 "另一机关" "批准" true true (some true) = false := by decide
example : check_e69e766c658f_33 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十三条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_2ec49ccdef84_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_2ec49ccdef84_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2ec49ccdef84_13 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2ec49ccdef84_13, and_assoc]
example : check_2ec49ccdef84_13 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_2ec49ccdef84_13 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_2ec49ccdef84_13 "省人民政府" "报送批准" true true none = false := by decide
example : check_2ec49ccdef84_13 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_2ec49ccdef84_13 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十五条（节选）　报水行政主管部门批准
报请办理环节与受文机关
-/
def check_8acff79b0580_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水行政主管部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_8acff79b0580_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8acff79b0580_35 who act same scope status = true ↔ who = "水行政主管部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8acff79b0580_35, and_assoc]
example : check_8acff79b0580_35 "水行政主管部门" "报送批准" true true (some true) = true := by decide
example : check_8acff79b0580_35 "水行政主管部门" "报送批准" true true (some false) = false := by decide
example : check_8acff79b0580_35 "水行政主管部门" "报送批准" true true none = false := by decide
example : check_8acff79b0580_35 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_8acff79b0580_35 "水行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第十七条（节选）　经省级以上卫生健康行政部门批准
经指定机关办理的程序前提
-/
def check_1d40a7474914_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省级以上卫生健康行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1d40a7474914_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1d40a7474914_17 who act same scope status = true ↔ who = "省级以上卫生健康行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1d40a7474914_17, and_assoc]
example : check_1d40a7474914_17 "省级以上卫生健康行政部门" "批准" true true (some true) = true := by decide
example : check_1d40a7474914_17 "省级以上卫生健康行政部门" "批准" true true (some false) = false := by decide
example : check_1d40a7474914_17 "省级以上卫生健康行政部门" "批准" true true none = false := by decide
example : check_1d40a7474914_17 "另一机关" "批准" true true (some true) = false := by decide
example : check_1d40a7474914_17 "省级以上卫生健康行政部门" "另一环节" true true (some true) = false := by decide

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十九条（节选）　经省级以上卫生健康行政部门批准
经指定机关办理的程序前提
-/
def check_1d40a7474914_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省级以上卫生健康行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1d40a7474914_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1d40a7474914_29 who act same scope status = true ↔ who = "省级以上卫生健康行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1d40a7474914_29, and_assoc]
example : check_1d40a7474914_29 "省级以上卫生健康行政部门" "批准" true true (some true) = true := by decide
example : check_1d40a7474914_29 "省级以上卫生健康行政部门" "批准" true true (some false) = false := by decide
example : check_1d40a7474914_29 "省级以上卫生健康行政部门" "批准" true true none = false := by decide
example : check_1d40a7474914_29 "另一机关" "批准" true true (some true) = false := by decide
example : check_1d40a7474914_29 "省级以上卫生健康行政部门" "另一环节" true true (some true) = false := by decide

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第四十三条（节选）　向本级人民政府报告
向特定机关报告或申请
-/
def check_41ab8e815aa6_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_41ab8e815aa6_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_41ab8e815aa6_43 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_41ab8e815aa6_43, and_assoc]
example : check_41ab8e815aa6_43 "本级人民政府" "报告" true true (some true) = true := by decide
example : check_41ab8e815aa6_43 "本级人民政府" "报告" true true (some false) = false := by decide
example : check_41ab8e815aa6_43 "本级人民政府" "报告" true true none = false := by decide
example : check_41ab8e815aa6_43 "另一机关" "报告" true true (some true) = false := by decide
example : check_41ab8e815aa6_43 "本级人民政府" "另一环节" true true (some true) = false := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十四条（节选）　报请同级人民政府批准
报请议决环节与受文机关
-/
def check_3790a84de09f_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "同级人民政府" && phase == "报请批准" && sameMatter && scope && onRecord == some true
theorem rule_3790a84de09f_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3790a84de09f_24 who act same scope status = true ↔ who = "同级人民政府" ∧ act = "报请批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3790a84de09f_24, and_assoc]
example : check_3790a84de09f_24 "同级人民政府" "报请批准" true true (some true) = true := by decide
example : check_3790a84de09f_24 "同级人民政府" "报请批准" true true (some false) = false := by decide
example : check_3790a84de09f_24 "同级人民政府" "报请批准" true true none = false := by decide
example : check_3790a84de09f_24 "另一机关" "报请批准" true true (some true) = false := by decide
example : check_3790a84de09f_24 "同级人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
