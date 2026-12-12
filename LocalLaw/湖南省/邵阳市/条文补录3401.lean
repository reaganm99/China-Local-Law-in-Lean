import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十八条（节选）　各级人民政府及其有关部门，违反本条例规定，不履行或者不正确履行乡村清洁管理职责的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c0b764f00d2f_18 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及其有关部门，违反本条例规定，不履行或者不正确履行乡村清洁管理职责的", []⟩
theorem rule_c0b764f00d2f_18 (e : Evidence) :
    review check_c0b764f00d2f_18 e = .matched ↔ supported check_c0b764f00d2f_18 e :=
  matched_iff check_c0b764f00d2f_18 e
example : tests check_c0b764f00d2f_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第四十三条（节选）　市、县（市、区）人民政府有关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行水污染物排放总量削减、控制职责，或者不依法责令拆除、关闭违法设施的；（二）不履行水资源调度职责的；（三）不履行水功能区、排污口的管理监测职责或者发布虚假监测信息的；（四）不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_35b2af2797c6_43 : Rule := ⟨"市、县（市、区）人民政府有关主管部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行水污染物排放总量削减、控制职责，或者不依法责令拆除、关闭违法设施的", ["不履行水资源调度职责的", "不履行水功能区、排污口的管理监测职责或者发布虚假监测信息的", "不履行本条例规定的其他职责，玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_35b2af2797c6_43 (e : Evidence) :
    review check_35b2af2797c6_43 e = .matched ↔ supported check_35b2af2797c6_43 e :=
  matched_iff check_35b2af2797c6_43 e
example : tests check_35b2af2797c6_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十六条（节选）　邵水流域县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未经批准，擅自改变邵水流域保护综合规划和相关专业规划内容，未按规划要求开展建设、保护的；（二）不履行水污染防治监督管理职责的；（三）不遵守河道管理规定，违规批准工程建设项目的；（四）不执行取水总量控制制度的；（五）不履行本条例规定的其他职责的。
列举行为处分核对
-/
def check_324d4842daa0_26 : Rule := ⟨"邵水流域县级以上人民政府有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未经批准，擅自改变邵水流域保护综合规划和相关专业规划内容，未按规划要求开展建设、保护的", ["不履行水污染防治监督管理职责的", "不遵守河道管理规定，违规批准工程建设项目的", "不执行取水总量控制制度的", "不履行本条例规定的其他职责的"]⟩
theorem rule_324d4842daa0_26 (e : Evidence) :
    review check_324d4842daa0_26 e = .matched ↔ supported check_324d4842daa0_26 e :=
  matched_iff check_324d4842daa0_26 e
example : tests check_324d4842daa0_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
