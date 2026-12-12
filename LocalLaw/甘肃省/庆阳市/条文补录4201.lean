import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会制定的地方性法规，有下列情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
列举情形择一核对
-/
def check_ccda66aa0b63_53 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，有", "下列情况之一的，由常务委员会解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", [], none⟩
theorem rule_ccda66aa0b63_53 (e : Evidence) :
    review check_ccda66aa0b63_53 e = .triggered ↔ hit check_ccda66aa0b63_53 e :=
  hit_iff check_ccda66aa0b63_53 e
example : tests check_ccda66aa0b63_53 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第八十一条（节选）　市、县（区）住房和城乡建设主管部门或者其他有关主管部门和执法机构及其工作人员违反本条例的规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）利用职务上的便利，收受他人财物或者其他好处的；（二）不依法履行监督管理职责，或者发现违法行为不予查处的；（三）未按照规定受理物业服务投诉，造成严重后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为择一核对
-/
def check_e39cb1f0f207_81 : Rule := ⟨"市、县（区）住房和城乡建设主管部门或者其他有关主管部门和执法机构及其工作人员违反本条例的规定，有", "下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任",
    "利用职务上的便利，收受他人财物或者其他好处的", "不依法履行监督管理职责，或者发现违法行为不予查处的", ["未按照规定受理物业服务投诉，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"], some "其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_e39cb1f0f207_81 (e : Evidence) :
    review check_e39cb1f0f207_81 e = .triggered ↔ hit check_e39cb1f0f207_81 e :=
  hit_iff check_e39cb1f0f207_81 e
example : tests check_e39cb1f0f207_81 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
