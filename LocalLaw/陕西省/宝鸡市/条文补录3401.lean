import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第三十三条（节选）　文物行政主管部门、其他国家机关和遗址管理机构及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行法定职责或者发现违法行为不予查处，造成严重后果；（二）贪污、挪用文物保护经费；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9abb529e6cd5_33 : Rule := ⟨"文物行政主管部门、其他国家机关和遗址管理机构及其工作人员", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "未履行法定职责或者发现违法行为不予查处，造成严重后果", ["贪污、挪用文物保护经费", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9abb529e6cd5_33 (e : Evidence) :
    review check_9abb529e6cd5_33 e = .matched ↔ supported check_9abb529e6cd5_33 e :=
  matched_iff check_9abb529e6cd5_33 e
example : tests check_9abb529e6cd5_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第三十八条（节选）　市和县（区）人民政府、镇人民政府、街道办事处及有关部门直接负责的主管人员和其他直接责任人员，有下列行为之一的，由所在单位或者上级主管部门、监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法划定或者调整饮用水水源保护区的；（二）未依法制定和实施饮用水水源保护规划，拟定饮用水安全突发事件应急预案的；（三）未依法设置地理界标、警示标志及隔离设施的；（四）未依法开展饮用水水源地巡查、水质监测和信息发布的；（五）对饮用水水源保护区内不能确定责任人的污染源，未采取措施及时处理的；（六）对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未依法采取应急措施的；（七）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_5fac70c1f092_38 : Rule := ⟨"市和县（区）人民政府、镇人民政府、街道办事处及有关部门直接负责的主管人员和其他直接责任人员，", "由所在单位或者上级主管部门、监察机关依法给予处分", some "所在单位或者上级主管部门、监察机关", none, .discipline,
    "未依法划定或者调整饮用水水源保护区的", ["未依法制定和实施饮用水水源保护规划，拟定饮用水安全突发事件应急预案的", "未依法设置地理界标、警示标志及隔离设施的", "未依法开展饮用水水源地巡查、水质监测和信息发布的", "对饮用水水源保护区内不能确定责任人的污染源，未采取措施及时处理的", "对发生事故或者突发事件造成或者可能造成饮用水水源水质污染，未依法采取应急措施的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_5fac70c1f092_38 (e : Evidence) :
    review check_5fac70c1f092_38 e = .matched ↔ supported check_5fac70c1f092_38 e :=
  matched_iff check_5fac70c1f092_38 e
example : tests check_5fac70c1f092_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
