import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关部门应当按照森林草原防火规划，加强下列森林草原防火基础设施建设和物资装备配备：（一）设置火险预警、火情监测设施，建立森林草原防火预警监测系统；（二）按照国家和省的有关标准，因地制宜营造生物防火林带；
按引导语核对前两项的归属
-/
def check_c23d817f35af_21 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当按照森林草原防火规划，加强下列森林草原防火基础设施建设和物资装备配备", .member, "设置火险预警、火情监测设施，建立森林草原防火预警监测系统", "按照国家和省的有关标准，因地制宜营造生物防火林带"⟩
theorem rule_c23d817f35af_21 (e : Evidence) (i : Position) :
    review check_c23d817f35af_21 e i = .listed ↔
    e.applies check_c23d817f35af_21 i (words check_c23d817f35af_21 i) = .yes ∧
    e.fact check_c23d817f35af_21 i (words check_c23d817f35af_21 i) = .yes :=
  positive_iff check_c23d817f35af_21 e i
example : tests check_c23d817f35af_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第三十六条（节选）　发生下列森林草原火灾，县（区）人民政府森林草原防灭火指挥机构应当立即报告市人民政府森林草原防灭火指挥机构：（一）发生在省、市（州）、县（区）交界地区的；（二）发生在自然保护区、以森林草原为主要景观资源的风景名胜区、森林公园、城市视野区的；
按引导语核对前两项的归属
-/
def check_c23d817f35af_36 : Rule :=
  ⟨"发生下列森林草原火灾，县（区）人民政府森林草原防灭火指挥机构应当立即报告市人民政府森林草原防灭火指挥机构", .member, "发生在省、市（州）、县（区）交界地区的", "发生在自然保护区、以森林草原为主要景观资源的风景名胜区、森林公园、城市视野区的"⟩
theorem rule_c23d817f35af_36 (e : Evidence) (i : Position) :
    review check_c23d817f35af_36 e i = .listed ↔
    e.applies check_c23d817f35af_36 i (words check_c23d817f35af_36 i) = .yes ∧
    e.fact check_c23d817f35af_36 i (words check_c23d817f35af_36 i) = .yes :=
  positive_iff check_c23d817f35af_36 e i
example : tests check_c23d817f35af_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
