import Std

/- 《乌鲁木齐市节约用水管理条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2019-08-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市节约用水管理条例»

/- 原文
第十条　非居民生活用水包括工业用水，商业、服务业用水，农业用水，绿化、环卫、消防用水，基建用水和特殊用水等。
-/

/- 非居民生活用水分类。列举工商业、服务业、农业、绿化、环卫、消防、基建和特殊用水，并保留其他已确认用水 -/
inductive WaterUseCategory where
  | residentialDomestic | industrial | commercial | service | agricultural
  | landscaping | sanitation | firefighting | construction | special
  | otherConfirmedNonresidential | unclassified

def listedOrConfirmedNonresidentialUse : WaterUseCategory → Bool
  | .residentialDomestic | .unclassified => false
  | _ => true

theorem residential_use_excluded :
    listedOrConfirmedNonresidentialUse .residentialDomestic = false := rfl

example : listedOrConfirmedNonresidentialUse .industrial = true := rfl
example : listedOrConfirmedNonresidentialUse .unclassified = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市节约用水管理条例»
