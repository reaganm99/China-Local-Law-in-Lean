import Std

/- 《贵港市文明行为促进规定》
贵港市人民代表大会常务委员会 · 索引公布日 2024-04-16，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«贵港市文明行为促进规定»

/- 原文
第九条　推动爱国主义教育融入国民教育和精神文明建设全过程，以中共广西省第一次代表大会旧址、广西贵港市黄大年科学家精神教育基地等为阵地，传承红色基因，弘扬爱国主义精神。
利用图书馆、博物馆、文化馆等公共文化设施，开展文明行为宣传引导活动，培养公民的文明意识和文明行为习惯。
-/

/- 文明行为宣传引导的公共文化设施。图书馆、博物馆、文化馆均可作为开展相关活动的公共文化设施 -/
inductive EducationVenue where
  | library | museum | culturalCenter | otherPublicCulturalFacility | other

def civicVenue : EducationVenue → Bool
  | .library | .museum | .culturalCenter | .otherPublicCulturalFacility => true
  | .other => false

theorem listedFacilitiesQualify :
    civicVenue .library = true ∧ civicVenue .museum = true ∧
      civicVenue .culturalCenter = true := by decide

example : civicVenue .otherPublicCulturalFacility = true := by decide
example : civicVenue .other = false := by decide

/- 原文
第十三条　任何单位和个人有权对不文明行为进行劝阻、制止，并可以向政务服务热线或者有关部门投诉、举报，接到投诉、举报的部门应当及时处理。
-/

/- 接到投诉或举报的部门处理义务。部门接到不文明行为投诉或者举报即应及时处理 -/
def complaintHandlingRequired (receivedComplaint receivedReport : Bool) : Bool :=
  receivedComplaint || receivedReport

theorem reportAloneRequiresHandling :
    complaintHandlingRequired false true = true := by decide

example : complaintHandlingRequired true false = true := by decide
example : complaintHandlingRequired false false = false := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«贵港市文明行为促进规定»
