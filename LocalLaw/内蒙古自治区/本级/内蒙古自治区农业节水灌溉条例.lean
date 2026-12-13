import Std

/- 《内蒙古自治区农业节水灌溉条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-11-26，施行日 2020-11-26
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b19a36435e4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农业节水灌溉条例»

/- 原文
第十二条　新建、改建、扩建的农业灌溉建设项目，在向水行政主管部门报送取水许可申请时，应当提交建设项目水资源论证报告书，不需要编制建设项目水资源论证报告书的，应当提交建设项目水资源论证表。
-/

/- 农业灌溉建设项目取水许可申请。对新建、改建、扩建项目按是否需要编制论证报告书确定提交材料。 -/
inductive IrrigationProjectKind where
  | newBuild | reconstruction | expansion | other

inductive AssessmentDocument where
  | report | form
  deriving DecidableEq

def requiredAssessment (kind : IrrigationProjectKind) (reportRequired : Bool) :
    Option AssessmentDocument :=
  match kind with
  | .other => none
  | .newBuild | .reconstruction | .expansion =>
    some (if reportRequired then .report else .form)

theorem expandedProjectNeedsForm :
    requiredAssessment .expansion false = some .form := rfl

example : requiredAssessment .newBuild true = some .report := by decide
example : requiredAssessment .reconstruction false ≠ some .report := by decide

/- 原文
第三十三条　违反本条例第十八条规定，拒不缴纳或者拖欠水费的，由旗县级以上人民政府水行政主管部门责令其限期缴纳；逾期不缴纳的，自滞纳之日起按日加收滞纳部分千分之二的滞纳金。
-/

/- 水费逾期缴纳。经责令限期缴纳仍逾期不缴的，以千分之一货币单位计量滞纳金。 -/
def surchargeInThousandths (unpaid days : Nat) (missedPaymentDeadline : Bool) : Nat :=
  if missedPaymentDeadline then unpaid * (2 * days) else 0

theorem threeDaySurcharge (unpaid : Nat) :
    surchargeInThousandths unpaid 3 true = unpaid * 6 := rfl

example : surchargeInThousandths 1000 3 true = 6000 := by decide
example : surchargeInThousandths 1000 3 false = 0 := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农业节水灌溉条例»
