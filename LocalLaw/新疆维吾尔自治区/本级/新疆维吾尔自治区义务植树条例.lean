import Std

/- 《新疆维吾尔自治区义务植树条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-09-21
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区义务植树条例»

/- 原文
第十一条　义务植树栽植的林木、绿地，由林权所有者承担管护。林权所有者可以采取专业管护、招标承包等方式进行管护，实行责任到人，确保达到规定的保存率。承担管护费用确有困难的，可以向县（市）人民政府绿化委员会办事机构提出申请，经其审核同意后，报同级财政部门给予适当补助。
-/

/- 第二款补助申请程序。林权所有者承担管护费用确有困难时可申请，经县（市）绿化委员会办事机构审核同意后，报同级财政部门给予适当补助。 -/
def maySubmitMaintenanceSubsidy (financialDifficulty filed approved : Bool) : Bool :=
  financialDifficulty && filed && approved

theorem maintenanceSubsidySubmissionRequiresApproval (difficulty filed : Bool) :
    maySubmitMaintenanceSubsidy difficulty filed false = false := by
  simp [maySubmitMaintenanceSubsidy]

example : maySubmitMaintenanceSubsidy true true true = true := by decide
example : maySubmitMaintenanceSubsidy true false true = false := by decide

/- 原文
第十八条　县级以上人民政府绿化委员会对在义务植树活动中成绩显著的单位和个人给予表彰、奖励。未达到年度义务植树考核目标要求的单位和个人，不得申报当年与绿化有关的荣誉称号。
-/

/- 当年绿化荣誉申报限制。单位或个人未达到年度义务植树考核目标要求的，不得申报当年与绿化有关的荣誉称号。 -/
def greeningHonorApplicationBarred (metAnnualTarget currentYear greeningRelated : Bool) : Bool :=
  !metAnnualTarget && currentYear && greeningRelated

theorem unbarredCurrentGreeningHonorRequiresTarget (metAnnualTarget : Bool)
    (unbarred : greeningHonorApplicationBarred metAnnualTarget true true = false) :
    metAnnualTarget = true := by
  cases metAnnualTarget <;> simp_all [greeningHonorApplicationBarred]

example : greeningHonorApplicationBarred false true true = true := by decide
example : greeningHonorApplicationBarred false true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区义务植树条例»
