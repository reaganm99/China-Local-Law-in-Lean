import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四条（节选）　制定地方性法规应当遵循下列原则：（一）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；（二）科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性；
列举前两项分别核对
-/
def check_a8ca1805338b_4 : Rule :=
  ⟨"制定地方性法规应当遵循下列原则", .must, "符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威", "科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_a8ca1805338b_4 (e : Evidence) (i : Position) :
    review check_a8ca1805338b_4 e i = .fulfilled ↔
    e.applies check_a8ca1805338b_4 i (words check_a8ca1805338b_4 i) = .yes ∧
    e.fact check_a8ca1805338b_4 i (words check_a8ca1805338b_4 i) = .yes :=
  positive_iff check_a8ca1805338b_4 e i
example : tests check_a8ca1805338b_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十三条（节选）　珠玑古巷历史文化资源保护对象主要包括：（一）珠玑古巷本体；（二）古驿道、古桥、古码头、古塔、古关隘、古楼、古巷等；
列举前两项归类核对
-/
def check_53ddcadd0308_13 : Rule :=
  ⟨"珠玑古巷历史文化资源保护对象主要包括", .member, "珠玑古巷本体", "古驿道、古桥、古码头、古塔、古关隘、古楼、古巷等"⟩
theorem rule_53ddcadd0308_13 (e : Evidence) (i : Position) :
    review check_53ddcadd0308_13 e i = .listed ↔
    e.applies check_53ddcadd0308_13 i (words check_53ddcadd0308_13 i) = .yes ∧
    e.fact check_53ddcadd0308_13 i (words check_53ddcadd0308_13 i) = .yes :=
  positive_iff check_53ddcadd0308_13 e i
example : tests check_53ddcadd0308_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
