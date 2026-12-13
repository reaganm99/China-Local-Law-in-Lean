import Std

/- 《聊城市献血办法》
聊城市人民代表大会常务委员会 · 索引公布日 2022-08-03，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市献血办法»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，推动献血事业健康发展，根据《中华人民共和国献血法》《山东省实施〈中华人民共和国献血法〉办法》等法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的。发扬人道主义精神和推动献血事业发展均属立法目的 -/
def civicDonationPurposes (humanitarianSpirit developDonationServices : Bool) : Bool := humanitarianSpirit && developDonationServices

theorem civicDonationPurposesApplies : civicDonationPurposes true true = true := by decide

example : civicDonationPurposes true true = true := by decide
example : civicDonationPurposes false true = false := by decide

/- 原文
第二条　本市依法实行无偿献血制度。提倡十八周岁至五十五周岁的健康公民自愿献血；既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，献血年龄可以延长至六十周岁。
鼓励国家工作人员、现役军人、医务人员、高等学校在校学生积极献血，发挥示范引领作用。
鼓励适龄、健康的公民多次、定期献血以及捐献造血干细胞。
-/

/- 制度原则。本市实行无偿献血制度并倡导自愿参与 -/
def voluntaryUnpaidPrinciples (voluntary unpaid : Bool) : Bool := voluntary && unpaid

theorem voluntaryUnpaidPrinciplesApplies : voluntaryUnpaidPrinciples true true = true := by decide

example : voluntaryUnpaidPrinciples true true = true := by decide
example : voluntaryUnpaidPrinciples true false = false := by decide

/- 原文
第四条　血站承担献血日常工作，应当遵守下列规定：
（一）加强献血保障能力建设，为献血者提供安全、卫生、便利的献血条件；
（二）在采血场所显著位置完整公示国家标准对单次献血量的规定，供献血者选择；
（三）单位、社区等组织的献血人数较多时，提供预约采血、上门采血等服务；
（四）定期向社会公开采血量、用血量和免交临床用血费用数额等信息，供公众查询；
（五）为献血者发放由国务院卫生健康行政部门制作的《无偿献血证》；
（六）对献血者的个人资料、献血信息、血液检测结果以及相应的血液使用信息等保密，防止未授权接触和对外泄露。
-/

/- 证件发放。血站应向献血者发放由国务院卫生健康行政部门制作的无偿献血证 -/
def donationCertificateDuty (bloodStation donor : Bool) : Bool := bloodStation && donor

theorem donationCertificateDutyApplies : donationCertificateDuty true true = true := by decide

example : donationCertificateDuty true true = true := by decide
example : donationCertificateDuty true false = false := by decide

/- 原文
第六条　市、县(市、区)人民政府应当按照城乡统筹、方便献血的原则，合理规划布局固定献血屋(点)。因城乡建设等原因需要拆除、迁移固定献血屋(点)或者改变其功能、用途的，应当按照先建后拆（迁）的原则变更固定献血屋（点），并及时向社会公布。
卫生健康行政部门负责协调固定献血屋(点)的设置，财政、自然资源和规划、住房和城乡建设、行政审批服务、城市管理（综合行政执法）等部门应当给予支持配合，其他有关组织和个人应当提供便利。
卫生健康行政部门应当会同公安机关交通管理、城市管理（综合行政执法）等部门确定流动献血车、可移动献血房车采血停放的地点，并及时向社会公布。车站、广场、商场、公园等停靠场所的经营管理单位，应当为流动献血车、可移动献血房车提供停靠、用电、用水等便利。
-/

/- 站点调整程序。固定献血点调整履行先建后拆迁和及时公告要求 -/
def stationRelocationProcedure (builtBeforeRemoval timelyPublication : Bool) : Bool := builtBeforeRemoval && timelyPublication

theorem stationRelocationProcedureApplies : stationRelocationProcedure true true = true := by decide

example : stationRelocationProcedure true true = true := by decide
example : stationRelocationProcedure false true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市献血办法»
