import Std

/- 《保定市中小学校幼儿园规划建设条例》
保定市人民代表大会常务委员会 · 索引公布日 2019-04-02，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
-/

namespace LocalLaw.«河北省».«保定市».«保定市中小学校幼儿园规划建设条例»

/- 原文
第五条　任何单位和个人有权对违反本条例规定的行为进行投诉和举报，教育、自然资源和规划、住房和城乡建设等有关部门应当及时受理，依法调查，并将调查处理结果告知当事人。
接受投诉和举报的部门应当对当事人的相关信息予以保密，保护当事人的合法权益。
-/

/- 投诉举报受理及保护。接到针对违反条例规定行为的投诉或举报，有关部门应及时受理、依法调查、告知调查处理结果并对当事人相关信息保密，保护其合法权益 -/
def complaintCompliance
    (received concernsViolation timely acceptedLawfulInvestigation notified confidential rightsProtected : Bool) : Bool :=
  !(received && concernsViolation) ||
    (timely && acceptedLawfulInvestigation && notified && confidential && rightsProtected)

theorem complaintCompliance_requiresConfidentiality
    (timely investigated notified rightsProtected : Bool) :
    complaintCompliance true true timely investigated notified false rightsProtected = false := by
  simp [complaintCompliance]

example : complaintCompliance true true true true true true true = true := by decide
example : complaintCompliance true true true true false true true = false := by decide

/- 原文
第三十四条　配套建设中小学校、幼儿园的居民住宅项目联合竣工验收时，配套建设的中小学校、幼儿园不符合规划条件、设计方案、相关标准和规范要求的，有关部门应当分别提出书面整改意见，限期整改，整改达标后，再办理竣工验收手续。
-/

/- 配套学校幼儿园的联合竣工验收。配建学校或幼儿园不符合验收所列要求时，有关部门分别提出书面整改意见并限期整改，达到整改标准后再办理手续 -/
def acceptanceCanProceed
    (jointAcceptanceWithSchoolOrKindergarten meetsRequirements writtenOpinions
      rectificationDeadline rectifiedToStandard : Bool) : Bool :=
  !jointAcceptanceWithSchoolOrKindergarten || meetsRequirements ||
    (writtenOpinions && rectificationDeadline && rectifiedToStandard)

theorem acceptance_requiresRectification (writtenOpinions rectificationDeadline : Bool) :
    acceptanceCanProceed true false writtenOpinions rectificationDeadline false = false := by
  simp [acceptanceCanProceed]

example : acceptanceCanProceed true false true true true = true := by decide
example : acceptanceCanProceed true false false true true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市中小学校幼儿园规划建设条例»
