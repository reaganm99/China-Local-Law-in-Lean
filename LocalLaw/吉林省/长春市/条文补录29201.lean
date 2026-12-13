import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第二十二条（节选）　向市人民代表大会提出
向特定机关报告或申请
-/
def check_0aaffe2a5415_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_0aaffe2a5415_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0aaffe2a5415_22 who act same scope status = true ↔ who = "市人民代表大会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0aaffe2a5415_22, and_assoc]
example : check_0aaffe2a5415_22 "市人民代表大会" "提出" true true (some true) = true := by decide
example : check_0aaffe2a5415_22 "市人民代表大会" "提出" true true (some false) = false := by decide
example : check_0aaffe2a5415_22 "市人民代表大会" "提出" true true none = false := by decide
example : check_0aaffe2a5415_22 "另一机关" "提出" true true (some true) = false := by decide
example : check_0aaffe2a5415_22 "市人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十八条（节选）　由市人大常委会任命
明示办理机关与程序步骤
-/
def check_ca8334b4bb06_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "任命" && sameMatter && scope && onRecord == some true
theorem rule_ca8334b4bb06_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_ca8334b4bb06_28 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "任命" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_ca8334b4bb06_28, and_assoc]
example : check_ca8334b4bb06_28 "市人大常委会" "任命" true true (some true) = true := by decide
example : check_ca8334b4bb06_28 "市人大常委会" "任命" true true (some false) = false := by decide
example : check_ca8334b4bb06_28 "市人大常委会" "任命" true true none = false := by decide
example : check_ca8334b4bb06_28 "另一机关" "任命" true true (some true) = false := by decide
example : check_ca8334b4bb06_28 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十四条（节选）　向市园林绿化主管部门报告
向特定机关报告或申请
-/
def check_6bf7c35e6774_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市园林绿化主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_6bf7c35e6774_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6bf7c35e6774_24 who act same scope status = true ↔ who = "市园林绿化主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6bf7c35e6774_24, and_assoc]
example : check_6bf7c35e6774_24 "市园林绿化主管部门" "报告" true true (some true) = true := by decide
example : check_6bf7c35e6774_24 "市园林绿化主管部门" "报告" true true (some false) = false := by decide
example : check_6bf7c35e6774_24 "市园林绿化主管部门" "报告" true true none = false := by decide
example : check_6bf7c35e6774_24 "另一机关" "报告" true true (some true) = false := by decide
example : check_6bf7c35e6774_24 "市园林绿化主管部门" "另一环节" true true (some true) = false := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十九条（节选）　经市政设施主管部门同意
经指定机关办理的程序前提
-/
def check_232aed0c9b24_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市政设施主管部门" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_232aed0c9b24_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_232aed0c9b24_19 who act same scope status = true ↔ who = "市政设施主管部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_232aed0c9b24_19, and_assoc]
example : check_232aed0c9b24_19 "市政设施主管部门" "同意" true true (some true) = true := by decide
example : check_232aed0c9b24_19 "市政设施主管部门" "同意" true true (some false) = false := by decide
example : check_232aed0c9b24_19 "市政设施主管部门" "同意" true true none = false := by decide
example : check_232aed0c9b24_19 "另一机关" "同意" true true (some true) = false := by decide
example : check_232aed0c9b24_19 "市政设施主管部门" "另一环节" true true (some true) = false := by decide

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十五条（节选）　经市政设施主管部门同意
经指定机关办理的程序前提
-/
def check_232aed0c9b24_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市政设施主管部门" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_232aed0c9b24_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_232aed0c9b24_35 who act same scope status = true ↔ who = "市政设施主管部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_232aed0c9b24_35, and_assoc]
example : check_232aed0c9b24_35 "市政设施主管部门" "同意" true true (some true) = true := by decide
example : check_232aed0c9b24_35 "市政设施主管部门" "同意" true true (some false) = false := by decide
example : check_232aed0c9b24_35 "市政设施主管部门" "同意" true true none = false := by decide
example : check_232aed0c9b24_35 "另一机关" "同意" true true (some true) = false := by decide
example : check_232aed0c9b24_35 "市政设施主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
