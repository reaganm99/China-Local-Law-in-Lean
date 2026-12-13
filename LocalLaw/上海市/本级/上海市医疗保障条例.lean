import Std

/- 《上海市医疗保障条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
-/

namespace LocalLaw.«上海市».«本级».«上海市医疗保障条例»

/- 原文
第七条　工会、残疾人联合会、红十字会等群团组织，按照各自职责或者章程，发挥各自优势，协同做好医疗保障相关工作。
-/

/- 全文。群团组织依职责或者章程开展医保协作。 -/
def medicalSupportCollaboration7 (massOrganization withinRoleOrCharter medicalCoverageWork : Bool) : Bool := massOrganization && withinRoleOrCharter && medicalCoverageWork
theorem medicalSupportCollaboration7Positive : medicalSupportCollaboration7 true true true = true := rfl
example : medicalSupportCollaboration7 true true true = true := rfl
example : medicalSupportCollaboration7 true false true = false := rfl

/- 原文
第四十条　本市在维护数据安全、保护个人信息和商业秘密前提下，依托医保大数据创新实验室平台等建立医疗机构、医疗保障部门与商业保险公司、医药企业间的数据合作利用机制，强化数据在创新药品研发、临床诊疗、商业健康保险产品开发等场景中的应用。
本市支持将创新性强、疗效确切、临床急需的创新药品和医疗器械纳入商业健康保险支付范围。
-/

/- 第一款行政条件。医保数据合作须维护数据安全及保护个人信息、商业秘密。 -/
def medicalDataCooperation40 (dataSecurity personalInformationProtection tradeSecretProtection authorizedDataCooperation : Bool) : Bool := dataSecurity && personalInformationProtection && tradeSecretProtection && authorizedDataCooperation
theorem medicalDataCooperation40Positive : medicalDataCooperation40 true true true true = true := rfl
example : medicalDataCooperation40 true true true true = true := rfl
example : medicalDataCooperation40 true false true true = false := rfl

/- 原文
第五十四条　医疗保障部门可以运用医疗保障智能监控和大数据分析手段，依托城市运行“一网统管”等平台，建立涵盖事前、事中、事后全流程的医疗保障智能监控体系，提升线索发现、调查取证、违规处理、结果应用等环节的监督管理效能。
-/

/- 行政权限。医保部门可依托市运行平台建立事前、事中、事后监督体系。 -/
def medicalOversightAuthority54 (medicalSecurityDepartment authorizedPlatform before during after : Bool) : Bool := medicalSecurityDepartment && authorizedPlatform && (before || during || after)
theorem medicalOversightAuthority54Positive : medicalOversightAuthority54 true true false true false = true := rfl
example : medicalOversightAuthority54 true true false true false = true := rfl
example : medicalOversightAuthority54 false true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市医疗保障条例»
