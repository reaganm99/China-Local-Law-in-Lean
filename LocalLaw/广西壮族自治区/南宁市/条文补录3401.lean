import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第四十三条（节选）　园林绿化行政主管部门、其他有关行政主管部门和政府管理的公园管理机构及其工作人员有下列行为之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变公园用地性质的；（二）建设与公园无关的建筑物、构筑物、商业设施和其他设施的；（三）改变公园管理用房和亭、廊、榭、台、楼、阁等园林建筑的用途，或者将公园管理用房和亭、廊、榭、台、楼、阁等园林建筑出租、出借给他人使用的；（四）不履行法定职责，对违法行为不查处、不追究的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_53f630ee850d_43 : Rule := ⟨"园林绿化行政主管部门、其他有关行政主管部门和政府管理的公园管理机构及其工作人员", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "擅自改变公园用地性质的", ["建设与公园无关的建筑物、构筑物、商业设施和其他设施的", "改变公园管理用房和亭、廊、榭、台、楼、阁等园林建筑的用途，或者将公园管理用房和亭、廊、榭、台、楼、阁等园林建筑出租、出借给他人使用的", "不履行法定职责，对违法行为不查处、不追究的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_53f630ee850d_43 (e : Evidence) :
    review check_53f630ee850d_43 e = .matched ↔ supported check_53f630ee850d_43 e :=
  matched_iff check_53f630ee850d_43 e
example : tests check_53f630ee850d_43 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三十七条（节选）　负有养犬管理职责的部门及其工作人员有下列行为之一的，由监察机关或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的；（二）执法检查中发现问题或者接到投诉、举报，不依法处理或者相互推诿的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_858182c09009_37 : Rule := ⟨"负有养犬管理职责的部门及其工作人员", "由监察机关或者上级主管部门依法给予处分", some "监察机关或者上级主管部门", none, .discipline,
    "对符合条件的养犬登记申请人不予办理养犬登记或者故意拖延的", ["执法检查中发现问题或者接到投诉、举报，不依法处理或者相互推诿的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_858182c09009_37 (e : Evidence) :
    review check_858182c09009_37 e = .matched ↔ supported check_858182c09009_37 e :=
  matched_iff check_858182c09009_37 e
example : tests check_858182c09009_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第四十一条（节选）　行政机关工作人员在管廊管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_a61a62e2ed06_41 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "行政机关工作人员在管廊管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a61a62e2ed06_41 (e : Evidence) :
    review check_a61a62e2ed06_41 e = .matched ↔ supported check_a61a62e2ed06_41 e :=
  matched_iff check_a61a62e2ed06_41 e
example : tests check_a61a62e2ed06_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第三十八条（节选）　供水节水行政主管部门和有关部门的工作人员在城市供水节水管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予处分。
履职行为处分核对
-/
def check_517714ca337b_38 : Rule := ⟨"", "由其所在单位或者上级主管部门给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "供水节水行政主管部门和有关部门的工作人员在城市供水节水管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_517714ca337b_38 (e : Evidence) :
    review check_517714ca337b_38 e = .matched ↔ supported check_517714ca337b_38 e :=
  matched_iff check_517714ca337b_38 e
example : tests check_517714ca337b_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第三十四条（节选）　水行政主管部门、水库管理机构和其他相关部门及其工作人员不依法履行职责的，依法给予处分；
履职行为处分核对
-/
def check_1577178cee66_34 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "水行政主管部门、水库管理机构和其他相关部门及其工作人员不依法履行职责的", []⟩
theorem rule_1577178cee66_34 (e : Evidence) :
    review check_1577178cee66_34 e = .matched ↔ supported check_1577178cee66_34 e :=
  matched_iff check_1577178cee66_34 e
example : tests check_1577178cee66_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
