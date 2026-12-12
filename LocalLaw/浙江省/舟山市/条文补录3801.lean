import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第二十五条（节选）　保护区的开发利用应当符合保护区资源与生态环境保护的要求。
符合要求核对
-/
def check_8ea69aa23dd1_25 : Rule := ⟨"保护区的开发利用", none, .matchRule, "保护区资源与生态环境保护的要求",
    "保护区资源与生态环境保护的要求", [], none⟩
theorem rule_8ea69aa23dd1_25 (e : Evidence) :
    review check_8ea69aa23dd1_25 e = .unmet ↔ gap check_8ea69aa23dd1_25 e :=
  gap_iff check_8ea69aa23dd1_25 e
example : tests check_8ea69aa23dd1_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三条（节选）　电梯安全管理应当遵循安全第一、便民高效、预防为主、权责明确、智慧监管的原则。
原则适用核对
-/
def check_c08b5b96b71b_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、便民高效、预防为主、权责明确、智慧监管的原则",
    "安全第一、便民高效、预防为主、权责明确、智慧监管的原则", [], none⟩
theorem rule_c08b5b96b71b_3 (e : Evidence) :
    review check_c08b5b96b71b_3 e = .unmet ↔ gap check_c08b5b96b71b_3 e :=
  gap_iff check_c08b5b96b71b_3 e
example : tests check_c08b5b96b71b_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第三条（节选）　陆源污水间接排放海洋管理应当坚持预防为主、防治结合、综合治理的原则。
原则适用核对
-/
def check_46095584ded9_3 : Rule := ⟨"陆源污水间接排放海洋管理", none, .principle, "预防为主、防治结合、综合治理的原则",
    "预防为主、防治结合、综合治理的原则", [], none⟩
theorem rule_46095584ded9_3 (e : Evidence) :
    review check_46095584ded9_3 e = .unmet ↔ gap check_46095584ded9_3 e :=
  gap_iff check_46095584ded9_3 e
example : tests check_46095584ded9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
