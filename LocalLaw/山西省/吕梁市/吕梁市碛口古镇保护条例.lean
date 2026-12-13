import Std

/- 《吕梁市碛口古镇保护条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2019-12-02，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市碛口古镇保护条例»

/- 原文
第三条　本条例所称碛口古镇（以下简称古镇），是指古镇相接的黄河中线以东，西头村东湫水河岸以西，卧虎山山脊线外100米以南，河南坪所傍山山脊线以北（包括麒麟滩）之间的区域。
-/

/- 古镇地理范围。以条文划定的四至为界，并明确包括麒麟滩 -/
def inAncientTown (eastOfYellowRiver westOfQiuRiver southOfWohuBoundary
    northOfHenanpingRidge onQilintan : Bool) : Bool :=
  (eastOfYellowRiver && westOfQiuRiver && southOfWohuBoundary &&
    northOfHenanpingRidge) || onQilintan

theorem outside_without_all_boundaries_or_qilintan (east west south north : Bool)
    (outside : (east && west && south && north) = false) :
    inAncientTown east west south north false = false := by
  simpa [inAncientTown] using outside

example : inAncientTown true true true true false = true := by decide
example : inAncientTown true true false true false = false := by decide
example : inAncientTown true true false true true = true := by decide

/- 原文
第二十四条　在古镇保护范围内未经相关部门批准不得从事下列活动：
（一）开设店铺；
（二）从事住宿、餐饮、娱乐业；
（三）开办博物馆、展览馆、图书馆、纪念馆、民俗传习馆所；
（四）开办手工作坊，制作工艺品及旅游产品；
（五）举办大型表演活动；
（六）设置宣传促销点；
（七）举办商品展销活动;
（八）拍摄电影电视；
（九）设置商业广告、标牌；
（十）从事导游活动。
  法律责任
-/

/- 第一项与第七项。在古镇保护范围内开设店铺或者举办商品展销活动，未经相关部门批准不得进行 -/
def listedTradeProhibited (inProtectedArea opensShop holdsTradeFair approved : Bool) : Bool :=
  inProtectedArea && (opensShop || holdsTradeFair) && !approved

theorem listed_trade_without_approval_prohibited (shop fair : Bool)
    (listed : (shop || fair) = true) :
    listedTradeProhibited true shop fair false = true := by
  simp [listedTradeProhibited, listed]

example : listedTradeProhibited true false true false = true := by decide
example : listedTradeProhibited true true false true = false := by decide
example : listedTradeProhibited false true false false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市碛口古镇保护条例»
