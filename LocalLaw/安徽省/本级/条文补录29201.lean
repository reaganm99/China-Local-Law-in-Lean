import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第四条（节选）　提请省人民代表大会常务委员会决定
提请议决的对象和环节
-/
def check_71f958398023_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民代表大会常务委员会" && phase == "提请决定" && sameMatter && scope && onRecord == some true
theorem rule_71f958398023_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_71f958398023_4 who act same scope status = true ↔ who = "省人民代表大会常务委员会" ∧ act = "提请决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_71f958398023_4, and_assoc]
example : check_71f958398023_4 "省人民代表大会常务委员会" "提请决定" true true (some true) = true := by decide
example : check_71f958398023_4 "省人民代表大会常务委员会" "提请决定" true true (some false) = false := by decide
example : check_71f958398023_4 "省人民代表大会常务委员会" "提请决定" true true none = false := by decide
example : check_71f958398023_4 "另一机关" "提请决定" true true (some true) = false := by decide
example : check_71f958398023_4 "省人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十一条（节选）　由市人民代表大会选举
明示办理机关与程序步骤
-/
def check_71f958398023_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会" && phase == "选举" && sameMatter && scope && onRecord == some true
theorem rule_71f958398023_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_71f958398023_11 who act same scope status = true ↔ who = "市人民代表大会" ∧ act = "选举" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_71f958398023_11, and_assoc]
example : check_71f958398023_11 "市人民代表大会" "选举" true true (some true) = true := by decide
example : check_71f958398023_11 "市人民代表大会" "选举" true true (some false) = false := by decide
example : check_71f958398023_11 "市人民代表大会" "选举" true true none = false := by decide
example : check_71f958398023_11 "另一机关" "选举" true true (some true) = false := by decide
example : check_71f958398023_11 "市人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第四条（节选）　提请省人大常委会会议审议
提请议决的对象和环节
-/
def check_696ac2433f5d_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人大常委会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_696ac2433f5d_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_696ac2433f5d_4 who act same scope status = true ↔ who = "省人大常委会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_696ac2433f5d_4, and_assoc]
example : check_696ac2433f5d_4 "省人大常委会" "提请会议审议" true true (some true) = true := by decide
example : check_696ac2433f5d_4 "省人大常委会" "提请会议审议" true true (some false) = false := by decide
example : check_696ac2433f5d_4 "省人大常委会" "提请会议审议" true true none = false := by decide
example : check_696ac2433f5d_4 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_696ac2433f5d_4 "省人大常委会" "另一环节" true true (some true) = false := by decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十条（节选）　常委会听取和审议
机关与会议行为对应
-/
def check_00c214b84e8b_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常委会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_00c214b84e8b_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_00c214b84e8b_10 who act same scope status = true ↔ who = "常委会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_00c214b84e8b_10, and_assoc]
example : check_00c214b84e8b_10 "常委会" "听取和审议" true true (some true) = true := by decide
example : check_00c214b84e8b_10 "常委会" "听取和审议" true true (some false) = false := by decide
example : check_00c214b84e8b_10 "常委会" "听取和审议" true true none = false := by decide
example : check_00c214b84e8b_10 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_00c214b84e8b_10 "常委会" "另一环节" true true (some true) = false := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十七条（节选）　县级以上人民政府设立
机关与会议行为对应
-/
def check_69b69d4a2061_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_69b69d4a2061_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_69b69d4a2061_17 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_69b69d4a2061_17, and_assoc]
example : check_69b69d4a2061_17 "县级以上人民政府" "设立" true true (some true) = true := by decide
example : check_69b69d4a2061_17 "县级以上人民政府" "设立" true true (some false) = false := by decide
example : check_69b69d4a2061_17 "县级以上人民政府" "设立" true true none = false := by decide
example : check_69b69d4a2061_17 "另一机关" "设立" true true (some true) = false := by decide
example : check_69b69d4a2061_17 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十一条（节选）　向无线电台（站）所在地无线电管理机构报告
向特定机关报告或申请
-/
def check_679c8df46a00_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "无线电台（站）所在地无线电管理机构" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_679c8df46a00_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_679c8df46a00_21 who act same scope status = true ↔ who = "无线电台（站）所在地无线电管理机构" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_679c8df46a00_21, and_assoc]
example : check_679c8df46a00_21 "无线电台（站）所在地无线电管理机构" "报告" true true (some true) = true := by decide
example : check_679c8df46a00_21 "无线电台（站）所在地无线电管理机构" "报告" true true (some false) = false := by decide
example : check_679c8df46a00_21 "无线电台（站）所在地无线电管理机构" "报告" true true none = false := by decide
example : check_679c8df46a00_21 "另一机关" "报告" true true (some true) = false := by decide
example : check_679c8df46a00_21 "无线电台（站）所在地无线电管理机构" "另一环节" true true (some true) = false := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第八条（节选）　报省人民政府卫生健康主管部门备案
报请办理环节与受文机关
-/
def check_03ed492b3fcc_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府卫生健康主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_03ed492b3fcc_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_03ed492b3fcc_8 who act same scope status = true ↔ who = "省人民政府卫生健康主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_03ed492b3fcc_8, and_assoc]
example : check_03ed492b3fcc_8 "省人民政府卫生健康主管部门" "报送备案" true true (some true) = true := by decide
example : check_03ed492b3fcc_8 "省人民政府卫生健康主管部门" "报送备案" true true (some false) = false := by decide
example : check_03ed492b3fcc_8 "省人民政府卫生健康主管部门" "报送备案" true true none = false := by decide
example : check_03ed492b3fcc_8 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_03ed492b3fcc_8 "省人民政府卫生健康主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
