import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三条（节选）　住宅小区物业管理应当遵循党建引领、业主自治、专业服务与依法监管和指导相结合的原则。
原则适用核对
-/
def check_fc821af5943a_3 : Rule := ⟨"住宅小区物业管理", none, .principle, "党建引领、业主自治、专业服务与依法监管和指导相结合的原则",
    "党建引领、业主自治、专业服务与依法监管和指导相结合的原则", [], none⟩
theorem rule_fc821af5943a_3 (e : Evidence) :
    review check_fc821af5943a_3 e = .unmet ↔ gap check_fc821af5943a_3 e :=
  gap_iff check_fc821af5943a_3 e
example : tests check_fc821af5943a_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第三条（节选）　城市绿化应当坚持科学规划、因地制宜、生态优先、绿色发展、植护并重、全民参与的原则。
原则适用核对
-/
def check_cf94f0279985_3 : Rule := ⟨"城市绿化", none, .principle, "科学规划、因地制宜、生态优先、绿色发展、植护并重、全民参与的原则",
    "科学规划、因地制宜、生态优先、绿色发展、植护并重、全民参与的原则", [], none⟩
theorem rule_cf94f0279985_3 (e : Evidence) :
    review check_cf94f0279985_3 e = .unmet ↔ gap check_cf94f0279985_3 e :=
  gap_iff check_cf94f0279985_3 e
example : tests check_cf94f0279985_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
