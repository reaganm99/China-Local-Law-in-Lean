import Std

/- 《泰州市农业面源污染防治条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市农业面源污染防治条例»

/- 原文
第二条　在本市行政区域内开展农业面源污染防治相关工作，应当遵守本条例。
-/

/- 农业面源污染防治工作地域范围。在本市行政区域内开展农业面源污染防治相关工作，应当遵守本条例。 -/
def inArticle2Scope (withinCity relevantWork : Bool) : Bool :=
  withinCity && relevantWork

theorem article2_scope (withinCity relevantWork : Bool)
    (localWork : withinCity = true) (related : relevantWork = true) :
    inArticle2Scope withinCity relevantWork = true := by
  simp [inArticle2Scope, localWork, related]

example : inArticle2Scope true true = true := by decide
example : inArticle2Scope false true = false := by decide

/- 原文
第二十九条　市、县级市（区）人民政府应当建立完善病死动物无害化处理体系。
染疫畜禽及其排泄物、染疫畜禽产品、病死或者死因不明的畜禽和水产养殖中大量死亡的鱼、蟹等，应当按照有关规定进行深埋、化制、焚烧或者交由无害化处理（收集）场所集中处理，严禁随意处置。
水产养殖户应当按照规定及时利用和处置养殖中产生的废弃水草，不得弃置于河道、湖泊、沟渠等水体及其最高水位线以下的滩地、岸坡。
-/

/- 第一款人民政府职责。市、县级市（区）人民政府应当建立完善病死动物无害化处理体系。 -/
inductive Article29Actor where
  | cityGovernment
  | countyLevelGovernment
  | other

def article29SystemDuty : Article29Actor → Bool
  | .cityGovernment | .countyLevelGovernment => true
  | .other => false

theorem article29_governments (actor : Article29Actor)
    (localGovernment : actor = .cityGovernment ∨ actor = .countyLevelGovernment) :
    article29SystemDuty actor = true := by
  rcases localGovernment with h | h <;> simp [h, article29SystemDuty]

example : article29SystemDuty .countyLevelGovernment = true := by decide
example : article29SystemDuty .other = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市农业面源污染防治条例»
