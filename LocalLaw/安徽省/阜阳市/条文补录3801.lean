import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三条（节选）　住宅小区物业管理应当遵循党建引领、业主自治、专业服务与依法监管相结合的原则。
原则适用核对
-/
def check_abd2098a1b60_3 : Rule := ⟨"住宅小区物业管理", none, .principle, "党建引领、业主自治、专业服务与依法监管相结合的原则",
    "党建引领、业主自治、专业服务与依法监管相结合的原则", [], none⟩
theorem rule_abd2098a1b60_3 (e : Evidence) :
    review check_abd2098a1b60_3 e = .unmet ↔ gap check_abd2098a1b60_3 e :=
  gap_iff check_abd2098a1b60_3 e
example : tests check_abd2098a1b60_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第三条（节选）　养犬管理应当遵循政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则。
原则适用核对
-/
def check_4f3fb5581378_3 : Rule := ⟨"养犬管理", none, .principle, "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则",
    "政府监管、养犬人自律、基层组织参与、社会公众监督相结合的原则", [], none⟩
theorem rule_4f3fb5581378_3 (e : Evidence) :
    review check_4f3fb5581378_3 e = .unmet ↔ gap check_4f3fb5581378_3 e :=
  gap_iff check_4f3fb5581378_3 e
example : tests check_4f3fb5581378_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
