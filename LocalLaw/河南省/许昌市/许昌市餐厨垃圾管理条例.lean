import Std

/- 《许昌市餐厨垃圾管理条例》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市餐厨垃圾管理条例»

/- 原文
第三条　本条例所称餐厨垃圾，是指居民家庭生活以外从事餐饮服务、集体供餐、食品加工的单位和其他生产经营者（以下简称餐厨垃圾产生者），在生产经营活动中产生的食物残渣、食品加工废料、废弃食用油脂、过期食品等。
前款所称废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 居民家庭生活以外生产经营中产生的法定类别废物属于餐厨垃圾。居民家庭生活以外生产经营中产生的法定类别废物属于餐厨垃圾 -/
def cateringWaste (householdLife fromBusiness coveredCategory : Bool) : Bool := !householdLife && fromBusiness && coveredCategory

theorem cateringWasteApplies : cateringWaste false true true = true := by decide

example : cateringWaste false true true = true := by decide
example : cateringWaste true false true = false := by decide

/- 原文
第二十七条　市城乡一体化示范区、经济技术开发区、东城区管委会，按照市人民政府规定的职责权限执行本条例。
-/

/- 三个指定区域管委会按市政府划定职责权限执行条例。三个指定区域管委会按市政府划定职责权限执行条例 -/
def committeeImplements (demonstrationZone developmentZone easternDistrict withinAuthority : Bool) : Bool := (demonstrationZone || developmentZone || easternDistrict) && withinAuthority

theorem committeeImplementsApplies : committeeImplements false true false true = true := by decide

example : committeeImplements false true false true = true := by decide
example : committeeImplements false true false false = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市餐厨垃圾管理条例»
