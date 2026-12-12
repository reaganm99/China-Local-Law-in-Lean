import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
原文节选
第六条（节选）　红碱淖保护区管理机构主要职责是：（一）贯彻执行有关自然保护的法律法规和方针、政策；（二）组织编制、实施红碱淖保护区总体规划及专项规划；
列举前两项归类核对
-/
def check_78dccac06942_6 : Rule :=
  ⟨"红碱淖保护区管理机构主要职责是", .member, "贯彻执行有关自然保护的法律法规和方针、政策", "组织编制、实施红碱淖保护区总体规划及专项规划"⟩
theorem rule_78dccac06942_6 (e : Evidence) (i : Position) :
    review check_78dccac06942_6 e i = .listed ↔
    e.applies check_78dccac06942_6 i (words check_78dccac06942_6 i) = .yes ∧
    e.fact check_78dccac06942_6 i (words check_78dccac06942_6 i) = .yes :=
  positive_iff check_78dccac06942_6 e i
example : tests check_78dccac06942_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第十三条（节选）　统万城遗址的保护对象包括：（一）统万城遗址的历史风貌和自然环境；（二）外郭城、东城、西城以及城址外相关遗址；
列举前两项归类核对
-/
def check_e57a31b82af3_13 : Rule :=
  ⟨"统万城遗址的保护对象包括", .member, "统万城遗址的历史风貌和自然环境", "外郭城、东城、西城以及城址外相关遗址"⟩
theorem rule_e57a31b82af3_13 (e : Evidence) (i : Position) :
    review check_e57a31b82af3_13 e i = .listed ↔
    e.applies check_e57a31b82af3_13 i (words check_e57a31b82af3_13 i) = .yes ∧
    e.fact check_e57a31b82af3_13 i (words check_e57a31b82af3_13 i) = .yes :=
  positive_iff check_e57a31b82af3_13 e i
example : tests check_e57a31b82af3_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
