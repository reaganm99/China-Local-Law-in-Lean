import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第四条（节选）　市人大常委会选举
机关与会议行为对应
-/
def check_35651e14deb9_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "选举" && sameMatter && scope && onRecord == some true
theorem rule_35651e14deb9_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_35651e14deb9_4 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "选举" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_35651e14deb9_4, and_assoc]
example : check_35651e14deb9_4 "市人大常委会" "选举" true true (some true) = true := by decide
example : check_35651e14deb9_4 "市人大常委会" "选举" true true (some false) = false := by decide
example : check_35651e14deb9_4 "市人大常委会" "选举" true true none = false := by decide
example : check_35651e14deb9_4 "另一机关" "选举" true true (some true) = false := by decide
example : check_35651e14deb9_4 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第三十一条（节选）　市人大常委会依法决定
机关与会议行为对应
-/
def check_35651e14deb9_31 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "依法决定" && sameMatter && scope && onRecord == some true
theorem rule_35651e14deb9_31 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_35651e14deb9_31 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "依法决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_35651e14deb9_31, and_assoc]
example : check_35651e14deb9_31 "市人大常委会" "依法决定" true true (some true) = true := by decide
example : check_35651e14deb9_31 "市人大常委会" "依法决定" true true (some false) = false := by decide
example : check_35651e14deb9_31 "市人大常委会" "依法决定" true true none = false := by decide
example : check_35651e14deb9_31 "另一机关" "依法决定" true true (some true) = false := by decide
example : check_35651e14deb9_31 "市人大常委会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
