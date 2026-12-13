import Std

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285f08c61e3a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国未成年人保护法》办法»

/- 原文
第十条　博物馆、纪念馆、科技馆、文化馆、体育场（馆）、动物园、公园等场所，应当对学龄前儿童免费开放；对中、小学生凭学生证或者学校证明实行半价优惠或者免费。
-/

/- 所列场所的票价优惠。学龄前儿童免费，中小学生凭任一种法定证明可半价或免费 -/
inductive Visitor where
  | preschool | schoolStudent | other

inductive Admission where
  | free | halfPrice | otherPrice
  deriving DecidableEq

def admissionMeetsDiscount (covered : Bool) (visitor : Visitor)
    (studentCard schoolCertificate : Bool) (price : Admission) : Bool :=
  if !covered then true else
    match visitor with
    | .preschool => decide (price = .free)
    | .schoolStudent =>
      !(studentCard || schoolCertificate) || decide (price = .free ∨ price = .halfPrice)
    | .other => true

theorem documentedStudentDiscount (card certificate : Bool) (price : Admission)
    (proofProvided : (card || certificate) = true) :
    admissionMeetsDiscount true .schoolStudent card certificate price = true ↔
      price = .free ∨ price = .halfPrice := by
  simp [admissionMeetsDiscount, proofProvided]

example : admissionMeetsDiscount true .schoolStudent false true .halfPrice = true := by decide
example : admissionMeetsDiscount true .schoolStudent true false .otherPrice = false := by decide
example : admissionMeetsDiscount true .preschool false false .halfPrice = false := by decide

/- 原文
第十七条　公安机关、人民检察院，应当依法保护未成年人的合法权益不受侵犯。对侵犯未成年人合法权益行为的投诉、举报应当及时处理。
-/

/- 侵犯未成年人合法权益的投诉、举报办理。在公安机关和人民检察院的职责范围内，投诉或举报均触发及时处理要求 -/
def promptHandlingRequired
    (coveredAuthority minorRightsInfringement complaint report : Bool) : Bool :=
  coveredAuthority && minorRightsInfringement && (complaint || report)

theorem complaintOrReportTriggersPromptHandling (complaint report : Bool) :
    promptHandlingRequired true true complaint report = true ↔
      complaint = true ∨ report = true := by
  simp [promptHandlingRequired]

example : promptHandlingRequired true true false true = true := by decide
example : promptHandlingRequired true true true false = true := by decide
example : promptHandlingRequired true false true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国未成年人保护法》办法»
