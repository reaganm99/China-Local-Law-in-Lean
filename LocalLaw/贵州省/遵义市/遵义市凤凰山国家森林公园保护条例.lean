import Std

/- 《遵义市凤凰山国家森林公园保护条例》
遵义市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市凤凰山国家森林公园保护条例»

/- 原文
第四条　凤凰山公园实行林长制，设立市、区、街道（镇）、社区（村）四级林长，落实森林资源保护责任。
-/

/- 四级林长。市、区、街道（镇）、社区（村）均设林长。 -/
def forestChiefTiers (city district township community : Bool) : Bool := city && district && township && community

theorem forestChiefTiersTest : forestChiefTiers true true true true = true := by decide

example : forestChiefTiers true true true true = true := by decide
example : forestChiefTiers true true false true = false := by decide

/- 原文
第十五条　在凤凰山公园内举办大型群众性活动，活动承办者应当依法向公安机关申请安全许可。公安机关批准前应当征求相关主管部门、凤凰山公园管理机构或者烈士陵园管理机构的意见。
-/

/- 大型群众活动批准前征询。公园内大型群众活动在公安机关批准之前，应当征求所列部门或管理机构意见。 -/
def parkEventConsultation (park large before department parkOffice cemetery : Bool) : Bool := !(park && large) || (before && (department || parkOffice || cemetery))

theorem parkEventConsultationTest : parkEventConsultation true true true false true false = true := by decide

example : parkEventConsultation true true true false true false = true := by decide
example : parkEventConsultation true true false false true false = false := by decide

/- 原文
第二十一条　凤凰山公园内禁止下列妨害公园管理秩序的行为：
（一）占道经营；
（二）搭建健身设施；
（三）违规铺设光纤、电缆、电源线等管线；
（四）损毁、移动公共服务设施和各种标识；
（五）驾驶车辆进入凤凰山公园核心区，但应急、管护、经批准开展公务活动的车辆和核心区内居住群众基于正常生产生活需要驾驶车辆进入的除外；
（六）法律法规禁止的其他行为。
-/

/- 核心区车辆通行。核心区禁入规则对符合列明用途的车辆设有例外。 -/
def parkVehicleAllowed (core emergency maintenance approvedOfficial residentRoutine : Bool) : Bool := !core || emergency || maintenance || approvedOfficial || residentRoutine

theorem parkVehicleAllowedTest : parkVehicleAllowed true false false true false = true := by decide

example : parkVehicleAllowed true false false true false = true := by decide
example : parkVehicleAllowed true false false false false = false := by decide

/- 原文
第三十三条　凤凰山公园管理机构可以按照公园总体规划、专项规划和详细规划，建设生物多样性展览馆、森林康养基地等体现公园资源特色的多功能互动平台，合理利用森林资源。
-/

/- 互动平台规划依据。公园管理机构可依照总体规划、专项规划和详细规划建设体现公园资源特色的互动平台。 -/
def parkPlatformPlans (manager general special detailed : Bool) : Bool := manager && general && special && detailed

theorem parkPlatformPlansTest : parkPlatformPlans true true true true = true := by decide

example : parkPlatformPlans true true true true = true := by decide
example : parkPlatformPlans true true false true = false := by decide

/- 原文
第三十九条　对未在烈士陵园安葬的红军烈士，烈士陵园管理机构可以根据有关法律法规并征得烈士遗属同意，将红军烈士迁入烈士陵园。
在烈士陵园安葬或者安放红军烈士遗骨，应当举行安葬或者安放仪式。
-/

/- 迁入烈士陵园。管理机构可依法并取得遗属同意后，将尚未在该陵园安葬的红军烈士迁入。 -/
def martyrTransfer (manager redArmy alreadyBuried lawful consent : Bool) : Bool := manager && redArmy && !alreadyBuried && lawful && consent

theorem martyrTransferTest : martyrTransfer true true false true true = true := by decide

example : martyrTransfer true true false true true = true := by decide
example : martyrTransfer true true false true false = false := by decide

/- 原文
第四十三条　邓萍墓、红军卫生员墓、老鸦山红军战斗遗址等文物保护单位，应当按照文物保护法律法规实施保护。
-/

/- 文物保护义务。所列墓葬及战斗遗址等文物保护单位依文物保护法律法规实施保护。 -/
def parkRelicProtection (listed protectedLawfully : Bool) : Bool := !listed || protectedLawfully

theorem parkRelicProtectionTest : parkRelicProtection true true = true := by decide

example : parkRelicProtection true true = true := by decide
example : parkRelicProtection true false = false := by decide

/- 原文
第四十八条　违反本条例第三十六条、第三十七条规定，情节较轻的，由烈士陵园管理机构及时劝阻，给予批评教育、责令改正；情节较重，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成损失的，依法承担赔偿责任。
-/

/- 损失赔偿。违反第三十六条或第三十七条规定造成损失的，依法承担赔偿责任。 -/
def cemeteryCompensation (article36 article37 loss : Bool) : Bool := (article36 || article37) && loss

theorem cemeteryCompensationTest : cemeteryCompensation false true true = true := by decide

example : cemeteryCompensation false true true = true := by decide
example : cemeteryCompensation true false false = false := by decide

/- 原文
第四十九条　国家机关及其工作人员在凤凰山公园保护工作中，有下列情形尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反凤凰山公园总体规划、专项规划和详细规划，为建设项目占用凤凰山公园林地提供便利的；
（二）在实施相关规划许可时，违反本条例第十三条第二款规定的；
（三）不认真履行监督管理职责，导致凤凰山公园发生重大安全事故的；
（四）在凤凰山公园保护工作中有其他玩忽职守、滥用职权、徇私舞弊行为的。
-/

/- 直接责任人员处分。具备列明的任一违法失职情形、尚不构成犯罪的，对直接责任人员依法处分。 -/
def parkDiscipline (direct improperConvenience improperPermit accidentThroughNeglect otherMisconduct crime : Bool) : Bool := direct && (improperConvenience || improperPermit || accidentThroughNeglect || otherMisconduct) && !crime

theorem parkDisciplineTest : parkDiscipline true false false true false false = true := by decide

example : parkDiscipline true false false true false false = true := by decide
example : parkDiscipline true false false true false true = false := by decide

end LocalLaw.«贵州省».«遵义市».«遵义市凤凰山国家森林公园保护条例»
