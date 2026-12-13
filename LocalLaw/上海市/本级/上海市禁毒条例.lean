import Std

/- 《上海市禁毒条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
-/

namespace LocalLaw.«上海市».«本级».«上海市禁毒条例»

/- 原文
第三条　禁毒工作贯彻预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行政府统一领导，有关部门各负其责，社会广泛参与的工作机制。
-/

/- 工作机制。禁毒工作实行政府统一领导、部门各负其责、社会广泛参与。 -/
def meetsGovernanceStructure3 (governmentLeadership departmentalResponsibility broadParticipation : Bool) : Bool :=
  governmentLeadership && departmentalResponsibility && broadParticipation

theorem meetsGovernanceStructure3Positive : meetsGovernanceStructure3 true true true = true := rfl
example : meetsGovernanceStructure3 true true true = true := rfl
example : meetsGovernanceStructure3 true true false = false := rfl

/- 原文
第十六条　本市鼓励村民委员会、居民委员会开展公益性的禁毒宣传活动，在村规民约、居民公约中明确禁毒要求，教育和引导村民、居民自觉远离毒品，增强抵制和防范毒品的意识。
-/

/- 鼓励主体和活动。本市鼓励村民委员会、居民委员会开展公益性禁毒宣传。 -/
def coveredOutreach16 (villageCommittee residentsCommittee publicInterest antiDrugMessaging : Bool) : Bool :=
  (villageCommittee || residentsCommittee) && publicInterest && antiDrugMessaging

theorem coveredOutreach16Positive : coveredOutreach16 false true true true = true := rfl
example : coveredOutreach16 false true true true = true := rfl
example : coveredOutreach16 false true false true = false := rfl

/- 原文
第十八条　公安、药品监督管理、应急管理、商务、经济信息化、市场监督管理、卫生健康、海关等部门应当加强易制毒化学品的监督管理，建立易制毒化学品信息共享、流向追溯、责任倒查等制度。
生产、经营、购买、运输和进口、出口易制毒化学品的单位，应当严格执行国家有关许可、备案等规定，并建立和落实单位内部管理制度。申请生产国家规定的第一类中的药品类易制毒化学品的企业，应当在仓储场所等重点区域设置电视监控设施以及与公安机关联网的报警装置。
-/

/- 第一款制度义务及第二款前句。相关单位在法定活动范围内须执行国家许可或备案规定，建立并落实内部管理制度。所列主管部门承担信息共享、流向追溯、责任倒查等制度建设职责。 -/
def regulatedUnitComplies18 (coveredActivity licensingAndFiling systemEstablished systemImplemented : Bool) : Bool :=
  coveredActivity && licensingAndFiling && systemEstablished && systemImplemented

theorem regulatedUnitComplies18Positive : regulatedUnitComplies18 true true true true = true := rfl
example : regulatedUnitComplies18 true true true true = true := rfl
example : regulatedUnitComplies18 true true true false = false := rfl
def oversightSystems18 (listedAuthority shared traceable accountable : Bool) : Bool :=
  listedAuthority && shared && traceable && accountable
example : oversightSystems18 true true true true = true := rfl
example : oversightSystems18 true false true true = false := rfl

/- 原文
第二十七条　娱乐场所和旅馆、酒吧、互联网上网服务营业场所、洗浴、会所等场所应当建立和落实内部管理制度，加强日常巡查，防止场所内发生毒品违法犯罪行为。发现场所内有毒品违法行为的，应当向公安机关报告。
对前款所列场所，相关主管部门应当加强监督管理，公安机关应当加强禁毒检查，及时发现和查处毒品违法犯罪行为。
-/

/- 报告和主管部门职责。所列场所发现毒品违法行为时向公安机关报告。相关主管部门对所列场所加强监督管理。 -/
def mustReportVenueViolation27 (listedVenue violationDiscovered : Bool) : Bool :=
  listedVenue && violationDiscovered

theorem mustReportVenueViolation27Positive : mustReportVenueViolation27 true true = true := rfl
example : mustReportVenueViolation27 true true = true := rfl
example : mustReportVenueViolation27 true false = false := rfl
def mustSuperviseVenue27 (relevantAuthority listedVenue : Bool) : Bool :=
  relevantAuthority && listedVenue
example : mustSuperviseVenue27 true true = true := rfl
example : mustSuperviseVenue27 true false = false := rfl

/- 原文
第三十条　住宅、厂房等房屋的出租人、管理人、物业服务企业发现出租房屋内有制造、贩卖、吸食毒品等违法活动的，应当向公安机关报告。
-/

/- 全文。出租人、管理人或者物业服务企业发现出租房屋内有法定违法活动时应向公安机关报告。 -/
def mustReportRentalActivity30 (landlord manager propertyService rentalPremises discoveredIllegalActivity : Bool) : Bool :=
  (landlord || manager || propertyService) && rentalPremises && discoveredIllegalActivity

theorem mustReportRentalActivity30Positive : mustReportRentalActivity30 false true false true true = true := rfl
example : mustReportRentalActivity30 false true false true true = true := rfl
example : mustReportRentalActivity30 false true false false true = false := rfl

/- 原文
第三十五条　吸毒成瘾人员申请参加戒毒药物维持治疗，应当符合国家和本市规定的条件。
吸毒成瘾人员申请参加戒毒药物维持治疗的，应当向现居住地或者户籍所在地的戒毒药物维持治疗机构提出；现居住地或者户籍所在地未设立戒毒药物维持治疗机构的，可以向其他戒毒药物维持治疗机构提出。
戒毒药物维持治疗期间，戒毒人员应当遵守治疗制度，自觉接受吸毒检测和其他相关医学检测，不得干扰医疗机构正常的诊疗和管理秩序。
-/

/- 第一、二款申请资格与受理地点。申请人应符合国家和本市规定，可向现居住地或者户籍所在地机构申请。法定地点未设机构时可向其他机构申请。 -/
def mayApplyToInstitution35 (drugDependent nationalConditions cityConditions localDestination localInstitutionAbsent : Bool) : Bool :=
  drugDependent && nationalConditions && cityConditions && (localDestination || localInstitutionAbsent)

theorem mayApplyToInstitution35Positive : mayApplyToInstitution35 true true true false true = true := rfl
example : mayApplyToInstitution35 true true true false true = true := rfl
example : mayApplyToInstitution35 true true true false false = false := rfl

/- 原文
第四十六条　各级人民政府通过委托或者购买服务等方式，引导、培育、扶持社会组织和社会工作者开展禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
-/

/- 全文。各级政府通过委托、购买服务等方式扶持社会组织和社会工作者开展禁毒专业服务。 -/
def coveredSupport46 (government socialOrganization socialWorker professionalAntiDrugService : Bool) : Bool :=
  government && (socialOrganization || socialWorker) && professionalAntiDrugService

theorem coveredSupport46Positive : coveredSupport46 true false true true = true := rfl
example : coveredSupport46 true false true true = true := rfl
example : coveredSupport46 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市禁毒条例»
