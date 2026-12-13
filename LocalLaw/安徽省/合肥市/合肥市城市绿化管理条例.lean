import Std

/- 《合肥市城市绿化管理条例》
合肥市人民代表大会常务委员会 · 索引公布日 2018-06-08，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市城市绿化管理条例»

/- 原文
第三十九条　本条例所称城市绿地包括：
（一）公园绿地：指向社会公众开放，以游憩为主要功能，兼具生态、美化、防灾等作用的绿地；
（二）防护绿地：指城市中具有卫生、隔离和安全防护功能的绿地；
（三）附属绿地：指城市建设用地中绿地之外各类用地中的附属绿化用地；
（四）生产绿地：指为城市绿化提供苗木、花草、种子的苗圃、花圃、草圃等圃地；
（五）其他绿地：指对城市生态环境质量、居民休闲生活、城市景观和生物多样性保护有直接影响的绿地。
-/

/- 全文。城市绿地分公园、防护、附属、生产和其他五类。 -/
def urbanGreenLandCategories39 (urbanGreenLand publicRecreationPark protectiveGreen attachedGreen nurseryGreen ecologicalAndLandscapeGreen : Bool) : Bool := urbanGreenLand && (publicRecreationPark || protectiveGreen || attachedGreen || nurseryGreen || ecologicalAndLandscapeGreen)
theorem urbanGreenLandCategories39Positive : urbanGreenLandCategories39 true false false false true false = true := rfl
example : urbanGreenLandCategories39 true false false false true false = true := rfl
example : urbanGreenLandCategories39 false false false false true false = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市城市绿化管理条例»
