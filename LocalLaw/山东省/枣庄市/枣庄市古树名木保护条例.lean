import Std

/- 《枣庄市古树名木保护条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2019-02-15，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市古树名木保护条例»

/- 原文
第三条　古树名木保护实行属地管理、分级保护，坚持政府主导与社会参与相结合的原则。
-/

/- 政府主导与社会参与相结合。保护机制同时体现政府主导和社会参与。 -/
def combinedProtection (governmentLed publicParticipation : Bool) : Bool := governmentLed && publicParticipation

theorem participationIsRequired  : combinedProtection true false = false := by rfl

example : combinedProtection true true = true := by decide
example : combinedProtection false true = false := by decide

/- 原文
第十二条　区（市）古树名木主管部门按照下列规定，确定古树名木的养护单位或者个人（以下统称养护人）：
（一）在机关、团体、学校、部队、企业、事业单位等用地范围内的古树名木，所在单位为养护人；
（二）在铁路、公路、河流堤坝和水库湖渠用地范围内的古树名木，铁路、公路和水利设施的管理单位为养护人；
（三）在自然保护区、风景名胜区、森林公园、湿地公园、地质公园、林场用地范围内的古树名木，该园区的管理单位为养护人；
（四）在文物保护单位、宗教活动场所等用地范围内的古树名木，所在单位为养护人；
（五）在园林绿化管理部门管理的公共绿地、公园、城市道路以及其他公共用地范围内的古树名木，城市园林绿化管理单位为养护人；
（六）在私人庭院内的古树名木，庭院所有人或者管理人为养护人；
（七）在其他区域的古树名木，由区（市）古树名木主管部门会同镇人民政府、街道办事处，按照所有权关系和管理职责协调所在地村民委员会、居民委员会确定养护人。
-/

/- 私人庭院中的养护人。庭院所有人或管理人为私人庭院内古树名木的养护人。 -/
def eligibleCourtyardCustodian (privateCourtyard owner manager : Bool) : Bool := privateCourtyard && (owner || manager)

theorem managerQualifies  : eligibleCourtyardCustodian true false true = true := by rfl

example : eligibleCourtyardCustodian true true false = true := by decide
example : eligibleCourtyardCustodian true false false = false := by decide

/- 原文
第十三条　古树名木实行养护人责任制。区（市）古树名木主管部门应当与养护人签订养护责任书，可以给予养护人适当补助。
养护人应当履行下列养护职责:
（一）确定专门人员负责养护；
（二）按照技术规范养护古树名木；
（三）发现古树名木被盗，遭受有害生物危害或者人为、自然损害，生长势出现明显衰弱、濒危、死亡等情况的，应当及时报告区（市）古树名木主管部门。
-/

/- 养护责任书。区（市）主管部门应与养护人签订养护责任书，给予适当补助是可选事项。 -/
def agreementDutyMet (signed : Bool) (_subsidized : Bool) : Bool := signed

theorem signatureSufficesWithoutSubsidy  : agreementDutyMet true false = true := by rfl

example : agreementDutyMet true true = true := by decide
example : agreementDutyMet false true = false := by decide

/- 原文
第十六条　古树名木主管部门应当对古树名木进行定期检查、专业养护：
（一）名木和一级保护的古树每半年至少组织检查一次；
（二）二级保护的古树每年至少组织检查一次；
（三）三级保护的古树和古树后续资源每三年至少组织检查一次。
检查情况记入古树名木图文档案和电子信息数据库。
-/

/- 一级保护古树及名木检查和归档。每半年至少组织检查一次，检查情况同时记入图文档案及电子数据库。 -/
def inspectionDutyMet (inspections : Nat) (archiveRecorded databaseRecorded : Bool) : Bool := decide (1 ≤ inspections) && archiveRecorded && databaseRecorded

theorem missingDatabaseRecordFails  : inspectionDutyMet 1 true false = false := by rfl

example : inspectionDutyMet 1 true true = true := by decide
example : inspectionDutyMet 0 true true = false := by decide

/- 原文
第二十六条　枣庄高新区管委会参照区（市）人民政府做好古树名木保护管理工作。
-/

/- 枣庄高新区管委会的管理依据。枣庄高新区管委会参照区（市）人民政府开展保护管理。 -/
def referenceApplies (zaozhuangHighTechCommittee treeProtectionManagement : Bool) : Bool := zaozhuangHighTechCommittee && treeProtectionManagement

theorem committeeFollowsDistrictReference  : referenceApplies true true = true := by rfl

example : referenceApplies true true = true := by decide
example : referenceApplies false true = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市古树名木保护条例»
