import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十一条（节选）　报经自治区人民政府批准
报经批准等前提核验
-/
def check_d28d182bb973_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_d28d182bb973_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d28d182bb973_21 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d28d182bb973_21, and_assoc]
example : check_d28d182bb973_21 "自治区人民政府" "批准" true true (some true) = true := by decide
example : check_d28d182bb973_21 "自治区人民政府" "批准" true true (some false) = false := by decide
example : check_d28d182bb973_21 "自治区人民政府" "批准" true true none = false := by decide
example : check_d28d182bb973_21 "另一机关" "批准" true true (some true) = false := by decide
example : check_d28d182bb973_21 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十五条（节选）　报北海市人民政府批准
报请办理环节与受文机关
-/
def check_a758dd9a3a8e_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "北海市人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_a758dd9a3a8e_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a758dd9a3a8e_15 who act same scope status = true ↔ who = "北海市人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a758dd9a3a8e_15, and_assoc]
example : check_a758dd9a3a8e_15 "北海市人民政府" "报送批准" true true (some true) = true := by decide
example : check_a758dd9a3a8e_15 "北海市人民政府" "报送批准" true true (some false) = false := by decide
example : check_a758dd9a3a8e_15 "北海市人民政府" "报送批准" true true none = false := by decide
example : check_a758dd9a3a8e_15 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_a758dd9a3a8e_15 "北海市人民政府" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十一条（节选）　由自治区人民政府文物行政部门指定
明示办理机关与程序步骤
-/
def check_9a7551d8aa07_31 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府文物行政部门" && phase == "指定" && sameMatter && scope && onRecord == some true
theorem rule_9a7551d8aa07_31 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_9a7551d8aa07_31 who act same scope status = true ↔ who = "自治区人民政府文物行政部门" ∧ act = "指定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_9a7551d8aa07_31, and_assoc]
example : check_9a7551d8aa07_31 "自治区人民政府文物行政部门" "指定" true true (some true) = true := by decide
example : check_9a7551d8aa07_31 "自治区人民政府文物行政部门" "指定" true true (some false) = false := by decide
example : check_9a7551d8aa07_31 "自治区人民政府文物行政部门" "指定" true true none = false := by decide
example : check_9a7551d8aa07_31 "另一机关" "指定" true true (some true) = false := by decide
example : check_9a7551d8aa07_31 "自治区人民政府文物行政部门" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第十三条（节选）　报国务院林业主管部门、自治区人民政府林业主管部门批准
报请办理环节与受文机关
-/
def check_a1748d8fa2ae_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院林业主管部门、自治区人民政府林业主管部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_a1748d8fa2ae_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a1748d8fa2ae_13 who act same scope status = true ↔ who = "国务院林业主管部门、自治区人民政府林业主管部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a1748d8fa2ae_13, and_assoc]
example : check_a1748d8fa2ae_13 "国务院林业主管部门、自治区人民政府林业主管部门" "报送批准" true true (some true) = true := by decide
example : check_a1748d8fa2ae_13 "国务院林业主管部门、自治区人民政府林业主管部门" "报送批准" true true (some false) = false := by decide
example : check_a1748d8fa2ae_13 "国务院林业主管部门、自治区人民政府林业主管部门" "报送批准" true true none = false := by decide
example : check_a1748d8fa2ae_13 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_a1748d8fa2ae_13 "国务院林业主管部门、自治区人民政府林业主管部门" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十五条（节选）　报请渔政渔港监督管理机构批准
报请议决环节与受文机关
-/
def check_ea0fab5e7bb2_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "渔政渔港监督管理机构" && phase == "报请批准" && sameMatter && scope && onRecord == some true
theorem rule_ea0fab5e7bb2_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ea0fab5e7bb2_15 who act same scope status = true ↔ who = "渔政渔港监督管理机构" ∧ act = "报请批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ea0fab5e7bb2_15, and_assoc]
example : check_ea0fab5e7bb2_15 "渔政渔港监督管理机构" "报请批准" true true (some true) = true := by decide
example : check_ea0fab5e7bb2_15 "渔政渔港监督管理机构" "报请批准" true true (some false) = false := by decide
example : check_ea0fab5e7bb2_15 "渔政渔港监督管理机构" "报请批准" true true none = false := by decide
example : check_ea0fab5e7bb2_15 "另一机关" "报请批准" true true (some true) = false := by decide
example : check_ea0fab5e7bb2_15 "渔政渔港监督管理机构" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十六条（节选）　向渔政渔港监督管理机构提出申请
向特定机关报告或申请
-/
def check_ea0fab5e7bb2_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "渔政渔港监督管理机构" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_ea0fab5e7bb2_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ea0fab5e7bb2_16 who act same scope status = true ↔ who = "渔政渔港监督管理机构" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ea0fab5e7bb2_16, and_assoc]
example : check_ea0fab5e7bb2_16 "渔政渔港监督管理机构" "提出申请" true true (some true) = true := by decide
example : check_ea0fab5e7bb2_16 "渔政渔港监督管理机构" "提出申请" true true (some false) = false := by decide
example : check_ea0fab5e7bb2_16 "渔政渔港监督管理机构" "提出申请" true true none = false := by decide
example : check_ea0fab5e7bb2_16 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_ea0fab5e7bb2_16 "渔政渔港监督管理机构" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第二十七条（节选）　经自治区人民政府批准
经指定机关办理的程序前提
-/
def check_fc4f32a08667_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_fc4f32a08667_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fc4f32a08667_27 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fc4f32a08667_27, and_assoc]
example : check_fc4f32a08667_27 "自治区人民政府" "批准" true true (some true) = true := by decide
example : check_fc4f32a08667_27 "自治区人民政府" "批准" true true (some false) = false := by decide
example : check_fc4f32a08667_27 "自治区人民政府" "批准" true true none = false := by decide
example : check_fc4f32a08667_27 "另一机关" "批准" true true (some true) = false := by decide
example : check_fc4f32a08667_27 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十四条（节选）　由自治区人民政府农业农村主管部门确定
明示办理机关与程序步骤
-/
def check_8917d8171631_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府农业农村主管部门" && phase == "确定" && sameMatter && scope && onRecord == some true
theorem rule_8917d8171631_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8917d8171631_24 who act same scope status = true ↔ who = "自治区人民政府农业农村主管部门" ∧ act = "确定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8917d8171631_24, and_assoc]
example : check_8917d8171631_24 "自治区人民政府农业农村主管部门" "确定" true true (some true) = true := by decide
example : check_8917d8171631_24 "自治区人民政府农业农村主管部门" "确定" true true (some false) = false := by decide
example : check_8917d8171631_24 "自治区人民政府农业农村主管部门" "确定" true true none = false := by decide
example : check_8917d8171631_24 "另一机关" "确定" true true (some true) = false := by decide
example : check_8917d8171631_24 "自治区人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十七条（节选）　向所在地县级人民政府农业农村主管部门报告
向特定机关报告或申请
-/
def check_8917d8171631_27 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县级人民政府农业农村主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_8917d8171631_27 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8917d8171631_27 who act same scope status = true ↔ who = "所在地县级人民政府农业农村主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8917d8171631_27, and_assoc]
example : check_8917d8171631_27 "所在地县级人民政府农业农村主管部门" "报告" true true (some true) = true := by decide
example : check_8917d8171631_27 "所在地县级人民政府农业农村主管部门" "报告" true true (some false) = false := by decide
example : check_8917d8171631_27 "所在地县级人民政府农业农村主管部门" "报告" true true none = false := by decide
example : check_8917d8171631_27 "另一机关" "报告" true true (some true) = false := by decide
example : check_8917d8171631_27 "所在地县级人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第四条（节选）　由上一级物价主管部门审定
明示办理机关与程序步骤
-/
def check_fb53560c8771_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上一级物价主管部门" && phase == "审定" && sameMatter && scope && onRecord == some true
theorem rule_fb53560c8771_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_fb53560c8771_4 who act same scope status = true ↔ who = "上一级物价主管部门" ∧ act = "审定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_fb53560c8771_4, and_assoc]
example : check_fb53560c8771_4 "上一级物价主管部门" "审定" true true (some true) = true := by decide
example : check_fb53560c8771_4 "上一级物价主管部门" "审定" true true (some false) = false := by decide
example : check_fb53560c8771_4 "上一级物价主管部门" "审定" true true none = false := by decide
example : check_fb53560c8771_4 "另一机关" "审定" true true (some true) = false := by decide
example : check_fb53560c8771_4 "上一级物价主管部门" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十七条（节选）　报自治区人民政府批准
报请办理环节与受文机关
-/
def check_1bc0869c33b6_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_1bc0869c33b6_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1bc0869c33b6_17 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1bc0869c33b6_17, and_assoc]
example : check_1bc0869c33b6_17 "自治区人民政府" "报送批准" true true (some true) = true := by decide
example : check_1bc0869c33b6_17 "自治区人民政府" "报送批准" true true (some false) = false := by decide
example : check_1bc0869c33b6_17 "自治区人民政府" "报送批准" true true none = false := by decide
example : check_1bc0869c33b6_17 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_1bc0869c33b6_17 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十一条（节选）　经风景名胜区管理机构同意
经指定机关办理的程序前提
-/
def check_ad85c9b891b0_31 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "风景名胜区管理机构" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_ad85c9b891b0_31 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ad85c9b891b0_31 who act same scope status = true ↔ who = "风景名胜区管理机构" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ad85c9b891b0_31, and_assoc]
example : check_ad85c9b891b0_31 "风景名胜区管理机构" "同意" true true (some true) = true := by decide
example : check_ad85c9b891b0_31 "风景名胜区管理机构" "同意" true true (some false) = false := by decide
example : check_ad85c9b891b0_31 "风景名胜区管理机构" "同意" true true none = false := by decide
example : check_ad85c9b891b0_31 "另一机关" "同意" true true (some true) = false := by decide
example : check_ad85c9b891b0_31 "风景名胜区管理机构" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
