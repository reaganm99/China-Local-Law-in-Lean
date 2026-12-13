import Std

/- 《海西蒙古族藏族自治州消防条例》
海西蒙古族藏族自治州人民代表大会 · 索引公布日 2026-04-10，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
-/

namespace LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州消防条例»

/- 原文
第七条　任何单位和个人有维护消防安全、保护消防设施、预防火灾、报告火警的义务；有权举报、控告和制止危害消防安全的行为。
-/

/- 任何单位和个人的消防义务与权利。区分维护安全、保护设施、预防火灾、报告火警四项义务以及举报、控告、制止三项权利。 -/
inductive FireSafetyAction
  | maintainSafety | protectFacilities | preventFire | reportAlarm
  | reportHazardousConduct | fileComplaint | stopHazardousConduct

def fireSafetyDuty (action : FireSafetyAction) : Bool :=
  match action with
  | .maintainSafety | .protectFacilities | .preventFire | .reportAlarm => true
  | .reportHazardousConduct | .fileComplaint | .stopHazardousConduct => false

theorem reportingAlarmIsDuty : fireSafetyDuty .reportAlarm = true := rfl

example : fireSafetyDuty .protectFacilities = true := by decide
example : fireSafetyDuty .reportHazardousConduct = false := by decide

/- 原文
第八条　具有固定生产经营场所的个体工商户，应当依其生产经营特性，强化生产经营场所用火、用电、用油、用气以及仓储物品的消防安全工作。按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，开展经常性的防火安全自查，消除火灾隐患。
-/

/- 固定经营场所个体工商户的标志和自查义务。对有固定场所的个体工商户核对消防安全标志及经常性自查。 -/
def fixedSiteReview (fixedSite signs regularChecks : Bool) : Bool :=
  !fixedSite || (signs && regularChecks)

theorem regularChecksRequired (signs : Bool) : fixedSiteReview true signs false = false := by
  simp [fixedSiteReview]

example : fixedSiteReview true true true = true := by decide
example : fixedSiteReview true false true = false := by decide

/- 原文
第十条　工业园区应当加强易燃易爆、危险化学品储存场所的安全防范，统筹考虑规划面积、产业结构和布局、产能规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设企业消防救援站，确保人员、车辆、装备、器材满足工业园区危险化学品事故救援处置需要。
储能电站、光伏发电站、风力发电站等能源运营单位应当加强储能系统热失控预警、光伏电气火灾防控、风机高空灭火风险防范，建立并落实消防安全责任制，制定科学合理、切实可行的灭火和应急疏散预案，明确各岗位消防安全职责。
生产、经营、储存易燃易爆危险化学品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的专业人员承担先期处置工作，专项保存应急救援相关资料，配备专用灭火器材、储备专用灭火药剂并保持完好有效；发生火灾事故时，应当立即启动应急救援预案，调派专业人员进行处置。
工矿企业应当按照应急管理、卫生健康、公安、生态环境、市场监督管理等部门和消防救援机构的要求，健全一体化应急响应机制，构建与周边单位的应急联动体系，对消防安全生产状况实行二十四小时实时监测，防范消防安全事故发生。
-/

/- 能源运营单位的消防安全管理程序。核对建立并落实责任制、制定灭火和应急疏散预案及明确岗位职责。 -/
def energyOperatorReview (systemEstablished systemImplemented responsePlan postDuties : Bool) : Bool :=
  systemEstablished && systemImplemented && responsePlan && postDuties

theorem postDutiesRequired (established implemented plan : Bool) : energyOperatorReview established implemented plan false = false := by
  simp [energyOperatorReview]

example : energyOperatorReview true true true true = true := by decide
example : energyOperatorReview true false true true = false := by decide

/- 原文
第十三条　容易发生火灾且发生火灾可能造成重大人身伤亡或者财产损失的人员密集场所、大型商业综合体、易燃易爆单位和高层、地下公共建筑等火灾高危单位，应当建立消防安全评估制度，由符合从业条件的消防技术服务机构每年开展评估，评估结果向社会公开。
鼓励火灾高危单位组建消防安全专业管理团队，优先聘用取得注册消防工程师执业资格或者中级以上消防设施操作人员担任消防安全管理人，并投保火灾公众责任保险。
-/

/- 火灾高危单位的消防安全评估。对适用单位核对评估制度、合格服务机构、年度评估和结果公开。 -/
def assessmentReview (highRisk system qualifiedProvider annual published : Bool) : Bool :=
  !highRisk || (system && qualifiedProvider && annual && published)

theorem assessmentPublicationRequired (system qualified annual : Bool) : assessmentReview true system qualified annual false = false := by
  simp [assessmentReview]

example : assessmentReview true true true true true = true := by decide
example : assessmentReview true true false true true = false := by decide

end LocalLaw.«青海省».«海西蒙古族藏族自治州».«海西蒙古族藏族自治州消防条例»
