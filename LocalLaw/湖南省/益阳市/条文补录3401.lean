import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十六条（节选）　市、资江流域县（区）、乡镇人民政府、街道办事处及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行水污染物排放总量削减、控制职责的；（二）不履行排污口的管理监测职责或者发布虚假监测信息的；（三）对公民、法人或者其他组织的投诉、举报，不依法受理、处理的；（四）不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_3903067399c5_46 : Rule := ⟨"市、资江流域县（区）、乡镇人民政府、街道办事处及其有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行水污染物排放总量削减、控制职责的", ["不履行排污口的管理监测职责或者发布虚假监测信息的", "对公民、法人或者其他组织的投诉、举报，不依法受理、处理的", "不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_3903067399c5_46 (e : Evidence) :
    review check_3903067399c5_46 e = .matched ↔ supported check_3903067399c5_46 e :=
  matched_iff check_3903067399c5_46 e
example : tests check_3903067399c5_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
