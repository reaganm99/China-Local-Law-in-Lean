import Std

/- 《萍乡市烟花爆竹燃放管理条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2021-06-09，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保护环境，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 环境保护立法目的。以燃放管理和环境保护为本条目的的一个方面 -/
def environmentalAim (regulatesDischarge protectsEnvironment : Bool) : Bool := regulatesDischarge && protectsEnvironment
theorem environmentalAimPositive : environmentalAim true true = true := by decide
example : environmentalAim true true = true := by decide
example : environmentalAim true false = false := by decide

/- 原文
第六条　鼓励研发低污染、低噪音、无人身危害的新型烟花爆竹产品，倡导使用安全、环保的烟花爆竹替代产品。
-/

/- 第二分句的倡导事项。倡导兼具安全及环保属性的替代产品 -/
def recommendedAlternative (isAlternative safe ecoFriendly : Bool) : Bool := isAlternative && safe && ecoFriendly
theorem recommendedAlternativePositive : recommendedAlternative true true true = true := by decide
example : recommendedAlternative true true true = true := by decide
example : recommendedAlternative true true false = false := by decide

/- 原文
第七条　市人民政府应当依法确定禁止燃放烟花爆竹的区域并向社会公布。县（区）人民政府应当根据本辖区的实际情况依法确定禁止或者限制燃放烟花爆竹的时间、区域和种类，并向社会公布。
-/

/- 市级决定及公告程序。市政府依法确定禁放区域后应向社会公布 -/
def cityPublicationRequired (cityGovernment lawfullyDesignated : Bool) : Bool := cityGovernment && lawfullyDesignated
theorem cityPublicationRequiredPositive : cityPublicationRequired true true = true := by decide
example : cityPublicationRequired true true = true := by decide
example : cityPublicationRequired false true = false := by decide

/- 原文
第八条　下列场所禁止燃放烟花爆竹：
（一）火车站、汽车站等交通枢纽以及铁路线路安全保护区内；
（二）超市、商场、集贸市场、公共文化体育场所、公共娱乐场所等人员密集场所；
（三）国家机关、医疗机构、幼儿园、学校、儿童福利院、敬（养）老院；
（四）山林、草甸等重点防火区，自然保护地，饮用水水源一级保护区；
（五）加油（气）站、瓶装液化石油气供应站（点）、煤气站及粮、油、棉、麻等易燃易爆物品生产、销售、储存、使用场所以及输气管道安全保护区范围，工厂、矿山内严禁烟火的场所；
（六）文物保护、保存单位，军事、输变电设施安全保护区内和架空电力、通讯设施及其线路附近；
（七）市、县（区）人民政府规定禁止燃放烟花爆竹的其他场所。
-/

/- 第二项的集贸市场。集贸市场属于禁止燃放场所 -/
def marketDischargeProhibited (isMarket isDischarge : Bool) : Bool := isMarket && isDischarge
theorem marketDischargeProhibitedPositive : marketDischargeProhibited true true = true := by decide
example : marketDischargeProhibited true true = true := by decide
example : marketDischargeProhibited false true = false := by decide

/- 原文
第九条　重污染天气期间，本市行政区全域禁止燃放烟花爆竹。重污染天气预警信息和禁止燃放烟花爆竹的公告由市人民政府依法向社会发布。
-/

/- 第二句的公告主体及对象。市政府依法向社会发布重污染天气预警及禁放公告 -/
def pollutionPublicationComplete (cityGovernment warningPublished noticePublished : Bool) : Bool := cityGovernment && warningPublished && noticePublished
theorem pollutionPublicationCompletePositive : pollutionPublicationComplete true true true = true := by decide
example : pollutionPublicationComplete true true true = true := by decide
example : pollutionPublicationComplete true true false = false := by decide

/- 原文
第十三条　公安机关等部门及其工作人员在烟花爆竹燃放管理工作中有滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 处分对象。有列举的履职过错且人员承担直接责任时依法处分 -/
def directDiscipline (abuse neglect favoritism directlyResponsible : Bool) : Bool := (abuse || neglect || favoritism) && directlyResponsible
theorem directDisciplinePositive : directDiscipline false true false true = true := by decide
example : directDiscipline false true false true = true := by decide
example : directDiscipline false true false false = false := by decide

/- 原文
第十六条　萍乡经济技术开发区管理机构、萍乡武功山风景名胜区管理机构，按照本条例规定履行县级人民政府烟花爆竹燃放管理工作的职责。
-/

/- 办法规定的职责机关。两个指定管理机构均按条例履行县级政府的管理职责 -/
def countyDutiesApply (developmentZoneAuthority scenicAreaAuthority : Bool) : Bool := developmentZoneAuthority || scenicAreaAuthority
theorem countyDutiesApplyPositive : countyDutiesApply false true = true := by decide
example : countyDutiesApply false true = true := by decide
example : countyDutiesApply false false = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市烟花爆竹燃放管理条例»
