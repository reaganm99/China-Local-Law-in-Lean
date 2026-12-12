import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四十四条（节选）　交通运输主管部门在实施监督检查过程中，有下列情形之一的，可以扣押车辆，并责令当事人到指定地点接受处理：（一）无车辆营运证件又不能当场提供有效证明的载客营运车辆；（二）使用无效道路运输证的出租汽车；（三）使用伪造、变造的巡游出租汽车专用标识的车辆。
列举情形择一核对
-/
def check_b15b544c0e05_44 : Rule := ⟨"交通运输主管部门在实施监督检查过程中，有", "下列情形之一的，可以扣押车辆，并责令当事人到指定地点接受处理",
    "无车辆营运证件又不能当场提供有效证明的载客营运车辆", "使用无效道路运输证的出租汽车", ["使用伪造、变造的巡游出租汽车专用标识的车辆"], none⟩
theorem rule_b15b544c0e05_44 (e : Evidence) :
    review check_b15b544c0e05_44 e = .triggered ↔ hit check_b15b544c0e05_44 e :=
  hit_iff check_b15b544c0e05_44 e
example : tests check_b15b544c0e05_44 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第四十六条（节选）　城市市容和环境卫生行政主管部门及其工作人员在履行职责过程中有下列行为之一的，根据情节轻重给予批评教育或者行政处分；造成经济损失的，由行政机关承担赔偿责任：（一）未出示自治区有关部门统一制发的行政执法证件的；（二）未使用行政执法法律文书和罚没专用票据的；（三）野蛮、粗暴执法的；（四）对应当受理的投诉事项不予受理或者应当查处的违法行为不予查处的；（五）玩忽职守、滥用职权、徇私舞弊的；（六）其他不履行或者不及时、不正确履行职责的行为。
列举行为择一核对
-/
def check_08783636acd4_46 : Rule := ⟨"城市市容和环境卫生行政主管部门及其工作人员在履行职责过程中有", "下列行为之一的，根据情节轻重给予批评教育或者行政处分；造成经济损失的，由行政机关承担赔偿责任",
    "未出示自治区有关部门统一制发的行政执法证件的", "未使用行政执法法律文书和罚没专用票据的", ["野蛮、粗暴执法的", "对应当受理的投诉事项不予受理或者应当查处的违法行为不予查处的", "玩忽职守、滥用职权、徇私舞弊的", "其他不履行或者不及时、不正确履行职责的行为"], some "其他不履行或者不及时、不正确履行职责的行为"⟩
theorem rule_08783636acd4_46 (e : Evidence) :
    review check_08783636acd4_46 e = .triggered ↔ hit check_08783636acd4_46 e :=
  hit_iff check_08783636acd4_46 e
example : tests check_08783636acd4_46 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
