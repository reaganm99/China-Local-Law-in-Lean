import Std

/- 《汕头市禁止燃放烟花爆竹规定》
汕头市人民代表大会常务委员会 · 索引公布日 2022-06-06，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市禁止燃放烟花爆竹规定»

/- 原文
第一条　为了保障公共安全和人身、财产安全，保护生态环境，维护社会秩序，根据《烟花爆竹安全管理条例》等法律、行政法规，结合本市实际，制定本规定。
-/

/- 立法目的中的环境与秩序。保护生态环境和维护社会秩序均为规定宗旨。 -/
def environmentalAndOrderObjectives (environment socialOrder : Bool) : Bool :=
  environment && socialOrder

theorem EnvironmentalAndOrderObjectivesRule (environment : Bool) : environmentalAndOrderObjectives environment false = false := by
  simp [environmentalAndOrderObjectives]

example : environmentalAndOrderObjectives true true = true := by decide
example : environmentalAndOrderObjectives true false = false := by decide

/- 原文
第二条　本市行政区域内的金平区、龙湖区、濠江区，汕头华侨经济文化合作试验区直管区（含澄海区所辖区域），禁止燃放烟花爆竹。
澄海区、潮阳区、潮南区和南澳县人民政府，应当划定本辖区内禁止燃放烟花爆竹的区域、时间和种类，并向社会公告。
本市行政区域内的下列场所，禁止燃放烟花爆竹：
（一）党政机关办公场所、医疗机构、幼儿园、学校、敬老院；
（二）博物馆、展览馆、档案馆、图书馆、文物保护单位，历史文化街区、历史建筑保护区内，公墓、烈士陵园；
（三）燃气管道、油气罐、油气站等易燃、易爆危险物品生产、储存场所、铺设地；
（四）军事设施，水利设施，输变电设施安全保护区内；
（五）机场、车站、码头等交通枢纽以及铁路、轨道交通线路安全保护区内；
（六）桥梁、隧道、地下管道、地下人行道、防空洞、竖井；
（七）景区、苗圃、公园、绿地以及山林、草原等重点防火区；
（八）中央商务区、城市综合体、体育场馆、集贸市场、步行街、停车场等人员密集的公共场所；
（九）所有建筑物、构筑物和上述各类场所以外的其他场所室内，以及其公共走廊、楼梯、电梯、屋顶、阳台、窗口；
（十）其他具有火灾、爆炸危险的场所和消防安全重点单位。
-/

/- 划定禁放事项的公告义务。澄海区、潮阳区、潮南区及南澳县政府须向社会公告其划定的禁放区域、时间和种类。 -/
def designationPublication (chenghai chaoyang chaonan nanao : Bool) : Bool :=
  chenghai || chaoyang || chaonan || nanao

theorem DesignationPublicationRule (chenghai chaoyang nanao : Bool) : designationPublication chenghai chaoyang true nanao = true := by
  simp [designationPublication]

example : designationPublication false false true false = true := by decide
example : designationPublication false false false false = false := by decide

/- 原文
第三条　因重大公共活动、重大节日申请举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法向市或者区（县）公安部门提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放。
前款所称的重大公共活动、重大节日，按照分级管理的原则，由市或者区（县）人民政府组织制定实施细则，并向社会公布。
-/

/- 实施细则的公布。重大公共活动、重大节日的实施细则由相应层级政府组织制定并向社会公布。 -/
def eventRulesPublication (rulesFormulated publiclyReleased : Bool) : Bool :=
  rulesFormulated && publiclyReleased

theorem EventRulesPublicationRule  : eventRulesPublication true false = false := by
  simp [eventRulesPublication]

example : eventRulesPublication true true = true := by decide
example : eventRulesPublication true false = false := by decide

/- 原文
第六条　任何单位和个人可以通过12345政务服务便民热线、“110”报警电话等途径，举报违法燃放烟花爆竹的行为。受理举报单位应当对举报人予以保密。
-/

/- 举报人保密。受理举报的单位应当对举报人保密。 -/
def reporterConfidentiality (reportAccepted identityDisclosed : Bool) : Bool :=
  !reportAccepted || !identityDisclosed

theorem ReporterConfidentialityRule  : reporterConfidentiality true true = false := by
  simp [reporterConfidentiality]

example : reporterConfidentiality true false = true := by decide
example : reporterConfidentiality true true = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市禁止燃放烟花爆竹规定»
