import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十二条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_7e3216d586dd_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_7e3216d586dd_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7e3216d586dd_12 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7e3216d586dd_12, and_assoc]
example : check_7e3216d586dd_12 "省人民政府" "批准" true true (some true) = true := by decide
example : check_7e3216d586dd_12 "省人民政府" "批准" true true (some false) = false := by decide
example : check_7e3216d586dd_12 "省人民政府" "批准" true true none = false := by decide
example : check_7e3216d586dd_12 "另一机关" "批准" true true (some true) = false := by decide
example : check_7e3216d586dd_12 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十一条（节选）　向本级人民代表大会报告
向特定机关报告或申请
-/
def check_1c91a4cc3275_41 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民代表大会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_1c91a4cc3275_41 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1c91a4cc3275_41 who act same scope status = true ↔ who = "本级人民代表大会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1c91a4cc3275_41, and_assoc]
example : check_1c91a4cc3275_41 "本级人民代表大会" "报告" true true (some true) = true := by decide
example : check_1c91a4cc3275_41 "本级人民代表大会" "报告" true true (some false) = false := by decide
example : check_1c91a4cc3275_41 "本级人民代表大会" "报告" true true none = false := by decide
example : check_1c91a4cc3275_41 "另一机关" "报告" true true (some true) = false := by decide
example : check_1c91a4cc3275_41 "本级人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第五条（节选）　省人大常委会任免
机关与会议行为对应
-/
def check_ca15c11ff6fa_5 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人大常委会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_ca15c11ff6fa_5 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ca15c11ff6fa_5 who act same scope status = true ↔ who = "省人大常委会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ca15c11ff6fa_5, and_assoc]
example : check_ca15c11ff6fa_5 "省人大常委会" "任免" true true (some true) = true := by decide
example : check_ca15c11ff6fa_5 "省人大常委会" "任免" true true (some false) = false := by decide
example : check_ca15c11ff6fa_5 "省人大常委会" "任免" true true none = false := by decide
example : check_ca15c11ff6fa_5 "另一机关" "任免" true true (some true) = false := by decide
example : check_ca15c11ff6fa_5 "省人大常委会" "另一环节" true true (some true) = false := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第二十六条（节选）　经主席团决定
经指定机关办理的程序前提
-/
def check_12b985e4e692_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_12b985e4e692_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_12b985e4e692_26 who act same scope status = true ↔ who = "主席团" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_12b985e4e692_26, and_assoc]
example : check_12b985e4e692_26 "主席团" "决定" true true (some true) = true := by decide
example : check_12b985e4e692_26 "主席团" "决定" true true (some false) = false := by decide
example : check_12b985e4e692_26 "主席团" "决定" true true none = false := by decide
example : check_12b985e4e692_26 "另一机关" "决定" true true (some true) = false := by decide
example : check_12b985e4e692_26 "主席团" "另一环节" true true (some true) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十四条（节选）　向国家林业主管部门报告
向特定机关报告或申请
-/
def check_633c78c6f876_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国家林业主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_633c78c6f876_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_633c78c6f876_24 who act same scope status = true ↔ who = "国家林业主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_633c78c6f876_24, and_assoc]
example : check_633c78c6f876_24 "国家林业主管部门" "报告" true true (some true) = true := by decide
example : check_633c78c6f876_24 "国家林业主管部门" "报告" true true (some false) = false := by decide
example : check_633c78c6f876_24 "国家林业主管部门" "报告" true true none = false := by decide
example : check_633c78c6f876_24 "另一机关" "报告" true true (some true) = false := by decide
example : check_633c78c6f876_24 "国家林业主管部门" "另一环节" true true (some true) = false := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第二十五条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_633c78c6f876_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_633c78c6f876_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_633c78c6f876_25 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_633c78c6f876_25, and_assoc]
example : check_633c78c6f876_25 "省人民政府" "批准" true true (some true) = true := by decide
example : check_633c78c6f876_25 "省人民政府" "批准" true true (some false) = false := by decide
example : check_633c78c6f876_25 "省人民政府" "批准" true true none = false := by decide
example : check_633c78c6f876_25 "另一机关" "批准" true true (some true) = false := by decide
example : check_633c78c6f876_25 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第十四条（节选）　经卫生行政部门批准
经指定机关办理的程序前提
-/
def check_53e39423bf9b_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "卫生行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_53e39423bf9b_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_53e39423bf9b_14 who act same scope status = true ↔ who = "卫生行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_53e39423bf9b_14, and_assoc]
example : check_53e39423bf9b_14 "卫生行政部门" "批准" true true (some true) = true := by decide
example : check_53e39423bf9b_14 "卫生行政部门" "批准" true true (some false) = false := by decide
example : check_53e39423bf9b_14 "卫生行政部门" "批准" true true none = false := by decide
example : check_53e39423bf9b_14 "另一机关" "批准" true true (some true) = false := by decide
example : check_53e39423bf9b_14 "卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十四条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_746700117999_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_746700117999_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_746700117999_14 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_746700117999_14, and_assoc]
example : check_746700117999_14 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_746700117999_14 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_746700117999_14 "省人民政府" "报送批准" true true none = false := by decide
example : check_746700117999_14 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_746700117999_14 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十二条（节选）　经县级以上人民政府草原防火主管部门批准
经指定机关办理的程序前提
-/
def check_5b8b8f54d7cc_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府草原防火主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_5b8b8f54d7cc_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5b8b8f54d7cc_32 who act same scope status = true ↔ who = "县级以上人民政府草原防火主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5b8b8f54d7cc_32, and_assoc]
example : check_5b8b8f54d7cc_32 "县级以上人民政府草原防火主管部门" "批准" true true (some true) = true := by decide
example : check_5b8b8f54d7cc_32 "县级以上人民政府草原防火主管部门" "批准" true true (some false) = false := by decide
example : check_5b8b8f54d7cc_32 "县级以上人民政府草原防火主管部门" "批准" true true none = false := by decide
example : check_5b8b8f54d7cc_32 "另一机关" "批准" true true (some true) = false := by decide
example : check_5b8b8f54d7cc_32 "县级以上人民政府草原防火主管部门" "另一环节" true true (some true) = false := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十六条（节选）　向省人民政府生态环境主管部门提出申请
向特定机关报告或申请
-/
def check_45366ff3a45e_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府生态环境主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_45366ff3a45e_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_45366ff3a45e_16 who act same scope status = true ↔ who = "省人民政府生态环境主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_45366ff3a45e_16, and_assoc]
example : check_45366ff3a45e_16 "省人民政府生态环境主管部门" "提出申请" true true (some true) = true := by decide
example : check_45366ff3a45e_16 "省人民政府生态环境主管部门" "提出申请" true true (some false) = false := by decide
example : check_45366ff3a45e_16 "省人民政府生态环境主管部门" "提出申请" true true none = false := by decide
example : check_45366ff3a45e_16 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_45366ff3a45e_16 "省人民政府生态环境主管部门" "另一环节" true true (some true) = false := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第十九条（节选）　向生态环境主管部门报告
向特定机关报告或申请
-/
def check_45366ff3a45e_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "生态环境主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_45366ff3a45e_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_45366ff3a45e_19 who act same scope status = true ↔ who = "生态环境主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_45366ff3a45e_19, and_assoc]
example : check_45366ff3a45e_19 "生态环境主管部门" "报告" true true (some true) = true := by decide
example : check_45366ff3a45e_19 "生态环境主管部门" "报告" true true (some false) = false := by decide
example : check_45366ff3a45e_19 "生态环境主管部门" "报告" true true none = false := by decide
example : check_45366ff3a45e_19 "另一机关" "报告" true true (some true) = false := by decide
example : check_45366ff3a45e_19 "生态环境主管部门" "另一环节" true true (some true) = false := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十四条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_56fc0a052800_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_56fc0a052800_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_56fc0a052800_14 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_56fc0a052800_14, and_assoc]
example : check_56fc0a052800_14 "省人民政府" "批准" true true (some true) = true := by decide
example : check_56fc0a052800_14 "省人民政府" "批准" true true (some false) = false := by decide
example : check_56fc0a052800_14 "省人民政府" "批准" true true none = false := by decide
example : check_56fc0a052800_14 "另一机关" "批准" true true (some true) = false := by decide
example : check_56fc0a052800_14 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
