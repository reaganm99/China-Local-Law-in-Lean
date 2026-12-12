import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十八条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_3b295c1678ae_48 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_3b295c1678ae_48 (e : Evidence) :
    review check_3b295c1678ae_48 e = .met ↔ fulfilled check_3b295c1678ae_48 e :=
  met_iff check_3b295c1678ae_48 e
example : tests check_3b295c1678ae_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十七条（节选）　报纸、广播、电视、网络等媒体应当积极宣传文明行为先进事例，
办理程度核对
-/
def check_b9227ab85a19_27 : Rule := ⟨"报纸、广播、电视、网络等媒体", .quality, "积极", "宣传文明行为先进事例"⟩
theorem rule_b9227ab85a19_27 (e : Evidence) :
    review check_b9227ab85a19_27 e = .met ↔ fulfilled check_b9227ab85a19_27 e :=
  met_iff check_b9227ab85a19_27 e
example : tests check_b9227ab85a19_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十一条（节选）　海绵城市建设应当按照源头减排、过程控制、系统治理的要求统筹推进。
行动与明示依据核对
-/
def check_472b7fc01d59_11 : Rule := ⟨"海绵城市建设", .reference, "按照源头减排、过程控制、系统治理的要求", "统筹推进"⟩
theorem rule_472b7fc01d59_11 (e : Evidence) :
    review check_472b7fc01d59_11 e = .met ↔ fulfilled check_472b7fc01d59_11 e :=
  met_iff check_472b7fc01d59_11 e
example : tests check_472b7fc01d59_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
