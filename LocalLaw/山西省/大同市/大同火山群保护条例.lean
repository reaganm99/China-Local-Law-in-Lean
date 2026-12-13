import Std

/- 《大同火山群保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
-/

namespace LocalLaw.«山西省».«大同市».«大同火山群保护条例»

/- 原文
第十一条　大同火山群内，禁止进行爆破、采石、采砂、开矿、取土、放牧、狩猎、采药、开垦、砍伐、烧荒以及其他对保护对象有损害的活动。法律、法规另有规定的除外。
-/

/- 区内放牧、开垦与其他损害活动。限定大同火山群内的放牧、开垦及其他损害保护对象的活动，并保留法律、法规另有规定的例外。 -/
def activityProhibited (inside grazing reclamation otherDamage statutoryException : Bool) : Bool :=
  inside && (grazing || reclamation || otherDamage) && !statutoryException

theorem listedActivityProhibited (inside grazing reclamation otherDamage statutoryException : Bool)
    (hInside : inside = true) (hListed : (grazing || reclamation) = true)
    (hException : statutoryException = false) :
    activityProhibited inside grazing reclamation otherDamage statutoryException = true := by
  cases grazing <;> cases reclamation <;>
    simp_all [activityProhibited]

example : activityProhibited true false true false false = true := by decide
example : activityProhibited true false true false true = false := by decide

/- 原文
第十二条　禁止任何单位和个人收购、加工、销售大同火山群内的浮石、火山渣等地质遗迹物品、产品，或者将上述物品、产品运出保护区。
-/

/- 区内地质遗迹物品和产品。对来自大同火山群内的地质遗迹物品或产品，分别表示收购、加工、销售及运出保护区四类禁止行为。 -/
def relicHandlingProhibited (fromVolcanoGroup geologicalRelicItemOrProduct
    purchasing processing selling removingFromReserve : Bool) : Bool :=
  fromVolcanoGroup && geologicalRelicItemOrProduct &&
    (purchasing || processing || selling || removingFromReserve)

theorem removalProhibited (purchasing processing selling : Bool) :
    relicHandlingProhibited true true purchasing processing selling true = true := by
  simp [relicHandlingProhibited]

example : relicHandlingProhibited true true false false true false = true := by decide
example : relicHandlingProhibited false true false false false true = false := by decide

end LocalLaw.«山西省».«大同市».«大同火山群保护条例»


/- 《大同火山群保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
-/

namespace LocalLaw.«山西省».«大同市».«大同火山群保护条例».Extra9

/- 原文
第九条　大同火山群地质遗迹按照资源特点、综合价值和分布特征，分别实施一级、二级、三级保护。
（一）火山群园区，一级保护范围：金山、黑山、狼窝山和小山、牌楼山、老虎山、阁老山、昊天山、东坪山、双山火山口及附近的火山渣锥、熔岩锥的范围；二级保护范围：金山周边熔岩构造，磨儿山、昊天山周边火山喷发堆积物，不高山、甘庄火山、山自造山、阁老山周边火山喷发堆积物，东坪山周边火山构造的范围；三级保护范围：分布于狼窝山、金山、昊天山、牛头山、老虎山、牌楼山、东坪山附近的熔岩构造和烘烤土范围。
（二）桑干河园区，一级保护范围：以河道砂与枕状玄武岩互层剖面和峡谷中的玄武岩离锥山为主的范围；二级保护范围：乌龙峡至小龙门玄武岩河道内熔岩构造、鹅毛疙瘩熔岩锥的范围；三级保护范围：册田水库北岸玄武岩地貌、桑干河河道及两岸熔岩构造。
（三）秋林峪园区，一级保护范围：秋林山麓半锥混合火山、东窑熔岩锥、龙堡熔岩锥的范围；二级保护范围：大峪口山麓半锥混合火山的范围；三级保护范围：分布于秋林火山东窑熔岩锥、龙堡熔岩锥的范围、大峪口火山、东团堡熔岩锥附近的小型火山喷发产物及秋林峪园区内的其他地质遗迹范围。
-/

/- 火山群园区一级和桑干河园区一级的部分地域。两园区列明地质遗迹实行分级保护，金山黑山等火山口及指定砂与玄武岩互层剖面等属一级 -/
def datongVolcanoParkProtectionClass (volcanoPark listedClassOneCraterFeatures sangganRiverPark listedClassOneGeologicalProfile : Bool) : Bool :=
  (volcanoPark && listedClassOneCraterFeatures) || (sangganRiverPark && listedClassOneGeologicalProfile)

theorem datongVolcanoParkProtectionClassBoundary :
    datongVolcanoParkProtectionClass true true true true = true ∧ datongVolcanoParkProtectionClass true false true false = false := by decide

example : datongVolcanoParkProtectionClass true true true true = true := by decide
example : datongVolcanoParkProtectionClass true false true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同火山群保护条例».Extra9
