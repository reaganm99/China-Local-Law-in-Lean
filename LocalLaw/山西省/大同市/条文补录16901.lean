import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第二十六条（节选）　农村公路的养护，按照工程性质、规模大小、技术难易程度划分为小修保养、中修、大修和改善四类：（一）小修保养工程：对管养范围内的农村公路及其工程设施进行预防性保养和修补其轻微损坏部分，使之经常保持完好状态；（二）中修工程：对管养范围内的农村公路及其工程设施的一般性磨损和局部损坏进行定期的加固，以恢复原状的小型工程项目；
按共同前提逐项核对前两项归属
-/
def check_fdc9dd0261d6_26 : Rule :=
  ⟨"农村公路的养护，按照工程性质、规模大小、技术难易程度划分为小修保养、中修、大修和改善四类", .member, "小修保养工程：对管养范围内的农村公路及其工程设施进行预防性保养和修补其轻微损坏部分，使之经常保持完好状态", "中修工程：对管养范围内的农村公路及其工程设施的一般性磨损和局部损坏进行定期的加固，以恢复原状的小型工程项目"⟩
theorem rule_fdc9dd0261d6_26 (e : Evidence) (i : Position) :
    review check_fdc9dd0261d6_26 e i = .listed ↔
    e.applies check_fdc9dd0261d6_26 i (words check_fdc9dd0261d6_26 i) = .yes ∧
    e.fact check_fdc9dd0261d6_26 i (words check_fdc9dd0261d6_26 i) = .yes :=
  positive_iff check_fdc9dd0261d6_26 e i
example : tests check_fdc9dd0261d6_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四十二条（节选）　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：（一）占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，责令限期改正；拒不改正的，处每只二百元罚款。（二）占用住宅小区楼顶、楼道、地下车库、绿地等公共区域饲养犬只的，责令限期改正；拒不改正的，处每只二百元罚款。
按共同前提逐项核对前两项归属
-/
def check_5432534a8641_42 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由城市管理部门予以处罚", .member, "占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，责令限期改正；拒不改正的，处每只二百元罚款", "占用住宅小区楼顶、楼道、地下车库、绿地等公共区域饲养犬只的，责令限期改正；拒不改正的，处每只二百元罚款"⟩
theorem rule_5432534a8641_42 (e : Evidence) (i : Position) :
    review check_5432534a8641_42 e i = .listed ↔
    e.applies check_5432534a8641_42 i (words check_5432534a8641_42 i) = .yes ∧
    e.fact check_5432534a8641_42 i (words check_5432534a8641_42 i) = .yes :=
  positive_iff check_5432534a8641_42 e i
example : tests check_5432534a8641_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第二条（节选）　文瀛湖保护范围分为一级保护区和二级保护区：（一）一级保护区即文瀛湖景区：东至柳莺路，南至恒安街，西至文瀛南北路，北至云州街以内的区域，包括文瀛湖水域及沿岸景观区；（二）二级保护区为文瀛湖景区外围城市规划确定的建设控制区：东至得大高速公路，南至高铁用地，西至永安路，北至云州街、北环路、得大高速公路以内的区域，以及主要入湖河道两岸外侧五十米以内的区域。
按共同前提逐项核对前两项归属
-/
def check_49f911ba85e6_2 : Rule :=
  ⟨"文瀛湖保护范围分为一级保护区和二级保护区", .member, "一级保护区即文瀛湖景区：东至柳莺路，南至恒安街，西至文瀛南北路，北至云州街以内的区域，包括文瀛湖水域及沿岸景观区", "二级保护区为文瀛湖景区外围城市规划确定的建设控制区：东至得大高速公路，南至高铁用地，西至永安路，北至云州街、北环路、得大高速公路以内的区域，以及主要入湖河道两岸外侧五十米以内的区域"⟩
theorem rule_49f911ba85e6_2 (e : Evidence) (i : Position) :
    review check_49f911ba85e6_2 e i = .listed ↔
    e.applies check_49f911ba85e6_2 i (words check_49f911ba85e6_2 i) = .yes ∧
    e.fact check_49f911ba85e6_2 i (words check_49f911ba85e6_2 i) = .yes :=
  positive_iff check_49f911ba85e6_2 e i
example : tests check_49f911ba85e6_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第十二条（节选）　在集中式饮用水水源保护区内，应当严格遵守下列规定：（一）禁止设置排污口；（二）禁止向水体排放油类、酸液、碱液或者剧毒废液；
按共同前提逐项核对前两项归属
-/
def check_c27d2bfe9133_12 : Rule :=
  ⟨"在集中式饮用水水源保护区内，应当严格遵守下列规定", .member, "禁止设置排污口", "禁止向水体排放油类、酸液、碱液或者剧毒废液"⟩
theorem rule_c27d2bfe9133_12 (e : Evidence) (i : Position) :
    review check_c27d2bfe9133_12 e i = .listed ↔
    e.applies check_c27d2bfe9133_12 i (words check_c27d2bfe9133_12 i) = .yes ∧
    e.fact check_c27d2bfe9133_12 i (words check_c27d2bfe9133_12 i) = .yes :=
  positive_iff check_c27d2bfe9133_12 e i
example : tests check_c27d2bfe9133_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
