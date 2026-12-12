import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十五条（节选）　城市道路的清扫保洁采取洒水、机械化保洁、冲洗、喷雾、清运等措施时，实施单位应当合理安排作业时间，
办理程度核对
-/
def check_796a87682c36_15 : Rule := ⟨"城市道路的清扫保洁采取洒水、机械化保洁、冲洗、喷雾、清运等措施时，实施单位", .quality, "合理", "安排作业时间"⟩
theorem rule_796a87682c36_15 (e : Evidence) :
    review check_796a87682c36_15 e = .met ↔ fulfilled check_796a87682c36_15 e :=
  met_iff check_796a87682c36_15 e
example : tests check_796a87682c36_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与地方性法规草案的起草、论证等工作，
行动时效性核对
-/
def check_220289818c48_19 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与地方性法规草案的起草、论证等工作"⟩
theorem rule_220289818c48_19 (e : Evidence) :
    review check_220289818c48_19 e = .met ↔ fulfilled check_220289818c48_19 e :=
  met_iff check_220289818c48_19 e
example : tests check_220289818c48_19 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十一条（节选）　根据立法计划安排提请市人民代表大会常务委员会审议的法规案，应当按照立法计划确定的报请时间提出，
行动与明示依据核对
-/
def check_220289818c48_21 : Rule := ⟨"根据立法计划安排提请市人民代表大会常务委员会审议的法规案，", .reference, "按照立法计划", "确定的报请时间提出"⟩
theorem rule_220289818c48_21 (e : Evidence) :
    review check_220289818c48_21 e = .met ↔ fulfilled check_220289818c48_21 e :=
  met_iff check_220289818c48_21 e
example : tests check_220289818c48_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十二条（节选）　在鹏山保护范围内的开发建设，应当充分考虑其生态环境承载能力，
办理程度核对
-/
def check_9010004980d3_12 : Rule := ⟨"在鹏山保护范围内的开发建设，", .quality, "充分", "考虑其生态环境承载能力"⟩
theorem rule_9010004980d3_12 (e : Evidence) :
    review check_9010004980d3_12 e = .met ↔ fulfilled check_9010004980d3_12 e :=
  met_iff check_9010004980d3_12 e
example : tests check_9010004980d3_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
