import Std

/- 《克孜勒苏柯尔克孜自治州乡村环境治理条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2020-12-18，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例»

/- 原文
第七条　任何单位和个人都有义务维护乡村环境治理成果，有权劝阻、举报影响乡村环境治理的行为。
县级以上人民政府有关主管部门应当在本行政区域建立投诉举报制度，设立举报信箱，公布投诉电话和其他联系方式，及时查处影响乡村环境治理的行为。
-/

/- 第二款。将投诉举报机制、举报信箱、联系方式公开及及时查处作为主管部门的并列义务。 -/
def complaintAdministration (system mailbox phone otherContact promptHandling : Bool) : Bool :=
  system && mailbox && phone && otherContact && promptHandling

theorem complaint_phone_required (system mailbox otherContact promptHandling : Bool) :
    complaintAdministration system mailbox false otherContact promptHandling = false := by
  simp [complaintAdministration]

example : complaintAdministration true true true true true = true := by decide
example : complaintAdministration true true true false true = false := by decide

/- 原文
第十一条　县（市）人民政府自然资源主管部门组织编制村庄规划，应当明确乡村环境治理内容，经本级人民政府批准后实施。
-/

/- 村庄规划内容和批准程序。将明确乡村环境治理内容、获本级人民政府批准且批准先于实施作为两项要求。 -/
def villagePlanImplementation
    (environmentContent sameLevelApproval approvalBeforeImplementation : Bool) : Bool :=
  environmentContent && sameLevelApproval && approvalBeforeImplementation

theorem approval_must_precede_implementation (content approved : Bool) :
    villagePlanImplementation content approved false = false := by
  cases content <;> cases approved <;> decide

example : villagePlanImplementation true true true = true := by decide
example : villagePlanImplementation true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州乡村环境治理条例»
