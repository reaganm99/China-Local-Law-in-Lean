import Std

/- 《上饶市燃气安全管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2023-04-19，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市燃气安全管理条例»

/- 原文
第五条　市、县（市、区）人民政府城市管理部门负责本行政区域内的燃气管理工作，组织编制和实施燃气发展规划，建立完善相关管理制度，开展燃气经营企业安全运行的综合评价。
市、县（市、区）人民政府有关部门在各自职责范围内，负责下列燃气安全管理工作：
（一）应急管理部门负责履行安全生产综合监管职能，依法指导、协调和监督负有燃气管理职责的部门安全生产监督管理工作；根据授权或者委托，组织开展燃气事故调查。
（二）市场监督管理部门负责对压力容器、压力管道的安全监管，依法实施气瓶充装许可；依法查处销售不合格燃气器具的行为；推动充装单位建设气瓶质量安全追溯系统，确保充装人员以及气瓶检验情况等信息清晰可追溯。
（三）交通运输主管部门负责对从事燃气运输的危险货物运输企业、车辆、船舶的监管，按照职责对燃气经道路、水路等运输环节进行管控，依法打击车辆、船舶非法运输燃气的行为。
（四）公安机关配合有关部门指导、督促燃气经营者落实单位内部安全防范措施和开展燃气安全整治；负责危险货物运输车辆的通行秩序管理。
（五）发展改革主管部门负责城市供气设施项目核准工作，牵头协调天然气产供储销体系建设。
（六）工业和信息化主管部门负责民爆、军工、民机、民船等行业的用气监管，督促加强用气管理，落实安全防范措施。
（七）自然资源主管部门负责统筹保障燃气用地工作，统筹燃气建设场（站）的规划、选址工作。
（八）住房和城乡建设主管部门负责对燃气建设工程项目的质量安全监管、消防设计审查和消防验收（备案）、施工许可管理和竣工验收（备案）。
（九）商务主管部门配合督促使用瓶装液化石油气的餐饮经营者加强安全管理，落实安全防范措施。
（十）消防救援机构会同有关部门对燃气企业遵守消防法律、法规的情况依法进行监督检查；组织和指挥燃气火灾事故扑救工作，参加其它燃气灾害事故的应急救援处置。
（十一）其他有关部门在各自职责范围内负责有关燃气安全管理工作。
-/

/- 第一款城市管理部门规划职责。城市管理部门须组织编制并实施燃气发展规划 -/
def gasPlanDutyMet (organizedPreparation implemented : Bool) : Bool :=
  organizedPreparation && implemented

theorem gasPlanPreparationWithoutImplementation : gasPlanDutyMet true false = false := by
  decide

example : gasPlanDutyMet true true = true := by decide
example : gasPlanDutyMet false true = false := by decide

/- 原文
第八条　燃气经营者应当向燃气用户持续、稳定、安全供应符合国家标准的燃气，并履行下列安全管理责任：
（一）建立安全生产责任制度，健全安全评估和风险管理体系；
（二）制定本单位燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练；
（三）配备专职安全管理人员，对从业人员进行安全生产教育和培训；
（四）按照规定设置燃气设施的保护装置和安全警示标志；
（五）对燃气设施进行巡查、检测、维修和维护，确保燃气设施的安全运行；
（六）在存放和供应燃气的场所安装使用视频监控系统；
（七）向社会公布抢险抢修电话，实行二十四小时值班制度；
（八）法律、法规以及国家有关规定对燃气经营者的其他安全管理要求。
-/

/- 第七项公开电话与值班制度。公开抢险抢修电话并实行二十四小时值班 -/
def gasContactDutyMet (numberPublished roundTheClockDuty : Bool) : Bool :=
  numberPublished && roundTheClockDuty

theorem publishedNumberStillRequiresDuty : gasContactDutyMet true false = false := by
  decide

example : gasContactDutyMet true true = true := by decide
example : gasContactDutyMet false true = false := by decide

/- 原文
第九条　管道燃气经营者在经营活动中应当遵守下列规定：
（一）建立并及时更新燃气管网地理信息系统。每年将燃气管网设施现状图报市、县（市、区）人民政府城市管理部门备案。
（二）受理燃气用户开户申请的，对其用气场所、燃气设施、用气设备进行安全检查。
（三）为燃气用户提供燃气安全使用手册，指导燃气用户安全使用燃气。
（四）定期进行燃气安全检查。
（五）法律、法规的其他规定。
-/

/- 第一项现状图年度备案。管道燃气经营者每年须向城市管理部门报送设施现状图备案 -/
def annualMapFilingMet (year : Nat) (filingYears : List Nat) : Bool :=
  filingYears.contains year

theorem priorFilingDoesNotMeetCurrentDuty (year : Nat) :
    annualMapFilingMet (year + 1) [year] = false := by
  simp [annualMapFilingMet]

example : annualMapFilingMet 2025 [2024, 2025] = true := by decide
example : annualMapFilingMet 2025 [2024] = false := by decide

/- 原文
第十六条　市、县（市、区）人民政府城市管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。燃气经营者应当为划定的燃气设施保护范围设置统一的安全警示标志。
在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）其他危及燃气设施安全的活动。
-/

/- 第一款划定及公开程序。城市管理部门会同有关部门按照国家有关标准和规定划定范围并公布 -/
def protectionDesignationProcedureMet
    (jointlyDesignated conformsToNationalRules published : Bool) : Bool :=
  jointlyDesignated && conformsToNationalRules && published

theorem jointDesignationStillRequiresPublication (conformsToNationalRules : Bool) :
    protectionDesignationProcedureMet true conformsToNationalRules false = false := by
  cases conformsToNationalRules <;> decide

example : protectionDesignationProcedureMet true true true = true := by decide
example : protectionDesignationProcedureMet true false true = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市燃气安全管理条例»
