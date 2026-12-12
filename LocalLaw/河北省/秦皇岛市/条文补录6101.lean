import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第十一条（节选）　山海关古城保护对象包括：（一）世界文化遗产、全国重点文物保护单位万里长城------山海关；（二）山海关古城的传统格局、历史风貌以及与其相互依存的自然景观和环境；
列举前两项归类核对
-/
def check_0dc296fb761a_11 : Rule :=
  ⟨"山海关古城保护对象包括", .member, "世界文化遗产、全国重点文物保护单位万里长城------山海关", "山海关古城的传统格局、历史风貌以及与其相互依存的自然景观和环境"⟩
theorem rule_0dc296fb761a_11 (e : Evidence) (i : Position) :
    review check_0dc296fb761a_11 e i = .listed ↔
    e.applies check_0dc296fb761a_11 i (words check_0dc296fb761a_11 i) = .yes ∧
    e.fact check_0dc296fb761a_11 i (words check_0dc296fb761a_11 i) = .yes :=
  positive_iff check_0dc296fb761a_11 e i
example : tests check_0dc296fb761a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第八条（节选）　其职责包括：（一）宣传、贯彻、实施爱国卫生工作相关法律、法规、规章和方针、政策；（二）部署、协调和指导本行政区域内的爱国卫生工作，制定爱国卫生工作规划，组织实施监督检查、考核鉴定和效果评价；
列举前两项归类核对
-/
def check_56ab34e53f30_8 : Rule :=
  ⟨"其职责包括", .member, "宣传、贯彻、实施爱国卫生工作相关法律、法规、规章和方针、政策", "部署、协调和指导本行政区域内的爱国卫生工作，制定爱国卫生工作规划，组织实施监督检查、考核鉴定和效果评价"⟩
theorem rule_56ab34e53f30_8 (e : Evidence) (i : Position) :
    review check_56ab34e53f30_8 e i = .listed ↔
    e.applies check_56ab34e53f30_8 i (words check_56ab34e53f30_8 i) = .yes ∧
    e.fact check_56ab34e53f30_8 i (words check_56ab34e53f30_8 i) = .yes :=
  positive_iff check_56ab34e53f30_8 e i
example : tests check_56ab34e53f30_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
