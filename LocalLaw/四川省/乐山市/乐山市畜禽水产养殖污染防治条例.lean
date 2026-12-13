import Std

/- 《乐山市畜禽水产养殖污染防治条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例»

/- 原文
第二条　本条例适用于本市行政区域内，规模以下畜禽养殖专业户、散养户（以下统称畜禽养殖者）和水产养殖者从事以经营为目的的养殖活动的污染防治，其具体认定标准由市人民政府制定并公布。
畜禽规模养殖污染防治依照国务院《畜禽规模养殖污染防治条例》执行。
-/

/- 养殖污染防治行政适用范围。乐山市内经营性规模以下畜禽养殖或经营性水产养殖的污染防治适用本条例。 -/
def art2Rule (inCity commercial belowScaleLivestock aquaculture : Bool) : Bool :=
  inCity && commercial && (belowScaleLivestock || aquaculture)

theorem commercialAquacultureWithinScope (inCity commercial belowScaleLivestock aquaculture : Bool)
    (h : (inCity && commercial && (belowScaleLivestock || aquaculture)) = true) : art2Rule inCity commercial belowScaleLivestock aquaculture = true := by
  exact h

example : art2Rule true true false true = true := by decide
example : art2Rule true false false true = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例»
