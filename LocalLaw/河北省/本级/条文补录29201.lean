import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第十五条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_110a8015eabd_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_110a8015eabd_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_110a8015eabd_15 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_110a8015eabd_15, and_assoc]
example : check_110a8015eabd_15 "省人民政府" "批准" true true (some true) = true := by decide
example : check_110a8015eabd_15 "省人民政府" "批准" true true (some false) = false := by decide
example : check_110a8015eabd_15 "省人民政府" "批准" true true none = false := by decide
example : check_110a8015eabd_15 "另一机关" "批准" true true (some true) = false := by decide
example : check_110a8015eabd_15 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第十八条（节选）　向人民代表大会报告
向特定机关报告或申请
-/
def check_adb475454362_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "人民代表大会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_adb475454362_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_adb475454362_18 who act same scope status = true ↔ who = "人民代表大会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_adb475454362_18, and_assoc]
example : check_adb475454362_18 "人民代表大会" "报告" true true (some true) = true := by decide
example : check_adb475454362_18 "人民代表大会" "报告" true true (some false) = false := by decide
example : check_adb475454362_18 "人民代表大会" "报告" true true none = false := by decide
example : check_adb475454362_18 "另一机关" "报告" true true (some true) = false := by decide
example : check_adb475454362_18 "人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十二条（节选）　由主任会议决定
明示办理机关与程序步骤
-/
def check_f3694bfb8133_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_f3694bfb8133_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f3694bfb8133_32 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f3694bfb8133_32, and_assoc]
example : check_f3694bfb8133_32 "主任会议" "决定" true true (some true) = true := by decide
example : check_f3694bfb8133_32 "主任会议" "决定" true true (some false) = false := by decide
example : check_f3694bfb8133_32 "主任会议" "决定" true true none = false := by decide
example : check_f3694bfb8133_32 "另一机关" "决定" true true (some true) = false := by decide
example : check_f3694bfb8133_32 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第二十条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_91cccdceef71_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_91cccdceef71_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_91cccdceef71_20 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_91cccdceef71_20, and_assoc]
example : check_91cccdceef71_20 "省人民政府" "批准" true true (some true) = true := by decide
example : check_91cccdceef71_20 "省人民政府" "批准" true true (some false) = false := by decide
example : check_91cccdceef71_20 "省人民政府" "批准" true true none = false := by decide
example : check_91cccdceef71_20 "另一机关" "批准" true true (some true) = false := by decide
example : check_91cccdceef71_20 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十二条（节选）　县级人民代表大会常务委员会决定
机关与会议行为对应
-/
def check_8cc259167bfe_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级人民代表大会常务委员会" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_8cc259167bfe_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8cc259167bfe_12 who act same scope status = true ↔ who = "县级人民代表大会常务委员会" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8cc259167bfe_12, and_assoc]
example : check_8cc259167bfe_12 "县级人民代表大会常务委员会" "决定" true true (some true) = true := by decide
example : check_8cc259167bfe_12 "县级人民代表大会常务委员会" "决定" true true (some false) = false := by decide
example : check_8cc259167bfe_12 "县级人民代表大会常务委员会" "决定" true true none = false := by decide
example : check_8cc259167bfe_12 "另一机关" "决定" true true (some true) = false := by decide
example : check_8cc259167bfe_12 "县级人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第五十六条（节选）　由设区的市、县（市）人民政府依法确定
明示办理机关与程序步骤
-/
def check_ee9f3207d4c1_56 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "设区的市、县（市）人民政府" && phase == "依法确定" && sameMatter && scope && onRecord == some true
theorem rule_ee9f3207d4c1_56 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ee9f3207d4c1_56 who act same scope status = true ↔ who = "设区的市、县（市）人民政府" ∧ act = "依法确定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ee9f3207d4c1_56, and_assoc]
example : check_ee9f3207d4c1_56 "设区的市、县（市）人民政府" "依法确定" true true (some true) = true := by decide
example : check_ee9f3207d4c1_56 "设区的市、县（市）人民政府" "依法确定" true true (some false) = false := by decide
example : check_ee9f3207d4c1_56 "设区的市、县（市）人民政府" "依法确定" true true none = false := by decide
example : check_ee9f3207d4c1_56 "另一机关" "依法确定" true true (some true) = false := by decide
example : check_ee9f3207d4c1_56 "设区的市、县（市）人民政府" "另一环节" true true (some true) = false := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十条（节选）　报告及常务委员会组成人员审议
报请办理环节与受文机关
-/
def check_8d5e0ad5b425_40 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "告及常务委员会组成人员" && phase == "报送审议" && sameMatter && scope && onRecord == some true
theorem rule_8d5e0ad5b425_40 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8d5e0ad5b425_40 who act same scope status = true ↔ who = "告及常务委员会组成人员" ∧ act = "报送审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8d5e0ad5b425_40, and_assoc]
example : check_8d5e0ad5b425_40 "告及常务委员会组成人员" "报送审议" true true (some true) = true := by decide
example : check_8d5e0ad5b425_40 "告及常务委员会组成人员" "报送审议" true true (some false) = false := by decide
example : check_8d5e0ad5b425_40 "告及常务委员会组成人员" "报送审议" true true none = false := by decide
example : check_8d5e0ad5b425_40 "另一机关" "报送审议" true true (some true) = false := by decide
example : check_8d5e0ad5b425_40 "告及常务委员会组成人员" "另一环节" true true (some true) = false := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十四条（节选）　经管理机构审查
经指定机关办理的程序前提
-/
def check_59bcded3f42a_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "管理机构" && phase == "审查" && sameMatter && scope && onRecord == some true
theorem rule_59bcded3f42a_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_59bcded3f42a_24 who act same scope status = true ↔ who = "管理机构" ∧ act = "审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_59bcded3f42a_24, and_assoc]
example : check_59bcded3f42a_24 "管理机构" "审查" true true (some true) = true := by decide
example : check_59bcded3f42a_24 "管理机构" "审查" true true (some false) = false := by decide
example : check_59bcded3f42a_24 "管理机构" "审查" true true none = false := by decide
example : check_59bcded3f42a_24 "另一机关" "审查" true true (some true) = false := by decide
example : check_59bcded3f42a_24 "管理机构" "另一环节" true true (some true) = false := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第三十八条（节选）　由省人民政府渔业行政主管部门提出
明示办理机关与程序步骤
-/
def check_02a90266dee8_38 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府渔业行政主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_02a90266dee8_38 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_02a90266dee8_38 who act same scope status = true ↔ who = "省人民政府渔业行政主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_02a90266dee8_38, and_assoc]
example : check_02a90266dee8_38 "省人民政府渔业行政主管部门" "提出" true true (some true) = true := by decide
example : check_02a90266dee8_38 "省人民政府渔业行政主管部门" "提出" true true (some false) = false := by decide
example : check_02a90266dee8_38 "省人民政府渔业行政主管部门" "提出" true true none = false := by decide
example : check_02a90266dee8_38 "另一机关" "提出" true true (some true) = false := by decide
example : check_02a90266dee8_38 "省人民政府渔业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十五条（节选）　向所在地县级人民政府渔业行政主管部门报告
向特定机关报告或申请
-/
def check_aadfa7586b43_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府渔业行政主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_aadfa7586b43_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_aadfa7586b43_35 who act same scope status = true ↔ who = "所在地县级人民政府渔业行政主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_aadfa7586b43_35, and_assoc]
example : check_aadfa7586b43_35 "所在地县级人民政府渔业行政主管部门" "报告" true true (some true) = true := by decide
example : check_aadfa7586b43_35 "所在地县级人民政府渔业行政主管部门" "报告" true true (some false) = false := by decide
example : check_aadfa7586b43_35 "所在地县级人民政府渔业行政主管部门" "报告" true true none = false := by decide
example : check_aadfa7586b43_35 "另一机关" "报告" true true (some true) = false := by decide
example : check_aadfa7586b43_35 "所在地县级人民政府渔业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十六条（节选）　向本级人民政府提出
向特定机关报告或申请
-/
def check_61f683a2d737_36 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本级人民政府" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_61f683a2d737_36 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_61f683a2d737_36 who act same scope status = true ↔ who = "本级人民政府" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_61f683a2d737_36, and_assoc]
example : check_61f683a2d737_36 "本级人民政府" "提出" true true (some true) = true := by decide
example : check_61f683a2d737_36 "本级人民政府" "提出" true true (some false) = false := by decide
example : check_61f683a2d737_36 "本级人民政府" "提出" true true none = false := by decide
example : check_61f683a2d737_36 "另一机关" "提出" true true (some true) = false := by decide
example : check_61f683a2d737_36 "本级人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
