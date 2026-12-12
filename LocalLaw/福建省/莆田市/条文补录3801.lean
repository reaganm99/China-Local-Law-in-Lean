import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第四条（节选）　东圳库区水环境保护工作应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_e06f906e2bcf_4 : Rule := ⟨"东圳库区水环境保护工作", none, .principle, "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_e06f906e2bcf_4 (e : Evidence) :
    review check_e06f906e2bcf_4 e = .unmet ↔ gap check_e06f906e2bcf_4 e :=
  gap_iff check_e06f906e2bcf_4 e
example : tests check_e06f906e2bcf_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第三条（节选）　流域保护应当遵循政府主导、社会参与、生态优先、绿色发展、统筹协调、系统治理的原则。
原则适用核对
-/
def check_e0ba4add2a02_3 : Rule := ⟨"流域保护", none, .principle, "政府主导、社会参与、生态优先、绿色发展、统筹协调、系统治理的原则",
    "政府主导、社会参与、生态优先、绿色发展、统筹协调、系统治理的原则", [], none⟩
theorem rule_e0ba4add2a02_3 (e : Evidence) :
    review check_e0ba4add2a02_3 e = .unmet ↔ gap check_e0ba4add2a02_3 e :=
  gap_iff check_e0ba4add2a02_3 e
example : tests check_e0ba4add2a02_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
