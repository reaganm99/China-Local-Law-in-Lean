import Std

/- 《衡阳市森林防火条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2019-02-18，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccd168abe12dc
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市森林防火条例»

/- 原文
第一条　根据《中华人民共和国森林法》、国务院《森林防火条例》、《湖南省森林防火若干规定》等有关法律法规，结合本市实际，制定本条例。
-/

/- 制定依据。条例所列三项规范为明示制定依据。 -/
def isNamedBasis (norm : Nat) : Bool :=
  norm == 1 || norm == 2 || norm == 3

theorem isNamedBasis_positive : isNamedBasis 2 = true := by decide

example : isNamedBasis 2 = true := by decide

example : isNamedBasis 4 = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内的森林火灾预防、扑救和灾后处置。但是，城市市区的除外。
-/

/- 地域适用。本市行政区域内且位于城市市区以外的有关森林火灾事务适用。 -/
def withinTerritorialScope (inCity urbanDistrict : Bool) : Bool :=
  inCity && !urbanDistrict

theorem withinTerritorialScope_positive : withinTerritorialScope true false = true := by decide

example : withinTerritorialScope true false = true := by decide

example : withinTerritorialScope true true = false := by decide

/- 原文
第四条　市、县（市、区）人民政府应当设立由行政首长担任指挥长的森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作。
市、县（市、区）森林防火主管部门负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作;其他有关部门按照职责分工，负责有关的森林防火工作。
有森林防火任务的乡（镇）人民政府、街道办事处应当组织人员巡山护林，开展森林火灾隐患排查、应急处置等森林防火工作。有森林防火任务的村（居）民委员会应当将森林防火纳入村规民约、居民公约，明确责任人员，协助做好森林防火工作。
国有林场以及自然保护区、风景名胜区、森林公园等特殊保护区域的管理机构应当配备专职或者兼职人员，做好管理范围内的森林防火工作。森林、林木、林地经营者在其经营范围内承担森林防火责任，落实森林防火管理人员和防火措施。
-/

/- 政府组织职责。市、县级政府有设立指挥机构的义务。 -/
def mustEstablishCommandBody (municipal countyLevel : Bool) : Bool :=
  municipal || countyLevel

theorem mustEstablishCommandBody_positive : mustEstablishCommandBody false true = true := by decide

example : mustEstablishCommandBody false true = true := by decide

example : mustEstablishCommandBody false false = false := by decide

/- 原文
第五条　森林防火工作涉及两个以上行政区域的，应当由有关地方人民政府协商建立森林防火联防机制，或者由共同的上一级人民政府确定森林防火联防区域，成立联防组织，明确联防责任，定期召开联防会议，互通防火信息，共同处置火情，并加强监督检查。
-/

/- 跨区联防。涉及两个以上行政区域时应建立联防。 -/
def requiresJointPrevention (regions : Nat) : Bool :=
  decide (2 ≤ regions)

theorem requiresJointPrevention_positive : requiresJointPrevention 2 = true := by decide

example : requiresJointPrevention 2 = true := by decide

example : requiresJointPrevention 1 = false := by decide

/- 原文
第九条　市、县（市、区）人民政府应当根据森林防火实际需要，建设、配备下列基础设施和物资装备：
（**一**）完善森林防火信息指挥与通讯网络、远程视频监控、护林员定位管理等系统；
（二）配备森林防火交通运输工具、灭火器械和通信器材；
（三）建设防火隔离带，营造生物防火林带；
（四）修建森林防火应急道路，设置火情瞭望台、防火蓄水池、物资储备库、森林火灾扑救队伍营房等。有条件的地区建设航空灭火水源地、飞机临时停机坪等；
（五）其他应当建设或者配备的森林防火设施、装备。
-/

/- 政府配备职责。市、县级政府应当根据实际需要建设配备。 -/
def mustProvideFacilities (municipalOrCounty actualNeed : Bool) : Bool :=
  municipalOrCounty && actualNeed

theorem mustProvideFacilities_positive : mustProvideFacilities true true = true := by decide

example : mustProvideFacilities true true = true := by decide

example : mustProvideFacilities true false = false := by decide

/- 原文
第十条　穿越林区的电力、电信线路和石油、天然气管道，其建设单位或者经营单位应当在森林火灾危险地段开设防火隔离带，设置防火安全警示标志，并定期组织巡查。\
在林区经营宾馆、饭店、娱乐场所以及各种旅游观光项目的单位和个人，应当配备必要的森林防火设施、器材，设置森林防火警示标志。
-/

/- 经营主体警示职责。在林区经营宾馆、饭店、娱乐场所或旅游观光项目的单位和个人应设置森林防火警示标志。 -/
def requiresOperatorWarningSign (inForest lodging dining entertainment sightseeing : Bool) : Bool :=
  inForest && (lodging || dining || entertainment || sightseeing)

theorem requiresOperatorWarningSign_positive : requiresOperatorWarningSign true false false false true = true := by decide

example : requiresOperatorWarningSign true false false false true = true := by decide

example : requiresOperatorWarningSign false true true true true = false := by decide

/- 原文
第十七条　森林高火险期内，经县（市、区）人民政府批准，森林防火主管部门可以在森林防火区的主要路口设置临时性检查点，对进入森林防火区的车辆和人员实施防火安全检查。执行检查任务的人员应当佩戴由森林防火主管部门统一制发的专用标志。
-/

/- 行政批准条件。设立临时检查点须在森林高火险期且经县级人民政府批准，并限于防火区主要路口。 -/
def mayApproveTemporaryPoint (highRisk countyApproval mainJunction : Bool) : Bool :=
  highRisk && countyApproval && mainJunction

theorem mayApproveTemporaryPoint_positive : mayApproveTemporaryPoint true true true = true := by decide

example : mayApproveTemporaryPoint true true true = true := by decide

example : mayApproveTemporaryPoint true false true = false := by decide

/- 原文
第二十四条　建立森林火灾重点乡镇监管制度，有下列情形之一的乡（镇）人民政府、街道办事处，由市人民政府确定为重点监管对象：
（一）因森林火灾造成一人以上死亡或者三人以上重伤的；
（二）年度内辖区森林火灾受害面积超过有林地总面积千分之一的；
（三）发生持续十二小时未扑灭明火的森林火灾的；
（四）迟报、瞒报或者谎报森林火灾造成重大影响的。
被确定为重点监管对象的乡（镇）人民政府、街道办事处的监管期限一般为一年，对其主要负责人、分管负责人和直接责任人视情节轻重给予相应的处分。
-/

/- 重点监管触发条件。死亡一人以上、重伤三人以上、年度受害面积超过千分之一、明火持续十二小时未扑灭或重大报告影响之一即触发。 -/
def requiresKeySupervision (deaths seriousInjuries damage forestArea hours : Nat) (majorReportingImpact : Bool) : Bool :=
  decide (1 ≤ deaths) || decide (3 ≤ seriousInjuries) || decide (forestArea < 1000 * damage) || decide (12 ≤ hours) || majorReportingImpact

theorem requiresKeySupervision_positive : requiresKeySupervision 0 0 0 1000 12 false = true := by decide

example : requiresKeySupervision 0 0 0 1000 12 false = true := by decide

example : requiresKeySupervision 0 2 1 1000 11 false = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市森林防火条例»
