import Std

/- 《张家口市无障碍设施建设管理条例》
张家口市人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
-/

namespace LocalLaw.«河北省».«张家口市».«张家口市无障碍设施建设管理条例»

/- 原文
第十条　建设无障碍设施应当遵守下列规定：
（一）城市的主要道路、主要商业区、大型居住区的人行天桥和人行地下通道，应当按照无障碍设施工程建设标准配备无障碍设施。人行道、公共建筑和公共交通设施的地面平整、防滑，在其出入口应当设置坡道或者缘石坡道；
（二）铺设的盲道保持连续，盲道上不得有电线杆及其拉线、地下检查井、树木、垃圾箱等障碍物，并与周边的人行天桥、人行地下通道和公共建筑、公共交通设施的无障碍设施相衔接；
（三）公共交通车辆的停靠站设置盲文站牌的，站牌的位置、高度、内容方便视力残疾人识别；
（四）公共服务场所设置服务台等设施的，同时设置低位服务设施；
（五）城市的主要道路、主要商业区和大型居住区的人行横道信号灯应当设置声响提示装置；
（六）无障碍设施按规定设置国际通用的无障碍标识，无障碍标识位置明显，内容表述清晰、规范，颜色鲜明，方便识别。
-/

/- 第四项低位服务设施。公共服务场所设置服务台等设施时须同时设置低位服务设施。 -/
def lowServiceFacilityCompliant (publicServiceVenue hasServiceCounter hasLowFacility : Bool) : Bool :=
  !(publicServiceVenue && hasServiceCounter) || hasLowFacility

theorem serviceCounterNeedsLowFacility :
    lowServiceFacilityCompliant true true false = false := by decide

example : lowServiceFacilityCompliant true true true = true := by decide
example : lowServiceFacilityCompliant true false false = true := by decide
example : lowServiceFacilityCompliant false true false = true := by decide

/- 原文
第十五条　对城镇已建成的不符合无障碍设施工程建设标准的道路、公共建筑、公共交通设施、居住建筑、居住区、公园、广场等，市、县级人民政府应当制定无障碍设施改造计划并组织实施。
无障碍设施改造由所有权人或者管理人负责。
-/

/- 既有城镇设施改造。本条列举范围内的城镇已建设施不符合无障碍建设标准时，市、县级政府须规划并组织改造。 -/
def mustPlanAndOrganizeRetrofit (alreadyBuilt urban coveredByArticle meetsStandard : Bool) : Bool :=
  alreadyBuilt && urban && coveredByArticle && !meetsStandard

theorem existingUrbanSiteTriggersRetrofitPlan
    (alreadyBuilt urban coveredByArticle : Bool)
    (hBuilt : alreadyBuilt = true) (hUrban : urban = true)
    (hCovered : coveredByArticle = true) :
    mustPlanAndOrganizeRetrofit alreadyBuilt urban coveredByArticle false = true := by
  simp [mustPlanAndOrganizeRetrofit, hBuilt, hUrban, hCovered]

example : mustPlanAndOrganizeRetrofit true true true false = true := by decide
example : mustPlanAndOrganizeRetrofit true true true true = false := by decide
example : mustPlanAndOrganizeRetrofit false true true false = false := by decide

end LocalLaw.«河北省».«张家口市».«张家口市无障碍设施建设管理条例»
