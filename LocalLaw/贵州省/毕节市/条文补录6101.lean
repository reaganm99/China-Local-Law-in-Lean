import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文节选
第八条（节选）　申请特许经营的法人或者其他组织，应当具备下列条件：（一）有稳定、安全的热源；（二）有相应从业资格的供热技术人员和安全管理人员；
列举前两项分别核对
-/
def check_16409ff17925_8 : Rule :=
  ⟨"申请特许经营的法人或者其他组织，应当具备下列条件", .must, "有稳定、安全的热源", "有相应从业资格的供热技术人员和安全管理人员"⟩
theorem rule_16409ff17925_8 (e : Evidence) (i : Position) :
    review check_16409ff17925_8 e i = .fulfilled ↔
    e.applies check_16409ff17925_8 i (words check_16409ff17925_8 i) = .yes ∧
    e.fact check_16409ff17925_8 i (words check_16409ff17925_8 i) = .yes :=
  positive_iff check_16409ff17925_8 e i
example : tests check_16409ff17925_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第十五条（节选）　织金古城保护对象主要包括：（一）织金古城传统格局和历史风貌；（二）贯城河历史街区和新华路历史街区；
列举前两项归类核对
-/
def check_3ce9f09745cc_15 : Rule :=
  ⟨"织金古城保护对象主要包括", .member, "织金古城传统格局和历史风貌", "贯城河历史街区和新华路历史街区"⟩
theorem rule_3ce9f09745cc_15 (e : Evidence) (i : Position) :
    review check_3ce9f09745cc_15 e i = .listed ↔
    e.applies check_3ce9f09745cc_15 i (words check_3ce9f09745cc_15 i) = .yes ∧
    e.fact check_3ce9f09745cc_15 i (words check_3ce9f09745cc_15 i) = .yes :=
  positive_iff check_3ce9f09745cc_15 e i
example : tests check_3ce9f09745cc_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
