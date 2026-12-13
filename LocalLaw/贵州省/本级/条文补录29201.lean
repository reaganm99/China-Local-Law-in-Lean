import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第二十三条（节选）　向农业、工商行政主管部门报告
向特定机关报告或申请
-/
def check_3e277fbdb6ae_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "农业、工商行政主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_3e277fbdb6ae_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3e277fbdb6ae_23 who act same scope status = true ↔ who = "农业、工商行政主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3e277fbdb6ae_23, and_assoc]
example : check_3e277fbdb6ae_23 "农业、工商行政主管部门" "报告" true true (some true) = true := by decide
example : check_3e277fbdb6ae_23 "农业、工商行政主管部门" "报告" true true (some false) = false := by decide
example : check_3e277fbdb6ae_23 "农业、工商行政主管部门" "报告" true true none = false := by decide
example : check_3e277fbdb6ae_23 "另一机关" "报告" true true (some true) = false := by decide
example : check_3e277fbdb6ae_23 "农业、工商行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十一条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_e270f298d61e_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_e270f298d61e_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e270f298d61e_21 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e270f298d61e_21, and_assoc]
example : check_e270f298d61e_21 "省人民政府" "批准" true true (some true) = true := by decide
example : check_e270f298d61e_21 "省人民政府" "批准" true true (some false) = false := by decide
example : check_e270f298d61e_21 "省人民政府" "批准" true true none = false := by decide
example : check_e270f298d61e_21 "另一机关" "批准" true true (some true) = false := by decide
example : check_e270f298d61e_21 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十八条（节选）　报省无线电管理机构备案
报请办理环节与受文机关
-/
def check_375899f30040_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省无线电管理机构" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_375899f30040_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_375899f30040_18 who act same scope status = true ↔ who = "省无线电管理机构" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_375899f30040_18, and_assoc]
example : check_375899f30040_18 "省无线电管理机构" "报送备案" true true (some true) = true := by decide
example : check_375899f30040_18 "省无线电管理机构" "报送备案" true true (some false) = false := by decide
example : check_375899f30040_18 "省无线电管理机构" "报送备案" true true none = false := by decide
example : check_375899f30040_18 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_375899f30040_18 "省无线电管理机构" "另一环节" true true (some true) = false := by decide

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十一条（节选）　由卫生行政部门指定
明示办理机关与程序步骤
-/
def check_fc22918bcd9f_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "卫生行政部门" && phase == "指定" && sameMatter && scope && onRecord == some true
theorem rule_fc22918bcd9f_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fc22918bcd9f_21 who act same scope status = true ↔ who = "卫生行政部门" ∧ act = "指定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fc22918bcd9f_21, and_assoc]
example : check_fc22918bcd9f_21 "卫生行政部门" "指定" true true (some true) = true := by decide
example : check_fc22918bcd9f_21 "卫生行政部门" "指定" true true (some false) = false := by decide
example : check_fc22918bcd9f_21 "卫生行政部门" "指定" true true none = false := by decide
example : check_fc22918bcd9f_21 "另一机关" "指定" true true (some true) = false := by decide
example : check_fc22918bcd9f_21 "卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第八条（节选）　报国务院农业农村主管部门备案
报请办理环节与受文机关
-/
def check_41498039b0bb_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院农业农村主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_41498039b0bb_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_41498039b0bb_8 who act same scope status = true ↔ who = "国务院农业农村主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_41498039b0bb_8, and_assoc]
example : check_41498039b0bb_8 "国务院农业农村主管部门" "报送备案" true true (some true) = true := by decide
example : check_41498039b0bb_8 "国务院农业农村主管部门" "报送备案" true true (some false) = false := by decide
example : check_41498039b0bb_8 "国务院农业农村主管部门" "报送备案" true true none = false := by decide
example : check_41498039b0bb_8 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_41498039b0bb_8 "国务院农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十一条（节选）　报国务院农业农村主管部门备案
报请办理环节与受文机关
-/
def check_41498039b0bb_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院农业农村主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_41498039b0bb_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_41498039b0bb_11 who act same scope status = true ↔ who = "国务院农业农村主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_41498039b0bb_11, and_assoc]
example : check_41498039b0bb_11 "国务院农业农村主管部门" "报送备案" true true (some true) = true := by decide
example : check_41498039b0bb_11 "国务院农业农村主管部门" "报送备案" true true (some false) = false := by decide
example : check_41498039b0bb_11 "国务院农业农村主管部门" "报送备案" true true none = false := by decide
example : check_41498039b0bb_11 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_41498039b0bb_11 "国务院农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《贵州省畜禽遗传资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196143e131f20dd
原文节选
第十二条（节选）　向省人民政府农业农村主管部门提出
向特定机关报告或申请
-/
def check_41498039b0bb_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府农业农村主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_41498039b0bb_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_41498039b0bb_12 who act same scope status = true ↔ who = "省人民政府农业农村主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_41498039b0bb_12, and_assoc]
example : check_41498039b0bb_12 "省人民政府农业农村主管部门" "提出" true true (some true) = true := by decide
example : check_41498039b0bb_12 "省人民政府农业农村主管部门" "提出" true true (some false) = false := by decide
example : check_41498039b0bb_12 "省人民政府农业农村主管部门" "提出" true true none = false := by decide
example : check_41498039b0bb_12 "另一机关" "提出" true true (some true) = false := by decide
example : check_41498039b0bb_12 "省人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十七条（节选）　向本级人民代表大会常务委员会报告
向特定机关报告或申请
-/
def check_5022c4c628c6_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民代表大会常务委员会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_5022c4c628c6_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5022c4c628c6_47 who act same scope status = true ↔ who = "本级人民代表大会常务委员会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5022c4c628c6_47, and_assoc]
example : check_5022c4c628c6_47 "本级人民代表大会常务委员会" "报告" true true (some true) = true := by decide
example : check_5022c4c628c6_47 "本级人民代表大会常务委员会" "报告" true true (some false) = false := by decide
example : check_5022c4c628c6_47 "本级人民代表大会常务委员会" "报告" true true none = false := by decide
example : check_5022c4c628c6_47 "另一机关" "报告" true true (some true) = false := by decide
example : check_5022c4c628c6_47 "本级人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
