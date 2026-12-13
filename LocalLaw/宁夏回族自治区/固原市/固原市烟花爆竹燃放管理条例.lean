import Std

/- 《固原市烟花爆竹燃放管理条例》
固原市人民代表大会常务委员会 · 索引公布日 2018-09-28，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少环境污染，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》和《宁夏回族自治区烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强燃放管理和减少环境污染。 -/
def fireworksPurposeRule (purpose : Nat) : Bool :=
  purpose == 1 || purpose == 2

theorem FireworksPurpose : fireworksPurposeRule 1 && fireworksPurposeRule 2 = true := by decide

example : fireworksPurposeRule 2 = true := by decide
example : fireworksPurposeRule 3 = false := by decide

/- 原文
第二条　本市行政区域内烟花爆竹的燃放及其管理适用本条例。
-/

/- 条例适用范围。市内燃放及其管理属于条例适用范围。 -/
def fireworksLocalScopeRule (inCity discharge management : Bool) : Bool :=
  inCity && (discharge || management)

theorem FireworksLocalScope : fireworksLocalScopeRule false false true = false := by decide

example : fireworksLocalScopeRule true false true = true := by decide
example : fireworksLocalScopeRule true false false = false := by decide

/- 原文
第三条　市、县（区）人民政府应当加强对烟花爆竹燃放管理，建立烟花爆竹燃放管理联席会议制度，综合协调烟花爆竹燃放管理工作中的重大事项，完善烟花爆竹燃放管理工作责任制及考核问责机制，将烟花爆竹燃放管理作为文明创建和社会治安综合治理的重要内容。
乡（镇）人民政府、街道办事处负责本辖区内烟花爆竹燃放管理，将烟花爆竹管理纳入社会治安综合治理，加强组织协调、指导监督、宣传教育和引导劝阻等工作。
-/

/- 联席会议。市及县区政府建立联席会议制度。 -/
def fireworksJointMeetingRule (level : Nat) : Bool :=
  level == 1 || level == 2

theorem FireworksJointMeeting : fireworksJointMeetingRule 1 && fireworksJointMeetingRule 2 = true := by decide

example : fireworksJointMeetingRule 2 = true := by decide
example : fireworksJointMeetingRule 3 = false := by decide

/- 原文
第五条　本市行政区域内, 烟花爆竹实行限制燃放。
固原市城市建成区为限制燃放烟花爆竹区域，具体限制燃放的时间、种类由市人民政府确定并公布。
县（区）限制燃放烟花爆竹的时间、地点和种类，由县（区）人民政府确定并公布。
-/

/- 限制事项的公布。县区政府确定并公布时间、地点及种类。 -/
def countyFireworksPublicationRule (time place category : Bool) : Bool :=
  time && place && category

theorem CountyFireworksPublication : countyFireworksPublicationRule true false true = false := by decide

example : countyFireworksPublicationRule true true true = true := by decide
example : countyFireworksPublicationRule false true true = false := by decide

/- 原文
第六条　下列地点禁止燃放烟花爆竹：
（一）车站、机场等交通枢纽以及城市主干道、铁路线路安全保护区以及周边100米以内；
（二）加油（气）站、液化气供应站（点）、油库、仓库、机动车停车场、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所以及周边100米以内；
（三）输变电设施安全保护区；
（四）学校、幼儿园、医疗机构、养老机构以及周边100米以内；
（五）图书馆、博物馆、文物保护区等公共文化场所以及周边200米以内；
（六）林区、草原、公园、绿地、风景名胜区等重点防火区以及周边500米以内；
（七）商场、集贸市场、文化娱乐场所等人员密集场所；
（八）县级以上地方人民政府规定并公布的其他场所。
禁止燃放地点及其周边具体范围，上述各单位应当设置明显的禁止燃放烟花爆竹警示标识。
-/

/- 警示标识义务。适用单位须设置标识且标识须明显。 -/
def fireworksWarningSignRule (setUp conspicuous : Bool) : Bool :=
  setUp && conspicuous

theorem FireworksWarningSign : fireworksWarningSignRule true false = false := by decide

example : fireworksWarningSignRule true true = true := by decide
example : fireworksWarningSignRule false true = false := by decide

/- 原文
第七条　限制、禁止燃放烟花爆竹区域，禁止设置烟花爆竹批发和零售点。
-/

/- 批发零售设点管理。限制区或禁止区禁止设批发或零售点。 -/
def fireworksSalesPointBanRule (restricted prohibited wholesale retail : Bool) : Bool :=
  (restricted || prohibited) && (wholesale || retail)

theorem FireworksSalesPointBan : fireworksSalesPointBanRule true false false true = true := by decide

example : fireworksSalesPointBanRule false true true false = true := by decide
example : fireworksSalesPointBanRule false false true true = false := by decide

/- 原文
第八条　重污染天气黄色以上预警信息发布期间，本市行政区域预警范围内禁止燃放烟花爆竹。
高考、中考等期间，本市行政区域内禁止燃放烟花爆竹。
-/

/- 污染预警期间的行政限制。发布黄色以上预警期间，对本市行政区域内预警范围适用限制。 -/
def fireworksAlertRestrictionRule (issued inCity inAlertArea yellowOrHigher : Bool) : Bool :=
  issued && inCity && inAlertArea && yellowOrHigher

theorem FireworksAlertRestriction : fireworksAlertRestrictionRule true true true true = true := by decide

example : fireworksAlertRestrictionRule true true true true = true := by decide
example : fireworksAlertRestrictionRule true true false true = false := by decide

/- 原文
第九条　重大庆典活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照安全分级管理的规定，向公安部门提出申请，取得《焰火燃放许可证》，在指定的时间和地点燃放。
-/

/- 申请及许可行政程序。适用的大型活动主办单位向公安部门申请并取得许可证。 -/
def fireworksPermitProcedureRule (appliedToPolice obtainedPermit : Bool) : Bool :=
  appliedToPolice && obtainedPermit

theorem FireworksPermitProcedure : fireworksPermitProcedureRule true false = false := by decide

example : fireworksPermitProcedureRule true true = true := by decide
example : fireworksPermitProcedureRule false true = false := by decide

/- 原文
第十条　燃放烟花爆竹应当遵守下列规定：
（一）不得将点燃的烟花爆竹向行人、车辆、建筑物、构筑物、窨井投射、抛掷；
（二）不得将点燃的烟花爆竹对准和指向容易引起燃烧、爆炸的物品;
（三）不得妨碍行人、车辆安全通行和影响交通秩序；
（四）不得在房屋公共走廊、楼道、屋顶、阳台、窗户燃放烟花爆竹；
（五）不得采用其他危害公共安全和人身、财产安全的燃放方式。
-/

/- 通行和交通秩序限制。燃放不得妨碍行人或车辆安全通行，也不得影响交通秩序。 -/
def fireworksTrafficRestrictionRule (blocksPedestrians blocksVehicles disruptsOrder : Bool) : Bool :=
  blocksPedestrians || blocksVehicles || disruptsOrder

theorem FireworksTrafficRestriction : fireworksTrafficRestrictionRule false false true = true := by decide

example : fireworksTrafficRestrictionRule false true false = true := by decide
example : fireworksTrafficRestrictionRule false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市烟花爆竹燃放管理条例»
