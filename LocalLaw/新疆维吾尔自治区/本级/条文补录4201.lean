import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十八条（节选）　自治区人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，有下列情况之一的，由常务委员会解释：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用依据的。
列举情形择一核对
-/
def check_a43a4efdddf9_48 : Rule := ⟨"自治区人民代表大会及其常务委员会制定的地方性法规、自治条例和单行条例，有", "下列情况之一的，由常务委员会解释",
    "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用依据的", [], none⟩
theorem rule_a43a4efdddf9_48 (e : Evidence) :
    review check_a43a4efdddf9_48 e = .triggered ↔ hit check_a43a4efdddf9_48 e :=
  hit_iff check_a43a4efdddf9_48 e
example : tests check_a43a4efdddf9_48 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
