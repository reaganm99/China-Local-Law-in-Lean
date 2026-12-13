import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第十一条（节选）　禁止在下列区域内从事海域养殖活动：（一）国家、省确定的航道、锚地、港区；（二）九龙江口红树林自然保护区、漳江口红树林自然保护区、东山珊瑚自然保护区等重点保护区的核心区和缓冲区；
按引导语核对前两项的归属
-/
def check_d9b4be4ef8e4_11 : Rule :=
  ⟨"禁止在下列区域内从事海域养殖活动", .member, "国家、省确定的航道、锚地、港区", "九龙江口红树林自然保护区、漳江口红树林自然保护区、东山珊瑚自然保护区等重点保护区的核心区和缓冲区"⟩
theorem rule_d9b4be4ef8e4_11 (e : Evidence) (i : Position) :
    review check_d9b4be4ef8e4_11 e i = .listed ↔
    e.applies check_d9b4be4ef8e4_11 i (words check_d9b4be4ef8e4_11 i) = .yes ∧
    e.fact check_d9b4be4ef8e4_11 i (words check_d9b4be4ef8e4_11 i) = .yes :=
  positive_iff check_d9b4be4ef8e4_11 e i
example : tests check_d9b4be4ef8e4_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
