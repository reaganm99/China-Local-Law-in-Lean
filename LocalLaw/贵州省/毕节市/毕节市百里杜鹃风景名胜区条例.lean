import Std

/- 《毕节市百里杜鹃风景名胜区条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市百里杜鹃风景名胜区条例»

/- 原文
第三条　风景名胜区坚持科学规划、统一管理，保护优先、绿色发展，尊重自然、永续利用的原则。
-/

/- 风景区管理原则。科学规划、统一管理、保护优先、绿色发展、尊重自然与永续利用并列。 -/
def scenicPrinciples (planning unified priority green nature sustained : Bool) : Bool := planning && unified && priority && green && nature && sustained
theorem scenicPrinciplesRule : scenicPrinciples true true true true true true = true := by decide
example : scenicPrinciples true true true true true true = true := by decide
example : scenicPrinciples true true false true true true = false := by decide

/- 原文
第四条　风景名胜区实行分区保护管理，划分为一级保护区、二级保护区、三级保护区。一级保护区：野生杜鹃群落集中，植被及自然生态系统保存完好，景观景点丰富的区域。二级保护区：一级保护区外野生杜鹃群落相对集中，植被保存完好，景观景点较丰富的区域。三级保护区：一级和二级保护区以外的区域。
前款规定区域的具体范围由市人民政府根据《百里杜鹃风景名胜区总体规划》划定并公布。
-/

/- 保护区划定公布。市政府依总体规划划定并公布三区具体范围。 -/
def zonePublication (cityGovernment followsPlan delineated published : Bool) : Bool := cityGovernment && followsPlan && delineated && published
theorem zonePublicationRule : zonePublication true true true true = true := by decide
example : zonePublication true true true true = true := by decide
example : zonePublication true true true false = false := by decide

/- 原文
第十六条　管委会设立风景名胜资源保护专项资金。
风景名胜资源保护专项资金通过门票收入、财政拨款、社会捐助、风景名胜资源有偿使用等渠道筹集。
-/

/- 专项资金筹集。门票、拨款、社会捐助、资源有偿使用及其他渠道可用于筹集专项资金。 -/
def fundSource (ticket appropriation donations paidUse otherSource : Bool) : Bool := ticket || appropriation || donations || paidUse || otherSource
theorem fundSourceRule : fundSource false true false false false = true := by decide
example : fundSource false true false false false = true := by decide
example : fundSource false false false false false = false := by decide

/- 原文
第十九条　管委会应当建立健全风景名胜区保护制度，采取下列保护措施：
（一）以界碑、标牌等方式设置风景名胜区范围保护标志，标明界区；
（二）对杜鹃等古树、名木、珍稀树木进行调查、鉴定、分类、定级、登记、编号，建立档案，设立标志；
（三）加强动植物病虫害防治和保护工作，禁止引入有害外来物种，维护生态平衡；
（四）对天坑溶洞、奇峰异石、草原、石雕石刻等建立档案，设立标志；
（五）对一级保护区景点实行定期封闭、轮流开放；
（六）法律、法规规定的其他保护措施。
-/

/- 范围标识。管委会须通过界碑、标牌等方式设置保护标志标明界区。 -/
def boundaryMarking (boundaryStone sign otherMarker indicatesBoundary : Bool) : Bool := (boundaryStone || sign || otherMarker) && indicatesBoundary
theorem boundaryMarkingRule : boundaryMarking false true false true = true := by decide
example : boundaryMarking false true false true = true := by decide
example : boundaryMarking true false false false = false := by decide

/- 原文
第二十一条　二级保护区内，除遵守本条例第二十条规定外，禁止建设畜禽、水产养殖场所，敞养、放养畜禽；限制非游览性的机动交通工具进入；限制建设与风景名胜资源保护、参观游览无关的建筑物、构筑物及设施。
-/

/- 二级保护区机动车进入。二级保护区适用非游览性机动交通工具进入限制。 -/
def vehicleEntryRestriction (secondLevel motorized sightseeing : Bool) : Bool := secondLevel && motorized && !sightseeing
theorem vehicleEntryRestrictionRule : vehicleEntryRestriction true true false = true := by decide
example : vehicleEntryRestriction true true false = true := by decide
example : vehicleEntryRestriction true true true = false := by decide

/- 原文
第二十五条　管委会应当开展生物多样性调查，编制风景名胜区生物物种名录，加强杜鹃及其他生物物种资源保护，倡导和鼓励社会资本参与生物物种资源培育研究。
-/

/- 物种名录编制。名录编制属于管委会在景区开展的保护职责。 -/
def speciesInventoryDuty (committee scenicArea inventory : Bool) : Bool := committee && scenicArea && inventory
theorem speciesInventoryDutyRule : speciesInventoryDuty true true true = true := by decide
example : speciesInventoryDuty true true true = true := by decide
example : speciesInventoryDuty false true true = false := by decide

/- 原文
第二十六条　需要进入特定区域从事科研活动的单位和个人，应当经管委会批准同意后，并由管委会派专人陪同方可进入。
因教学、科研需要在风景名胜区内采集物种标本或者繁殖材料的，应当经管委会批准后，按照规定在指定地点限量采集。
-/

/- 科研进入特定区域的审批。科研人员进入特定区域须经管委会批准，并由管委会派专人陪同。 -/
def researchAdmission (approved accompanied : Bool) : Bool := approved && accompanied
theorem researchAdmissionRule : researchAdmission true true = true := by decide
example : researchAdmission true true = true := by decide
example : researchAdmission true false = false := by decide

/- 原文
第三十六条　管委会领导干部实行自然资源资产和生态环境离任审计制度。造成自然资源严重损失和生态环境严重破坏的，实行终身责任追究。
-/

/- 离任审计与终身责任。离任审计适用于管委会领导干部。 -/
def departureAudit (committeeLeader leavingOffice : Bool) : Bool := committeeLeader && leavingOffice
theorem departureAuditRule : departureAudit true true = true := by decide
example : departureAudit true true = true := by decide
example : departureAudit false true = false := by decide

/- 原文
第四十一条　伪造、变造、倒卖风景名胜区门票的，由管委会责令停止违法行为，没收违法所得，并由公安机关依法予以处罚。
-/

/- 门票违法行政处理。伪造、变造或倒卖门票，由管委会责令停止并没收违法所得，同时由公安机关依法处罚。 -/
def ticketEnforcement (forged altered resold : Bool) : Bool := forged || altered || resold
theorem ticketEnforcementRule : ticketEnforcement false true false = true := by decide
example : ticketEnforcement false true false = true := by decide
example : ticketEnforcement false false false = false := by decide

/- 原文
第四十二条　对风景名胜区负有监督管理职责的单位及其工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 行政处分。存在所列失职行为且尚不构成犯罪时，对直接责任人员依法处分。 -/
def scenicDiscipline (misconduct criminal direct : Bool) : Bool := misconduct && !criminal && direct
theorem scenicDisciplineRule : scenicDiscipline true false true = true := by decide
example : scenicDiscipline true false true = true := by decide
example : scenicDiscipline true true true = false := by decide

/- 原文
第四十四条　本条例自2018年12月1日起施行。
-/

/- 施行日。以年月日整数表示日期，施行起点为2018年12月1日。 -/
def scenicCommencement (date : Nat) : Bool := decide (20181201 ≤ date)
theorem scenicCommencementRule : scenicCommencement 20181201 = true := by decide
example : scenicCommencement 20181201 = true := by decide
example : scenicCommencement 20181130 = false := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市百里杜鹃风景名胜区条例»
