import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十五条（节选）　向主任会议报告
向特定机关报告或申请
-/
def check_d204bd00ac2f_45 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_d204bd00ac2f_45 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d204bd00ac2f_45 who act same scope status = true ↔ who = "主任会议" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d204bd00ac2f_45, and_assoc]
example : check_d204bd00ac2f_45 "主任会议" "报告" true true (some true) = true := by decide
example : check_d204bd00ac2f_45 "主任会议" "报告" true true (some false) = false := by decide
example : check_d204bd00ac2f_45 "主任会议" "报告" true true none = false := by decide
example : check_d204bd00ac2f_45 "另一机关" "报告" true true (some true) = false := by decide
example : check_d204bd00ac2f_45 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第六条（节选）　由市人大常委会讨论决定
明示办理机关与程序步骤
-/
def check_3a216cf20964_6 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "讨论决定" && sameMatter && scope && onRecord == some true
theorem rule_3a216cf20964_6 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3a216cf20964_6 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "讨论决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3a216cf20964_6, and_assoc]
example : check_3a216cf20964_6 "市人大常委会" "讨论决定" true true (some true) = true := by decide
example : check_3a216cf20964_6 "市人大常委会" "讨论决定" true true (some false) = false := by decide
example : check_3a216cf20964_6 "市人大常委会" "讨论决定" true true none = false := by decide
example : check_3a216cf20964_6 "另一机关" "讨论决定" true true (some true) = false := by decide
example : check_3a216cf20964_6 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十三条（节选）　由主任会议决定
明示办理机关与程序步骤
-/
def check_96651660d287_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_96651660d287_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_96651660d287_43 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_96651660d287_43, and_assoc]
example : check_96651660d287_43 "主任会议" "决定" true true (some true) = true := by decide
example : check_96651660d287_43 "主任会议" "决定" true true (some false) = false := by decide
example : check_96651660d287_43 "主任会议" "决定" true true none = false := by decide
example : check_96651660d287_43 "另一机关" "决定" true true (some true) = false := by decide
example : check_96651660d287_43 "主任会议" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
