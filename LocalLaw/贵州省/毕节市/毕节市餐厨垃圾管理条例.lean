import Std

/- 《毕节市餐厨垃圾管理条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市餐厨垃圾管理条例»

/- 原文
第三条　本条例所称餐厨垃圾，是指除居民家庭生活以外从事餐饮服务、集体供餐、食品加工等活动的餐厨垃圾产生者在生产和经营过程中产生的食物残余、食品加工废料、废弃食用油脂、过期食品等。
餐厨垃圾产生者包括餐馆、饭店、食堂、酒店、宾馆、食品经营和食品生产企业及其他从事餐饮服务、集体供餐、食品加工等活动的单位和个人。
废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 餐厨垃圾定义。餐饮服务、集体供餐、食品加工等活动的生产经营过程中产生的特定废弃物属于餐厨垃圾，排除居民家庭生活。 -/
def isCateringWaste (household coveredActivity businessWaste listedWasteKind : Bool) : Bool :=
  !household && coveredActivity && businessWaste && listedWasteKind

theorem householdWasteExcluded (activity business waste : Bool) :
    isCateringWaste true activity business waste = false := rfl

example : isCateringWaste false true true true = true := rfl
example : isCateringWaste true true true true = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市餐厨垃圾管理条例»
