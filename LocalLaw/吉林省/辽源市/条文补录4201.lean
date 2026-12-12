import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第二十二条（节选）　设施管理单位有下列行为之一的，由体育行政主管部门责令限期改正；逾期不改正的，依据有关法律法规规定予以处罚：（一）未按规定建立健全室外公共体育设施使用、维护、安全、卫生等管理制度的；（二）未配备管理、维护人员的；（三）室外公共体育设施不能正常使用，未设立警示标识并组织维护的；（四）室外公共体育设施超出使用年限不及时报废拆除并更换的。
列举行为择一核对
-/
def check_bb748823ec89_22 : Rule := ⟨"设施管理单位有", "下列行为之一的，由体育行政主管部门责令限期改正；逾期不改正的，依据有关法律法规规定予以处罚",
    "未按规定建立健全室外公共体育设施使用、维护、安全、卫生等管理制度的", "未配备管理、维护人员的", ["室外公共体育设施不能正常使用，未设立警示标识并组织维护的", "室外公共体育设施超出使用年限不及时报废拆除并更换的"], none⟩
theorem rule_bb748823ec89_22 (e : Evidence) :
    review check_bb748823ec89_22 e = .triggered ↔ hit check_bb748823ec89_22 e :=
  hit_iff check_bb748823ec89_22 e
example : tests check_bb748823ec89_22 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
