import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第四十九条（节选）　本市地方性法规的解释权属于市人民代表大会及其常务委员会，有下列情况之一的由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用依据的。
列举情形择一核对
-/
def check_6a70113aa015_49 : Rule := ⟨"本市地方性法规的解释权属于市人民代表大会及其常务委员会，有", "下列情况之一的由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用依据的", [], none⟩
theorem rule_6a70113aa015_49 (e : Evidence) :
    review check_6a70113aa015_49 e = .triggered ↔ hit check_6a70113aa015_49 e :=
  hit_iff check_6a70113aa015_49 e
example : tests check_6a70113aa015_49 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
