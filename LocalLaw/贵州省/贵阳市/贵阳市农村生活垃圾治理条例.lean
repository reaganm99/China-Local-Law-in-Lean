import Std

/- 《贵阳市农村生活垃圾治理条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市农村生活垃圾治理条例»

/- 原文
第二条　本条例适用于本市除城镇和县级人民政府根据城乡一体化管理需要确定范围以外的区域，生活垃圾的清扫保洁和分类投放、分类收集、分类运输、分类处理以及相关活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
-/

/- 地域、活动及生活垃圾范围。排除城镇及县级人民政府依城乡一体化管理需要确定的范围。纳入其余市内地区的所列生活垃圾治理及相关活动。生活垃圾包含日常生活或为日常生活提供服务产生的固体废物，以及依法视为生活垃圾的固体废物。 -/
def householdWaste (solid dailyLife dailyService legallyDeemed : Bool) : Bool :=
  solid && (dailyLife || dailyService || legallyDeemed)

def applies (inCity town countyDesignated coveredActivity household : Bool) : Bool :=
  inCity && !(town || countyDesignated) && coveredActivity && household

theorem countyDesignatedAreaExcluded :
    applies true false true true (householdWaste true true false false) = false := by decide

example : applies true false false true (householdWaste true false false true) = true := by decide
example : applies true true false true (householdWaste true false true false) = false := by decide
example : applies true false false true (householdWaste false true false false) = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市农村生活垃圾治理条例»
