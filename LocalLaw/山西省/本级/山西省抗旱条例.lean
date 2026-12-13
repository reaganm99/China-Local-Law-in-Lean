import Std

/- 《山西省抗旱条例》
山西省人民代表大会常务委员会 · 索引公布日 2011-05-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
-/

namespace LocalLaw.«山西省».«本级».«山西省抗旱条例»

/- 原文
第十六条　县级以上人民政府水行政主管部门应当组织做好下列水源工程及其配套设施的建设、管理和维护，保障严重干旱期间辖区居民基本生活用水和重点生产用水需求:
（一）人口相对集中区、成片饮用浅层井水区和季节性缺水区的城镇抗旱应急备用水源工程;
（二）农村饮用水抗旱应急备用水源工程;
（三）粮食主产区、商品粮基地、经济作物商品基地、畜牧业生产基地的抗旱应急水源工程。
抗旱应急水源由县级以上人民政府防汛抗旱指挥机构负责启用和调度。
-/

/- 第一款所列水源工程的组织管理。按城镇应急备用、农村饮用备用和重点生产应急三类工程判定是否列入水行政主管部门的建设、管理和维护职责 -/
inductive SourceProject where
  | urbanEmergencyReserve (inConcentratedPopulation shallowWellDrinking seasonalShortage : Bool)
  | ruralDrinkingEmergencyReserve
  | productionEmergency (mainGrain commodityGrain commercialCrop livestockBase : Bool)
  | other

def requiresWaterDepartmentManagement : SourceProject → Bool
  | .urbanEmergencyReserve concentrated shallow seasonal => concentrated || shallow || seasonal
  | .ruralDrinkingEmergencyReserve => true
  | .productionEmergency mainGrain commodityGrain commercialCrop livestock =>
      mainGrain || commodityGrain || commercialCrop || livestock
  | .other => false

theorem mainGrainEmergencySourceCovered (commodityGrain commercialCrop livestock : Bool) :
    requiresWaterDepartmentManagement (.productionEmergency true commodityGrain commercialCrop livestock) =
      true := rfl

example : requiresWaterDepartmentManagement (.urbanEmergencyReserve false false true) = true := rfl
example : requiresWaterDepartmentManagement (.productionEmergency false false false false) = false := rfl

/- 原文
第二十四条　发布严重干旱或者特大干旱预警后，县级以上人民政府防汛抗旱指挥机构除采取本条例第二十三条第一款规定的措施外，还应当向本级人民政府申请采取下列措施:
（一）压减供水指标;
（二）限制或者暂停高耗水的工业、服务业等行业用水;
（三）限制或者暂停排放工业污水;
（四）缩小农业供水范围或者减少农业供水量;
（五）限时或者限量供应城镇居民生活用水;
（六）其他措施。
有关部门和单位应当在采取前款规定的措施三日前发布公告，告知有关单位和个人。
-/

/- 第二款的提前公告。对属于第一款的措施，按措施采取日前至少三日发布公告并告知有关单位和个人检查公告义务 -/
def satisfiesAdvanceNotice (coveredMeasure announcementIssued partiesInformed : Bool)
    (daysBefore : Nat) : Bool :=
  !coveredMeasure || (announcementIssued && partiesInformed && decide (3 ≤ daysBefore))

theorem twoDaysNoticeInsufficient : satisfiesAdvanceNotice true true true 2 = false := rfl

example : satisfiesAdvanceNotice true true true 3 = true := rfl
example : satisfiesAdvanceNotice true true false 4 = false := rfl

end LocalLaw.«山西省».«本级».«山西省抗旱条例»
