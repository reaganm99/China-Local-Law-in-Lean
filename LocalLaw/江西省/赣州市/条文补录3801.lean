import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三条（节选）　文明行为促进活动应当遵循法治与德治相结合、倡导与治理相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_f0eecf66679a_3 : Rule := ⟨"文明行为促进活动", none, .principle, "法治与德治相结合、倡导与治理相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_f0eecf66679a_3 (e : Evidence) :
    review check_f0eecf66679a_3 e = .unmet ↔ gap check_f0eecf66679a_3 e :=
  gap_iff check_f0eecf66679a_3 e
example : tests check_f0eecf66679a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三条（节选）　矛盾纠纷多元化解工作应当遵循依法治理、预防为主、标本兼治、平等自愿、诚实信用、高效便捷原则。
原则适用核对
-/
def check_12aaa2da370d_3 : Rule := ⟨"矛盾纠纷多元化解工作", none, .principle, "依法治理、预防为主、标本兼治、平等自愿、诚实信用、高效便捷原则",
    "依法治理、预防为主、标本兼治、平等自愿、诚实信用、高效便捷原则", [], none⟩
theorem rule_12aaa2da370d_3 (e : Evidence) :
    review check_12aaa2da370d_3 e = .unmet ↔ gap check_12aaa2da370d_3 e :=
  gap_iff check_12aaa2da370d_3 e
example : tests check_12aaa2da370d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第三条（节选）　饮用水水源的保护和监督管理应当遵循科学规划、保护优先、预防为主、综合治理、公众参与和确保安全的原则。
原则适用核对
-/
def check_a65a7667c67c_3 : Rule := ⟨"饮用水水源的保护和监督管理", none, .principle, "科学规划、保护优先、预防为主、综合治理、公众参与和确保安全的原则",
    "科学规划、保护优先、预防为主、综合治理、公众参与和确保安全的原则", [], none⟩
theorem rule_a65a7667c67c_3 (e : Evidence) :
    review check_a65a7667c67c_3 e = .unmet ↔ gap check_a65a7667c67c_3 e :=
  gap_iff check_a65a7667c67c_3 e
example : tests check_a65a7667c67c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
