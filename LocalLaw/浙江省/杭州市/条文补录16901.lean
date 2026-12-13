import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第十条（节选）　编制城市供水水源开发利用规划的基本原则:（一）符合城市发展的需要和水资源统筹规划的要求，并与水的长期供求计划相协调；（二）优先利用地表水，严格控制并合理开采利用地下水；
按共同前提逐项核对前两项归属
-/
def check_0d59ff57251f_10 : Rule :=
  ⟨"编制城市供水水源开发利用规划的基本原则", .member, "符合城市发展的需要和水资源统筹规划的要求，并与水的长期供求计划相协调", "优先利用地表水，严格控制并合理开采利用地下水"⟩
theorem rule_0d59ff57251f_10 (e : Evidence) (i : Position) :
    review check_0d59ff57251f_10 e i = .listed ↔
    e.applies check_0d59ff57251f_10 i (words check_0d59ff57251f_10 i) = .yes ∧
    e.fact check_0d59ff57251f_10 i (words check_0d59ff57251f_10 i) = .yes :=
  positive_iff check_0d59ff57251f_10 e i
example : tests check_0d59ff57251f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十七条（节选）　城市供水设施的产权划分和管理责任：（一）从取水口到进户总水表以前的供水管道及设施（含总水表），产权属城市公共供水企业，并由其负责维护管理；（二）进户总水表以后的供水管道及其设施，分别依据产权所有关系负责维护管理；
按共同前提逐项核对前两项归属
-/
def check_0d59ff57251f_27 : Rule :=
  ⟨"城市供水设施的产权划分和管理责任", .member, "从取水口到进户总水表以前的供水管道及设施（含总水表），产权属城市公共供水企业，并由其负责维护管理", "进户总水表以后的供水管道及其设施，分别依据产权所有关系负责维护管理"⟩
theorem rule_0d59ff57251f_27 (e : Evidence) (i : Position) :
    review check_0d59ff57251f_27 e i = .listed ↔
    e.applies check_0d59ff57251f_27 i (words check_0d59ff57251f_27 i) = .yes ∧
    e.fact check_0d59ff57251f_27 i (words check_0d59ff57251f_27 i) = .yes :=
  positive_iff check_0d59ff57251f_27 e i
example : tests check_0d59ff57251f_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第三十五条（节选）　禁止任何单位和个人实施下列危及城市地下管线安全、妨碍城市地下管线正常使用的行为：（一）损坏、占用、擅自移动城市地下管线及其附属设施；（二）擅自移动、覆盖、涂改、拆除、损坏城市地下管线安全警示标志；
按共同前提逐项核对前两项归属
-/
def check_1173fc86e5ae_35 : Rule :=
  ⟨"禁止任何单位和个人实施下列危及城市地下管线安全、妨碍城市地下管线正常使用的行为", .member, "损坏、占用、擅自移动城市地下管线及其附属设施", "擅自移动、覆盖、涂改、拆除、损坏城市地下管线安全警示标志"⟩
theorem rule_1173fc86e5ae_35 (e : Evidence) (i : Position) :
    review check_1173fc86e5ae_35 e i = .listed ↔
    e.applies check_1173fc86e5ae_35 i (words check_1173fc86e5ae_35 i) = .yes ∧
    e.fact check_1173fc86e5ae_35 i (words check_1173fc86e5ae_35 i) = .yes :=
  positive_iff check_1173fc86e5ae_35 e i
example : tests check_1173fc86e5ae_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十一条（节选）　禁止在下列区域、位置设置户外广告设施：（一）文物保护单位、历史建筑；（二）透景围墙、护栏、道路隔离带；
按共同前提逐项核对前两项归属
-/
def check_614877fca674_11 : Rule :=
  ⟨"禁止在下列区域、位置设置户外广告设施", .member, "文物保护单位、历史建筑", "透景围墙、护栏、道路隔离带"⟩
theorem rule_614877fca674_11 (e : Evidence) (i : Position) :
    review check_614877fca674_11 e i = .listed ↔
    e.applies check_614877fca674_11 i (words check_614877fca674_11 i) = .yes ∧
    e.fact check_614877fca674_11 i (words check_614877fca674_11 i) = .yes :=
  positive_iff check_614877fca674_11 e i
example : tests check_614877fca674_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第三条（节选）　良渚古城遗址实行整体保护，保护对象包括：（一）城址：宫殿区、内城遗址、外城遗址、古河道等；（二）外围水利系统：山前长堤、谷口高坝、平原低坝等；
按共同前提逐项核对前两项归属
-/
def check_89cebb83f849_3 : Rule :=
  ⟨"良渚古城遗址实行整体保护，保护对象包括", .member, "城址：宫殿区、内城遗址、外城遗址、古河道等", "外围水利系统：山前长堤、谷口高坝、平原低坝等"⟩
theorem rule_89cebb83f849_3 (e : Evidence) (i : Position) :
    review check_89cebb83f849_3 e i = .listed ↔
    e.applies check_89cebb83f849_3 i (words check_89cebb83f849_3 i) = .yes ∧
    e.fact check_89cebb83f849_3 i (words check_89cebb83f849_3 i) = .yes :=
  positive_iff check_89cebb83f849_3 e i
example : tests check_89cebb83f849_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
