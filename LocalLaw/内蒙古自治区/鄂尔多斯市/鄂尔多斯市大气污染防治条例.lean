import Std

/- 《鄂尔多斯市大气污染防治条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例»

/- 原文
第十三条　市人民政府生态环境主管部门在收到建设项目生态环境影响报告书后，除国家规定不予公开的情形外，应当全文公开；发现建设项目未充分征求公众意见的，应当责成建设单位征求公众意见。
-/

/- 报告书公开与公众意见。收到报告书后分别判断公开例外和征求意见是否充分 -/
def discloseReport (received withheld : Bool) : Bool :=
  received && !withheld

def orderConsultation (received foundInsufficient : Bool) : Bool :=
  received && foundInsufficient

theorem exceptionDoesNotRemoveConsultationOrder (withheld : Bool) :
    orderConsultation true true = true ∧ discloseReport true withheld = !withheld := by
  cases withheld <;> decide

example : discloseReport true false = true := by decide
example : discloseReport true true = false := by decide
example : orderConsultation true false = false := by decide
example : orderConsultation true true = true := by decide

/- 原文
第四十六条　市、旗区人民政府应当采取下列措施加强散煤污染治理：
（一）推广使用太阳能、风能、电能、生物能、天然气等清洁能源；
（二）推广使用洁净型煤、优质煤炭，限制销售、使用高灰分、高硫分散煤；
（三）推广使用清洁燃烧炉具，淘汰低效直燃式高污染炉具；
（四）法律、法规规定的其他措施。
-/

/- 散煤销售和使用限制。市、旗区人民政府对高灰分或高硫分散煤限制销售和使用 -/
def restrictSaleAndUse (looseCoal highAsh highSulfur : Bool) : Bool :=
  looseCoal && (highAsh || highSulfur)

theorem eitherPollutionAttributeRequiresRestriction (ash sulfur : Bool) :
    restrictSaleAndUse true ash sulfur = true ↔ ash = true ∨ sulfur = true := by
  cases ash <;> cases sulfur <;> decide

example : restrictSaleAndUse true false true = true := by decide
example : restrictSaleAndUse true false false = false := by decide
example : restrictSaleAndUse false true true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例»


/- 《鄂尔多斯市大气污染防治条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例».Extra12

/- 原文
第十二条　对未完成年度大气污染物排放总量控制指标或者未完成生态环境质量目标的旗区，依法暂停审批该旗区新增重点大气污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
-/

/- 环评审批暂停。旗区未完成年度控排指标或生态环境质量目标时，依法暂停审批该旗区新增重点排放总量项目的环评书或表。 -/
def suspendsImpactAssessmentApproval (missedAnnualCap missedQualityTarget inAffectedDistrict addsKeyEmissions isImpactReportOrForm : Bool) : Bool :=
  (missedAnnualCap || missedQualityTarget) && inAffectedDistrict && addsKeyEmissions && isImpactReportOrForm

theorem suspendsImpactAssessmentApproval_on_satisfied_conditions : suspendsImpactAssessmentApproval false true true true true = true := by decide

example : suspendsImpactAssessmentApproval false true true true true = true := by decide
example : suspendsImpactAssessmentApproval true false true false true = false := by decide

/- 原文
第五十一条　本市与呼和浩特市、包头市、乌兰察布市共同推动呼包鄂乌区域大气污染防治科研合作，组织开展区域大气污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动大气污染防治技术成果共享，加强技术交流和联合培训，提高区域大气污染防治水平。
-/

/- 区域科研协作。鄂尔多斯与呼和浩特、包头、乌兰察布推动联合研究、成果共享、技术交流和联合培训。 -/
def meetsRegionalResearchCooperation (jointResearch resultsSharing technicalExchange jointTraining : Bool) : Bool :=
  jointResearch && resultsSharing && technicalExchange && jointTraining

theorem meetsRegionalResearchCooperation_requires_jointResearch (resultsSharing technicalExchange jointTraining : Bool) : meetsRegionalResearchCooperation false resultsSharing technicalExchange jointTraining = false := by
  rfl

example : meetsRegionalResearchCooperation true true true true = true := by decide
example : meetsRegionalResearchCooperation false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市大气污染防治条例».Extra12
