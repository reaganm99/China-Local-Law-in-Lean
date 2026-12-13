import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十九条（节选）　从事生活垃圾经营性处置的企业应当履行以下义务：（一）严格按照国家有关规定和技术标准，处置生活垃圾；（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
列举前两项分别核对
-/
def check_1710a407b6c0_19 : Rule :=
  ⟨"从事生活垃圾经营性处置的企业应当履行以下义务", .must, "严格按照国家有关规定和技术标准，处置生活垃圾", "按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染"⟩
theorem rule_1710a407b6c0_19 (e : Evidence) (i : Position) :
    review check_1710a407b6c0_19 e i = .fulfilled ↔
    e.applies check_1710a407b6c0_19 i (words check_1710a407b6c0_19 i) = .yes ∧
    e.fact check_1710a407b6c0_19 i (words check_1710a407b6c0_19 i) = .yes :=
  positive_iff check_1710a407b6c0_19 e i
example : tests check_1710a407b6c0_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
