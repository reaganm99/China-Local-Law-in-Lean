import Std

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
西双版纳傣族自治州人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法»

/- 原文
第五条　自治州、县（市）人民政府应当加强病媒生物预防控制工作领导，组织制定病媒生物预防控制规划，加强环境卫生综合治理和基础设施建设，将病媒生物预防控制工作经费列入本级财政预算。
-/

/- 自治州和县（市）财政预算。自治州及县（市）人民政府应将本级相关工作经费列入本级财政预算。 -/
def bothBudgetsIncludeFunds (prefectureIncluded countyIncluded : Bool) : Bool :=
  prefectureIncluded && countyIncluded

theorem eachGovernmentIncludesFundsInOwnBudget (prefectureIncluded countyIncluded : Bool) :
    bothBudgetsIncludeFunds prefectureIncluded countyIncluded = true ↔
      prefectureIncluded = true ∧ countyIncluded = true := by
  cases prefectureIncluded <;> cases countyIncluded <;> decide

example : bothBudgetsIncludeFunds true true = true := by decide
example : bothBudgetsIncludeFunds true false = false := by decide

/- 原文
第二十条　任何单位和个人有权投诉、举报影响病媒生物预防控制的行为。
县（市）爱卫会应当建立病媒生物预防控制投诉举报制度，设立公布举报信箱、投诉电话，依法核实、处理举报投诉，并以适当形式及时答复处理情况。
-/

/- 县（市）投诉举报的行政处理。县（市）爱卫会应建立制度，设立公布举报信箱和投诉电话，依法核实、处理并及时以适当形式答复。 -/
def complaintProcedureSatisfied
    (system mailbox phone verified handled replied : Bool) : Bool :=
  system && mailbox && phone && verified && handled && replied

theorem completedHandlingRequiresTimelyReply (replied : Bool) :
    complaintProcedureSatisfied true true true true true replied = true ↔
      replied = true := by
  cases replied <;> decide

example : complaintProcedureSatisfied true true true true true true = true := by decide
example : complaintProcedureSatisfied true true true true true false = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法»


/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
西双版纳傣族自治州人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法».Extra3

/- 原文
第三条　本办法所称的病媒生物，是指能够将病原体从人或者其他动物传播给人的生物，包括蚊、蝇、蟑螂、鼠以及省级以上爱国卫生运动委员会（以下简称爱卫会）规定的其它病媒生物。
-/

/- 病媒生物法定范围。具备条示传播条件的列明动物及省级以上爱卫会规定的其他类别属于病媒生物 -/
def vectorLegalDefinition (meetsStatutoryTransmissionCriterion listedAnimalCategory recognizedByProvincialOrHigherCommittee : Bool) : Bool :=
  meetsStatutoryTransmissionCriterion && (listedAnimalCategory || recognizedByProvincialOrHigherCommittee)

theorem vectorLegalDefinitionBoundary :
    vectorLegalDefinition true true true = true ∧ vectorLegalDefinition false true true = false := by decide

example : vectorLegalDefinition true true true = true := by decide
example : vectorLegalDefinition false true true = false := by decide

/- 原文
第八条　开展病媒生物预防控制活动，应当采取下列措施：
（一）及时清除易孳生病媒生物的积水、垃圾、堆积杂物等，保持室内外环境卫生整洁；
（二）设置和完善垃圾屋、防蝇门、防蝇窗、防鼠门、防鼠网、防蚊闸板等基础设施；
（三）对管道、垃圾储运设施、存水处、厕所等病媒生物易孳生地，采取定期冲洗、消杀、平整、疏通等措施；
（四）实行垃圾袋装化和垃圾收集运输封闭化，并做到日产日清；
（五）采取涂墙抹缝等措施防止蟑螂藏匿孳生；
（六）及时妥善处理病媒生物的尸体；
（七）控制病媒生物密度的其他措施。
-/

/- 防控活动的垃圾卫生职责。开展防控活动时应及时清除积水垃圾等，保持卫生，做到垃圾日产日清 -/
def vectorPreventionWasteSanitation (vectorPreventionActivity removesAccumulatedWaste dailyWasteClearance : Bool) : Bool :=
  vectorPreventionActivity && removesAccumulatedWaste && dailyWasteClearance

theorem vectorPreventionWasteSanitationBoundary :
    vectorPreventionWasteSanitation true true true = true ∧ vectorPreventionWasteSanitation true true false = false := by decide

example : vectorPreventionWasteSanitation true true true = true := by decide
example : vectorPreventionWasteSanitation true true false = false := by decide

/- 原文
第十条　医院、学校、景区、夜市、商场、酒店、文化馆、图书馆、机场、车站、码头、公共交通工具等人员密集场所，食品生产经营场所、建筑工地、农贸市场、废品收购场所、垃圾中转站、垃圾处理场、粮库、定点屠宰场等易孳生病媒生物的场所，以及文物保护单位等需要重点保护的场所，除遵守第九条规定外，还应当指定专人负责，设置病媒生物防范和消杀设施，完善各项工作记录。
-/

/- 重点场所专人和记录义务。人员密集、易孳生及重点保护场所除遵守第九条外，指定专人并完善工作记录 -/
def listedVenueRecordkeeping (crowdedVenue vectorProneVenue speciallyProtectedVenue articleNineCompliant dedicatedPerson completeRecords : Bool) : Bool :=
  (crowdedVenue || vectorProneVenue || speciallyProtectedVenue) && articleNineCompliant && dedicatedPerson && completeRecords

theorem listedVenueRecordkeepingBoundary :
    listedVenueRecordkeeping true true true true true true = true ∧ listedVenueRecordkeeping true true true true true false = false := by decide

example : listedVenueRecordkeeping true true true true true true = true := by decide
example : listedVenueRecordkeeping true true true true true false = false := by decide

/- 原文
第二十一条　违反本办法规定的行为，依照有关法律、法规的规定予以处罚。
-/

/- 处罚适用依据。违反办法规定的行为依有关法律法规处罚 -/
def vectorRegulationPenaltyReferral (violatesThisMeasure statutoryPenaltyBasis : Bool) : Bool :=
  violatesThisMeasure && statutoryPenaltyBasis

theorem vectorRegulationPenaltyReferralBoundary :
    vectorRegulationPenaltyReferral true true = true ∧ vectorRegulationPenaltyReferral true false = false := by decide

example : vectorRegulationPenaltyReferral true true = true := by decide
example : vectorRegulationPenaltyReferral true false = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法».Extra3
