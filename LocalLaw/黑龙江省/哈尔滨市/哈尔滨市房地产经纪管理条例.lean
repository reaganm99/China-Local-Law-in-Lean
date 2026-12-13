import Std

/- 《哈尔滨市房地产经纪管理条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2021-11-03，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市房地产经纪管理条例»

/- 原文
第四十六条　本条例所称存量房，是指已取得房屋权属证书的房屋，但房地产开发企业办理首次登记的房屋除外。
-/

/- 存量房定义和首次登记例外。有房屋权属证书的房屋纳入，开发企业办理首次登记的房屋除外 -/
def existingHomeScope (house hasTitleCertificate firstRegisteredByRealEstateDeveloper : Bool) : Bool :=
  house && hasTitleCertificate && !firstRegisteredByRealEstateDeveloper

theorem existingHomeScopeBoundary :
    existingHomeScope true true false = true ∧ existingHomeScope true true true = false := by decide

example : existingHomeScope true true false = true := by decide
example : existingHomeScope true true true = false := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市房地产经纪管理条例»
