import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十五条（节选）　物业服务企业应当在物业管理区域内公共信息宣传栏等显著位置公示并及时更新下列信息：（一）物业服务企业营业执照、项目负责人基本情况、联系方式以及物业服务投诉电话；（二）物业服务事项和标准、收费标准和方式；
列举前两项分别核对
-/
def check_b4d71d310d83_55 : Rule :=
  ⟨"物业服务企业应当在物业管理区域内公共信息宣传栏等显著位置公示并及时更新下列信息", .must, "物业服务企业营业执照、项目负责人基本情况、联系方式以及物业服务投诉电话", "物业服务事项和标准、收费标准和方式"⟩
theorem rule_b4d71d310d83_55 (e : Evidence) (i : Position) :
    review check_b4d71d310d83_55 e i = .fulfilled ↔
    e.applies check_b4d71d310d83_55 i (words check_b4d71d310d83_55 i) = .yes ∧
    e.fact check_b4d71d310d83_55 i (words check_b4d71d310d83_55 i) = .yes :=
  positive_iff check_b4d71d310d83_55 e i
example : tests check_b4d71d310d83_55 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十条（节选）　网格化服务管理事项包括下列基本内容：（一）宣传党和国家的方针政策和法律法规；（二）依法采集、报送网格内人口、家庭、单位等基础信息；
列举前两项归类核对
-/
def check_17b46ae77474_10 : Rule :=
  ⟨"网格化服务管理事项包括下列基本内容", .member, "宣传党和国家的方针政策和法律法规", "依法采集、报送网格内人口、家庭、单位等基础信息"⟩
theorem rule_17b46ae77474_10 (e : Evidence) (i : Position) :
    review check_17b46ae77474_10 e i = .listed ↔
    e.applies check_17b46ae77474_10 i (words check_17b46ae77474_10 i) = .yes ∧
    e.fact check_17b46ae77474_10 i (words check_17b46ae77474_10 i) = .yes :=
  positive_iff check_17b46ae77474_10 e i
example : tests check_17b46ae77474_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第五条（节选）　保护区管理机构的职责是：（一）贯彻执行国家、省、市有关自然保护区的法律、法规；（二）调查自然资源并建立档案，组织环境监测，维护保护区内的海洋自然环境和资源；
列举前两项归类核对
-/
def check_a390109c28f6_5 : Rule :=
  ⟨"保护区管理机构的职责是", .member, "贯彻执行国家、省、市有关自然保护区的法律、法规", "调查自然资源并建立档案，组织环境监测，维护保护区内的海洋自然环境和资源"⟩
theorem rule_a390109c28f6_5 (e : Evidence) (i : Position) :
    review check_a390109c28f6_5 e i = .listed ↔
    e.applies check_a390109c28f6_5 i (words check_a390109c28f6_5 i) = .yes ∧
    e.fact check_a390109c28f6_5 i (words check_a390109c28f6_5 i) = .yes :=
  positive_iff check_a390109c28f6_5 e i
example : tests check_a390109c28f6_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
