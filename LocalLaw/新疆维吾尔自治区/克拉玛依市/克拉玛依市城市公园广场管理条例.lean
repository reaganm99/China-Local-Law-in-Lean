import Std

/- 《克拉玛依市城市公园广场管理条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城市公园广场管理条例»

/- 原文
第九条　公园广场主要入口处应当设置游园示意图、简介、游园须知、禁止行为警示牌，路口应当设置指示标牌，水体等危险区域应当设置安全警示标志，健身、游乐等设施应当设置安全提示标志。
-/

/- 公园广场标示设置。分别核对主要入口的四类标示、路口指示牌、危险区域警示标志及设施安全提示标志 -/
structure ParkSignSite where
  mainEntrance : Bool := false
  junction : Bool := false
  hazardousArea : Bool := false
  facility : Bool := false
  map : Bool := false
  introduction : Bool := false
  visitorInstructions : Bool := false
  prohibitedConductSign : Bool := false
  directionSign : Bool := false
  hazardWarning : Bool := false
  facilityNotice : Bool := false

def parkSiteSignsCompliant (site : ParkSignSite) : Bool :=
  (!site.mainEntrance ||
    (site.map && site.introduction && site.visitorInstructions && site.prohibitedConductSign)) &&
  (!site.junction || site.directionSign) &&
  (!site.hazardousArea || site.hazardWarning) &&
  (!site.facility || site.facilityNotice)

theorem facilityRequiresSafetyNotice (site : ParkSignSite)
    (hFacility : site.facility = true) (hNotice : site.facilityNotice = false) :
    parkSiteSignsCompliant site = false := by
  simp [parkSiteSignsCompliant, hFacility, hNotice]

example : parkSiteSignsCompliant
    { mainEntrance := true, junction := true, hazardousArea := true, facility := true,
      map := true, introduction := true, visitorInstructions := true,
      prohibitedConductSign := true, directionSign := true, hazardWarning := true,
      facilityNotice := true } = true := rfl

example : parkSiteSignsCompliant
    { mainEntrance := true, map := true, introduction := true,
      prohibitedConductSign := true } = false := rfl

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市城市公园广场管理条例»
