import Std

/- 《上海市数据条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
-/

namespace LocalLaw.«上海市».«本级».«上海市数据条例»

/- 原文
第六十二条　本市促进数据技术与政府管理、服务、运行深度融合，推动数据赋能治理数字化转型，深化政务服务"一网通办"、城市运行"一网统管"建设，推进经济治理、社会治理、城市治理领域重点综合场景应用体系构建，通过治理数字化转型驱动超大城市治理模式创新。
-/

/- 全文。推动数据融合，深化政务一网通办和城市运行一网统管及综合治理场景。 -/
def municipalDigitalGovernance62 (governmentDataIntegration onlinePublicService unifiedCityOperations economicGovernance socialGovernance urbanGovernance : Bool) : Bool := governmentDataIntegration && onlinePublicService && unifiedCityOperations && (economicGovernance || socialGovernance || urbanGovernance)
theorem municipalDigitalGovernance62Positive : municipalDigitalGovernance62 true true true false false true = true := rfl
example : municipalDigitalGovernance62 true true true false false true = true := rfl
example : municipalDigitalGovernance62 true false true false false true = false := rfl

/- 原文
第七十六条　本市与长三角区域其他省共同促进数字认证体系、电子证照等的跨区域互认互通，支撑政务服务和城市运行管理跨区域协同。
-/

/- 全文。与长三角其他省促进数字认证、电子证照跨区域互认互通。 -/
def deltaCredentialsRecognition76 (otherYangtzeDeltaProvince digitalAuthentication electronicCredential crossRegionalRecognition interoperable : Bool) : Bool := otherYangtzeDeltaProvince && (digitalAuthentication || electronicCredential) && crossRegionalRecognition && interoperable
theorem deltaCredentialsRecognition76Positive : deltaCredentialsRecognition76 true false true true true = true := rfl
example : deltaCredentialsRecognition76 true false true true true = true := rfl
example : deltaCredentialsRecognition76 true false true true false = false := rfl

/- 原文
第八十三条　本市按照国家统一部署，建立健全集中统一的数据安全风险评估、报告、信息共享、监测预警机制，加强本地区数据安全风险信息的获取、分析、研判、预警工作。
-/

/- 行政监管机制。按国家统一部署建立数据安全风险评估、报告、共享及监测预警机制。 -/
def dataRiskGovernance83 (nationalDeployment centralizedMechanism riskAssessment reporting informationSharing monitoringAndWarnings : Bool) : Bool := nationalDeployment && centralizedMechanism && riskAssessment && reporting && informationSharing && monitoringAndWarnings
theorem dataRiskGovernance83Positive : dataRiskGovernance83 true true true true true true = true := rfl
example : dataRiskGovernance83 true true true true true true = true := rfl
example : dataRiskGovernance83 true true true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市数据条例»
