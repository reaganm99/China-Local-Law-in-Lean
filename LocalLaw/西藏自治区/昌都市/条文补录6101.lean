import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第八条（节选）　各级爱卫会的主要职责是：（一）领导、协调本行政区域内的爱国卫生工作；（二）组织实施爱国卫生相关法律、法规、规章和政策；
列举前两项归类核对
-/
def check_3f81fb051c07_8 : Rule :=
  ⟨"各级爱卫会的主要职责是", .member, "领导、协调本行政区域内的爱国卫生工作", "组织实施爱国卫生相关法律、法规、规章和政策"⟩
theorem rule_3f81fb051c07_8 (e : Evidence) (i : Position) :
    review check_3f81fb051c07_8 e i = .listed ↔
    e.applies check_3f81fb051c07_8 i (words check_3f81fb051c07_8 i) = .yes ∧
    e.fact check_3f81fb051c07_8 i (words check_3f81fb051c07_8 i) = .yes :=
  positive_iff check_3f81fb051c07_8 e i
example : tests check_3f81fb051c07_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第二条（节选）　包括：（一）盐田卤池、盐井、盐田；（二）井盐晒制工艺；
列举前两项归类核对
-/
def check_32a775fc5d39_2 : Rule :=
  ⟨"包括", .member, "盐田卤池、盐井、盐田", "井盐晒制工艺"⟩
theorem rule_32a775fc5d39_2 (e : Evidence) (i : Position) :
    review check_32a775fc5d39_2 e i = .listed ↔
    e.applies check_32a775fc5d39_2 i (words check_32a775fc5d39_2 i) = .yes ∧
    e.fact check_32a775fc5d39_2 i (words check_32a775fc5d39_2 i) = .yes :=
  positive_iff check_32a775fc5d39_2 e i
example : tests check_32a775fc5d39_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
