import Std

/- 《浙江省社会养老服务促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
-/

namespace LocalLaw.«浙江省».«本级».«浙江省社会养老服务促进条例»

/- 原文
第七条　乡镇人民政府、街道办事处负责本区域内的社会养老服务工作。
乡（镇）、街道的养老服务中心应当配备专门的工作人员，指导村民委员会、居民委员会和其他社会组织开展居家养老服务，协助做好社会养老服务监督管理等工作。
-/

/- 乡镇、街道养老服务中心的要求。对乡镇或街道养老服务中心，要求配备专门工作人员、指导居家养老服务并协助监督管理。 -/
def meetsTownshipCenterDuties (isTownshipOrSubdistrictCenter dedicatedStaff
    guidesHomeCare assistsOversight : Bool) : Bool :=
  !isTownshipOrSubdistrictCenter || (dedicatedStaff && guidesHomeCare && assistsOversight)

theorem dedicatedStaffStillRequired (guides assists : Bool) :
    meetsTownshipCenterDuties true false guides assists = false := by
  simp [meetsTownshipCenterDuties]

example : meetsTownshipCenterDuties true true true true = true := by decide
example : meetsTownshipCenterDuties true true false true = false := by decide

/- 原文
第四十七条　民政部门负责养老机构的指导、监督和管理，其他有关部门依据职责分工对养老机构实施监督。
民政部门应当建立养老机构的养老服务质量评估制度，定期组织有关方面专家或者委托第三方专业机构，对养老机构的人员配备、设施设备条件、管理水平、服务质量、服务对象满意度、社会信誉等进行综合评估，将评估结果向社会公布，并根据评估结果对养老机构实行分类管理。
-/

/- 养老服务质量评估与结果处理。民政部门定期组织专家或委托第三方专业机构开展综合评估，向社会公布结果，并据此分类管理。 -/
def meetsQualityReviewDuties (periodicComprehensiveReview experts commissionedProfessionals
    publishesResults classifiesByResults : Bool) : Bool :=
  periodicComprehensiveReview && (experts || commissionedProfessionals) &&
    publishesResults && classifiesByResults

theorem thirdPartyReviewDoesNotReplacePublication (classifies : Bool) :
    meetsQualityReviewDuties true false true false classifies = false := by
  simp [meetsQualityReviewDuties]

example : meetsQualityReviewDuties true false true true true = true := by decide
example : meetsQualityReviewDuties true false false true true = false := by decide
example : meetsQualityReviewDuties true true false true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省社会养老服务促进条例»
