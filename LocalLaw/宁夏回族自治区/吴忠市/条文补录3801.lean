import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环、规划引领、建管并重、统筹推进的原则。
原则适用核对
-/
def check_437c84a13893_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、自然循环、规划引领、建管并重、统筹推进的原则",
    "生态优先、自然循环、规划引领、建管并重、统筹推进的原则", [], none⟩
theorem rule_437c84a13893_3 (e : Evidence) :
    review check_437c84a13893_3 e = .unmet ↔ gap check_437c84a13893_3 e :=
  gap_iff check_437c84a13893_3 e
example : tests check_437c84a13893_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第四条（节选）　红色文化遗址保护应当遵循保护为主、合理利用的原则。
原则适用核对
-/
def check_7dbe70dc532a_4 : Rule := ⟨"红色文化遗址保护", none, .principle, "保护为主、合理利用的原则",
    "保护为主、合理利用的原则", [], none⟩
theorem rule_7dbe70dc532a_4 (e : Evidence) :
    review check_7dbe70dc532a_4 e = .unmet ↔ gap check_7dbe70dc532a_4 e :=
  gap_iff check_7dbe70dc532a_4 e
example : tests check_7dbe70dc532a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
