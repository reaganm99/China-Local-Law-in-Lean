import Std

/-
《北京市矿产资源管理条例》 · 1998年4月16日通过，2006年7月28日第一次修正，2016年11月25日第二次修正
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
-/

namespace LocalLaw.«北京市».«矿产资源管理»

/- 原文
第十八条
地质矿产行政主管部门应当自颁发采矿许可证之日起90日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
-/

-- 仅判断矿区范围公告义务，假定已经颁发采矿许可证。
-- 天数为从颁证日起计至公告日经过的天数。界桩和地面标志另有规定。
@[reducible]
def announcementMeetsDeadline (announced : Bool) (elapsedDays : Nat) : Prop :=
  announced = true ∧ elapsedDays ≤ 90

theorem announcementOnDayNinetyMeetsDeadline :
    announcementMeetsDeadline true 90 := by decide

example : announcementMeetsDeadline true 89 := by decide
example : ¬ announcementMeetsDeadline true 91 := by decide
example : ¬ announcementMeetsDeadline false 90 := by decide

end LocalLaw.«北京市».«矿产资源管理»


/- 《北京市矿产资源管理条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286e47252c85
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
-/

namespace LocalLaw.«北京市».«本级».«北京市矿产资源管理条例».Extra15

/- 原文
第十五条　本市对汉白玉、地热、矿泉水以及市人民政府确定的其他矿产资源实行保护性限量开采。
-/

/- 保护性限量开采的资源范围。本市对白玉类条列矿产、地热、矿泉水或市政府确定的其他矿产实行保护性限量开采 -/
def protectiveMineralExtractionQuota (withinBeijing whiteMarble geothermalResource mineralWater otherMunicipallyDesignatedMineral : Bool) : Bool :=
  withinBeijing && (whiteMarble || geothermalResource || mineralWater || otherMunicipallyDesignatedMineral)

theorem protectiveMineralExtractionQuotaBoundary :
    protectiveMineralExtractionQuota true true true true true = true ∧ protectiveMineralExtractionQuota false true true true true = false := by decide

example : protectiveMineralExtractionQuota true true true true true = true := by decide
example : protectiveMineralExtractionQuota false true true true true = false := by decide

/- 原文
第十九条　区有关行政主管部门对未取得采矿许可证的，不予办理矿山企业营业执照和采矿所需要的爆炸物品、剧毒物品使用许可证。
-/

/- 未取得采矿许可证不办企业执照。申请矿山企业营业执照时未取得采矿许可证，区有关部门不予办理 -/
def miningBusinessLicenseBar (districtCompetentAuthority applicationForMiningEnterpriseLicense holdsMiningPermit : Bool) : Bool :=
  districtCompetentAuthority && applicationForMiningEnterpriseLicense && !holdsMiningPermit

theorem miningBusinessLicenseBarBoundary :
    miningBusinessLicenseBar true true false = true ∧ miningBusinessLicenseBar true true true = false := by decide

example : miningBusinessLicenseBar true true false = true := by decide
example : miningBusinessLicenseBar true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市矿产资源管理条例».Extra15
