import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二十五条（节选）　行政机关及其工作人员违反本条例规定,有下列行为之一的,由有关机关按照管理权限对直接负责的主管人员和其他责任人员依法处理:（一）对应当受理的事项不予受理,或者对应当制止和查处的违法行为不予制止或者查处的；（二）违反规定收缴、扣押当事人财物的；（三）违反法定程序实施行政处罚的；（四）殴打、辱骂、抵毁当事人的；（五）故意损坏、擅自处置或者侵占当事人财物的；（六）法律法规规定的其他玩忽职守、滥用职权、徇私舞弊行为。
列举行为择一核对
-/
def check_966d6c2c0b57_25 : Rule := ⟨"行政机关及其工作人员违反本条例规定,有", "下列行为之一的,由有关机关按照管理权限对直接负责的主管人员和其他责任人员依法处理",
    "对应当受理的事项不予受理,或者对应当制止和查处的违法行为不予制止或者查处的", "违反规定收缴、扣押当事人财物的", ["违反法定程序实施行政处罚的", "殴打、辱骂、抵毁当事人的", "故意损坏、擅自处置或者侵占当事人财物的", "法律法规规定的其他玩忽职守、滥用职权、徇私舞弊行为"], some "法律法规规定的其他玩忽职守、滥用职权、徇私舞弊行为"⟩
theorem rule_966d6c2c0b57_25 (e : Evidence) :
    review check_966d6c2c0b57_25 e = .triggered ↔ hit check_966d6c2c0b57_25 e :=
  hit_iff check_966d6c2c0b57_25 e
example : tests check_966d6c2c0b57_25 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十八条（节选）　设施维护管理单位有下列行为之一的，由体育主管部门责令限期改正；逾期不改正的，依照有关法律法规规定予以处罚：（一）未按规定建立健全室外公共体育设施日常管理和维护制度的；（二）未配备设施维护管理责任人的；（三）室外公共体育设施存在安全隐患，未设立警示标识、未及时进行维护的；（四）室外公共体育设施超出使用年限不及时组织报废拆除并更换的。
列举行为择一核对
-/
def check_c542d4b2f023_18 : Rule := ⟨"设施维护管理单位有", "下列行为之一的，由体育主管部门责令限期改正；逾期不改正的，依照有关法律法规规定予以处罚",
    "未按规定建立健全室外公共体育设施日常管理和维护制度的", "未配备设施维护管理责任人的", ["室外公共体育设施存在安全隐患，未设立警示标识、未及时进行维护的", "室外公共体育设施超出使用年限不及时组织报废拆除并更换的"], none⟩
theorem rule_c542d4b2f023_18 (e : Evidence) :
    review check_c542d4b2f023_18 e = .triggered ↔ hit check_c542d4b2f023_18 e :=
  hit_iff check_c542d4b2f023_18 e
example : tests check_c542d4b2f023_18 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
