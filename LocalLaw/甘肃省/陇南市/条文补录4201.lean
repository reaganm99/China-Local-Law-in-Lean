import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
列举情形择一核对
-/
def check_344d81a25f43_50 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，有", "下列情况之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", [], none⟩
theorem rule_344d81a25f43_50 (e : Evidence) :
    review check_344d81a25f43_50 e = .triggered ↔ hit check_344d81a25f43_50 e :=
  hit_iff check_344d81a25f43_50 e
example : tests check_344d81a25f43_50 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
