import Std

/- 《龙岩市海绵城市条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市海绵城市条例»

/- 原文
第二条　本条例适用于本市城市规划区内和县人民政府所在地的镇（街道）规划区内海绵城市的规划建设、运行维护和监督管理等活动。
-/

/- 适用的规划区域。适用于本市城市规划区和县政府所在地镇（街道）规划区内的相关活动。 -/
def spongeTerritorialScope (urbanPlanningArea countySeatPlanningArea coveredActivity : Bool) : Bool := (urbanPlanningArea || countySeatPlanningArea) && coveredActivity

theorem spongeTerritorialScopePasses : spongeTerritorialScope false true true = true := by decide

example : spongeTerritorialScope false true true = true := by decide
example : spongeTerritorialScope false false true = false := by decide

/- 原文
第二十二条　海绵城市设施运行维护单位应当履行下列维护管理责任：
（一）建立健全海绵城市设施运行维护管理制度和操作规程；
（二）配备相应的维护人员，做好人员培训；
（三）对海绵城市设施进行登记，对隐蔽建设和存在安全风险的设施进行标识；
（四）开展日常监测、巡查、养护和维修，保障设施正常运行；
（五）法律、法规和国家、省、市有关海绵城市维护管理规定的其他责任。
-/

/- 设施登记标识。运维单位登记设施，并标识隐蔽设施和存在安全风险的设施。 -/
def spongeRegistration (registered concealed presentsRisk marked : Bool) : Bool := registered && (!(concealed || presentsRisk) || marked)

theorem spongeRegistrationPasses : spongeRegistration true true false true = true := by decide

example : spongeRegistration true true false true = true := by decide
example : spongeRegistration true false true false = false := by decide

/- 原文
第二十三条　任何单位和个人不得侵占、毁坏、擅自挖掘、拆除、改动海绵城市设施，不得向海绵城市设施倾倒、堆放、丢弃、遗撒固体废物，不得向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣。
因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当报经城市管理主管部门或者其他有管理权限的行政管理部门同意，依法办理相关手续，并承担包括恢复、改建和采取临时措施在内的全部费用。
-/

/- 确需变动设施时的审批与费用。建设单位应取得有权部门同意、依法办理手续并承担全部费用。 -/
def spongeAlterationProcedure (necessary competentApproval proceduresCompleted allCostsAssumed : Bool) : Bool := necessary && competentApproval && proceduresCompleted && allCostsAssumed

theorem spongeAlterationProcedurePasses : spongeAlterationProcedure true true true true = true := by decide

example : spongeAlterationProcedure true true true true = true := by decide
example : spongeAlterationProcedure true true true false = false := by decide

/- 原文
第二十四条　市、县（市、区）人民政府应当加强对海绵城市建设与管理工作的支持和保障：
（一）统筹安排海绵城市建设资金和海绵城市设施运行维护费用，建立多元化海绵城市建设投融资机制，并将相关建设管理资金纳入本级财政年度预算；
（二）加强专业人才队伍建设；
（三）完善产业扶持政策，促进海绵城市建设相关产业的发展壮大；
（四）鼓励和支持海绵城市建设的科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品；
（五）广泛开展海绵城市建设的科普宣传，引导和鼓励社会公众参与海绵城市建设。
-/

/- 政府资金保障。相关建设管理资金纳入本级财政年度预算。 -/
def spongeBudgetDuty (cityOrCountyGovernment relatedFunds annualBudgetInclusion : Bool) : Bool := !(cityOrCountyGovernment && relatedFunds) || annualBudgetInclusion

theorem spongeBudgetDutyPasses : spongeBudgetDuty true true true = true := by decide

example : spongeBudgetDuty true true true = true := by decide
example : spongeBudgetDuty true true false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市海绵城市条例»
