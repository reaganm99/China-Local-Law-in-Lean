import Std

/- 《新疆维吾尔自治区统计管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 1997-11-09
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区统计管理条例»

/- 原文
第五条　从事统计工作的统计人员应当取得国家统一规定的统计专业技术任职
资格；未取得
任职资格的，经所在地人民政府统计机构考核合格，并取得统计人员岗位证书后，方可从事
统计工作。
统计机构应当加强对统计人员的统计法律、统计业务培训。
-/

/- 第一款。统计专业技术任职资格与替代条件 -/
def mayDoStatistics (qualified assessed certified : Bool) : Bool :=
  qualified || (assessed && certified)

theorem unqualifiedNeedsAssessmentAndCertificate (assessed certified : Bool) :
    mayDoStatistics false assessed certified = true ↔
      assessed = true ∧ certified = true := by
  cases assessed <;> cases certified <;> simp [mayDoStatistics]

example : mayDoStatistics false true true = true := by decide
example : mayDoStatistics false true false = false := by decide
example : mayDoStatistics true false false = true := by decide

/- 原文
第十一条　自治区人民政府统计机构依照国家规定，定期公布统计资料。
县级以上人民政府及其各部门、各单位公布统计资料，应当由其统计机构或者统计负责人核
定，并依照国家规定的程序报请审批。
县级以上人民政府的统计资料应当以本级统计机构提供的统计资料为准。
-/

/- 第二款。县级以上人民政府及其部门、单位公布统计资料前的核定与报批 -/
def releaseProcedureComplete (verifiedByOffice verifiedByOfficer submitted : Bool) :
    Bool :=
  (verifiedByOffice || verifiedByOfficer) && submitted

theorem releaseRequiresVerificationAndSubmission
    (verifiedByOffice verifiedByOfficer submitted : Bool) :
    releaseProcedureComplete verifiedByOffice verifiedByOfficer submitted = true ↔
      (verifiedByOffice = true ∨ verifiedByOfficer = true) ∧ submitted = true := by
  cases verifiedByOffice <;> cases verifiedByOfficer <;> cases submitted <;>
    simp [releaseProcedureComplete]

example : releaseProcedureComplete false true true = true := by decide
example : releaseProcedureComplete true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区统计管理条例»
