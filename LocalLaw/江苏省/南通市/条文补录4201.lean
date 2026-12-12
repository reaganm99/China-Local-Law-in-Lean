import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有下列情形之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
列举情形择一核对
-/
def check_87603b381bc0_54 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，有", "下列情形之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", [], none⟩
theorem rule_87603b381bc0_54 (e : Evidence) :
    review check_87603b381bc0_54 e = .triggered ↔ hit check_87603b381bc0_54 e :=
  hit_iff check_87603b381bc0_54 e
example : tests check_87603b381bc0_54 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第四十条（节选）　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任：（一）不履行或者不正确履行文明行为促进职责的；（二）对相关违法行为不依法查处的；（三）对举报、投诉等不依法处理的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为择一核对
-/
def check_1aff33edb91e_40 : Rule := ⟨"国家机关及其工作人员在文明行为促进工作中有", "下列行为之一的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任",
    "不履行或者不正确履行文明行为促进职责的", "对相关违法行为不依法查处的", ["对举报、投诉等不依法处理的", "其他玩忽职守、滥用职权、徇私舞弊的行为"], some "其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_1aff33edb91e_40 (e : Evidence) :
    review check_1aff33edb91e_40 e = .triggered ↔ hit check_1aff33edb91e_40 e :=
  hit_iff check_1aff33edb91e_40 e
example : tests check_1aff33edb91e_40 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
