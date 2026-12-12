import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第五条（节选）　户外广告设施和招牌设置应当遵循统筹规划、科学合理、传承文化、突出特色、协调美观、安全规范原则。
原则适用核对
-/
def check_95b86cd61084_5 : Rule := ⟨"户外广告设施和招牌设置", none, .principle, "统筹规划、科学合理、传承文化、突出特色、协调美观、安全规范原则",
    "统筹规划、科学合理、传承文化、突出特色、协调美观、安全规范原则", [], none⟩
theorem rule_95b86cd61084_5 (e : Evidence) :
    review check_95b86cd61084_5 e = .unmet ↔ gap check_95b86cd61084_5 e :=
  gap_iff check_95b86cd61084_5 e
example : tests check_95b86cd61084_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
