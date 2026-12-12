import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十条（节选）　机动车的消声器和喇叭应当符合国家规定。
符合要求核对
-/
def check_c131f019448e_20 : Rule := ⟨"机动车的消声器和喇叭", none, .matchRule, "国家规定",
    "国家规定", [], none⟩
theorem rule_c131f019448e_20 (e : Evidence) :
    review check_c131f019448e_20 e = .unmet ↔ gap check_c131f019448e_20 e :=
  gap_iff check_c131f019448e_20 e
example : tests check_c131f019448e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第三条（节选）　城市绿化应当坚持政府主导、社会参与、因地制宜、统筹规划、建管并重、科学高效的原则。
原则适用核对
-/
def check_7d6264079e64_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、因地制宜、统筹规划、建管并重、科学高效的原则",
    "政府主导、社会参与、因地制宜、统筹规划、建管并重、科学高效的原则", [], none⟩
theorem rule_7d6264079e64_3 (e : Evidence) :
    review check_7d6264079e64_3 e = .unmet ↔ gap check_7d6264079e64_3 e :=
  gap_iff check_7d6264079e64_3 e
example : tests check_7d6264079e64_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
