import Std

/- 《济宁市烟花爆竹燃放管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2020-07-25，施行日 2020-07-25
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市烟花爆竹燃放管理条例»

/- 原文
第六条　广播、电视、报刊、网络等媒体单位和户外广告经营者、发布者应当开展依法燃放烟花爆竹和移风易俗的公益宣传。
学校应当对学生开展依法燃放烟花爆竹知识的教育。
居民委员会、村民委员会、物业服务企业应当配合有关部门、单位做好依法燃放烟花爆竹管理和宣传教育工作。
-/

/- 公益宣传责任。媒体单位和户外广告经营者、发布者承担公益宣传责任。 -/
def publicityDuty (mediaUnit outdoorAdvertisingOperator outdoorAdvertisingPublisher : Bool) : Bool :=
  mediaUnit || outdoorAdvertisingOperator || outdoorAdvertisingPublisher

theorem publicityDuty_condition : publicityDuty false false true = true := rfl

example : publicityDuty false true false = true := by decide
example : publicityDuty false false false = false := by decide

/- 原文
第九条　禁止以下列方式燃放烟花爆竹：
（一）向人群、车辆、建筑物、地下管网、公共绿地抛掷；
（二）从建筑物内向外抛掷；
（三）妨碍行人、车辆安全通行；
（四）其他危害公共安全和人身、财产安全的方式。
-/

/- 妨碍交通的禁止情形。条文涵盖妨碍行人或者车辆安全通行的情形。 -/
def trafficObstructionProhibited (pedestriansObstructed vehiclesObstructed : Bool) : Bool :=
  pedestriansObstructed || vehiclesObstructed

theorem trafficObstructionProhibited_condition : trafficObstructionProhibited false true = true := rfl

example : trafficObstructionProhibited true false = true := by decide
example : trafficObstructionProhibited false false = false := by decide

/- 原文
第十条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）高架路、过街天桥、立交桥、隧道；
（四）建筑物的走廊、楼梯、屋顶、阳台、窗口；
（五）仓库、停车场；
（六）商场、集贸市场、娱乐场所等人员密集场所；
（七）机关办公区域、医疗机构、教育机构、养老机构、公共文化场所、宗教活动场所；
（八）易燃易爆物品生产、经营、储存单位；
（九）输变电、燃气、燃油等设施安全保护区内；
（十）公园、绿地、景区、山林、苗圃、草原、湿地等重点防火区；
（十一）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
经营管理单位或者产权单位应当在前款规定的地点设置明显的禁止燃放警示标志，并做好防护工作。
-/

/- 禁止燃放地点的警示标志职责。经营管理单位或者产权单位应在本条规定的禁止燃放地点设置明显的警示标志。 -/
def warningSignDuty (prohibitedSite managingUnit owningUnit : Bool) : Bool :=
  prohibitedSite && (managingUnit || owningUnit)

theorem warningSignDuty_condition : warningSignDuty true false true = true := rfl

example : warningSignDuty true true false = true := by decide
example : warningSignDuty false true true = false := by decide

/- 原文
第十三条　县（市）人民政府根据本辖区实际，可以确定限制或者禁止燃放烟花爆竹的时间、地点和种类，并向社会公布。
-/

/- 县市公布义务。县（市）政府确定相关时间、地点或种类限制或者禁令后应向社会公布。 -/
def countyPublicationDuty (countyOrCountyCityGovernment madeDetermination : Bool) : Bool :=
  countyOrCountyCityGovernment && madeDetermination

theorem countyPublicationDuty_condition : countyPublicationDuty true false = false := rfl

example : countyPublicationDuty true true = true := by decide
example : countyPublicationDuty false true = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府根据公共安全需要，可以对烟花爆竹购买者采取实名制登记等安全管理措施。
烟花爆竹批发企业应当健全烟花爆竹流向登记档案。
烟花爆竹批发企业和零售经营者应当在经营场所显著位置张贴依法燃放烟花爆竹的相关规定。
-/

/- 经营场所张贴义务。烟花爆竹批发企业和零售经营者均须在经营场所显著位置张贴相关规定。 -/
def postingDuty (wholesaler retailer : Bool) : Bool :=
  wholesaler || retailer

theorem postingDuty_condition : postingDuty false true = true := rfl

example : postingDuty true false = true := by decide
example : postingDuty false false = false := by decide

/- 原文
第十九条　公安、应急管理等部门的工作人员，在对烟花爆竹燃放、经营等行为的监管工作中，滥用职权、玩忽职守、徇私舞弊的，依法追究相关责任。
-/

/- 监管人员责任。监管工作中滥用职权、玩忽职守、徇私舞弊依法追究责任。 -/
def supervisoryAccountability (inSupervisoryWork abuse neglect favoritism : Bool) : Bool :=
  inSupervisoryWork && (abuse || neglect || favoritism)

theorem supervisoryAccountability_condition (a f : Bool) : supervisoryAccountability true a true f = true := by cases a <;> rfl

example : supervisoryAccountability true false false true = true := by decide
example : supervisoryAccountability false true true true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市烟花爆竹燃放管理条例»
