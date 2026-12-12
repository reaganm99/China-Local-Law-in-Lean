import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第三十八条（节选）　有关专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_a86f31bf00d7_38 : Rule := ⟨"有关专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_a86f31bf00d7_38 (e : Evidence) :
    review check_a86f31bf00d7_38 e = .unmet ↔ deficient check_a86f31bf00d7_38 e :=
  gap_iff check_a86f31bf00d7_38 e
example : tests check_a86f31bf00d7_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十二条（节选）　绿道建设应当包括绿廊、慢行道、驿站、公厕和指示标牌等设施，
明确事项核对
-/
def check_95a3f9332520_22 : Rule := ⟨"绿道建设", .specify, none, "包括", "绿廊、慢行道、驿站、公厕和指示标牌等设施", []⟩
theorem rule_95a3f9332520_22 (e : Evidence) :
    review check_95a3f9332520_22 e = .unmet ↔ deficient check_95a3f9332520_22 e :=
  gap_iff check_95a3f9332520_22 e
example : tests check_95a3f9332520_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
