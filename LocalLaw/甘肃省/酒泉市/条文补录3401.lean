import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第三十一条（节选）　国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_59343dd7948c_31 : Rule := ⟨"", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_59343dd7948c_31 (e : Evidence) :
    review check_59343dd7948c_31 e = .matched ↔ supported check_59343dd7948c_31 e :=
  matched_iff check_59343dd7948c_31 e
example : tests check_59343dd7948c_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第二十三条（节选）　有关行政部门、锁阳城遗址保护管理机构及其工作人员，违反本条例的规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未尽监管职责造成锁阳城遗址文物损毁或者流失的；（二）随意变更锁阳城遗址的各项规划及界线和功能区域的；（三）未依法委托具备相应资质的单位承担修缮、养护工程的；（四）对检举、控告破坏锁阳城遗址及保护设施的违法行为不及时受理或者不予查处，造成严重后果的；（五）贪污、挪用锁阳城遗址保护经费的；（六）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_a9636c9b0856_23 : Rule := ⟨"有关行政部门、锁阳城遗址保护管理机构及其工作人员，违反本条例的规定，", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "未尽监管职责造成锁阳城遗址文物损毁或者流失的", ["随意变更锁阳城遗址的各项规划及界线和功能区域的", "未依法委托具备相应资质的单位承担修缮、养护工程的", "对检举、控告破坏锁阳城遗址及保护设施的违法行为不及时受理或者不予查处，造成严重后果的", "贪污、挪用锁阳城遗址保护经费的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_a9636c9b0856_23 (e : Evidence) :
    review check_a9636c9b0856_23 e = .matched ↔ supported check_a9636c9b0856_23 e :=
  matched_iff check_a9636c9b0856_23 e
example : tests check_a9636c9b0856_23 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三十四条（节选）　市、县（市、区）人民政府或者有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法划定或者调整饮用水水源保护区的；（二）发现破坏、污染饮用水水源的违法行为，或者接到违法行为的举报后未及时查处的；（三）未按照规定设立地理界标、警示标志或者设置隔离防护设施的；（四）未依法开展饮用水水源地水质监测工作的；（五）未及时向社会公开饮用水源地相关信息的；（六）未按照规定制定饮用水安全突发事件应急预案的，或者发生突发事件未依法采取应急措施的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_0d34ae0a35ec_34 : Rule := ⟨"市、县（市、区）人民政府或者有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法划定或者调整饮用水水源保护区的", ["发现破坏、污染饮用水水源的违法行为，或者接到违法行为的举报后未及时查处的", "未按照规定设立地理界标、警示标志或者设置隔离防护设施的", "未依法开展饮用水水源地水质监测工作的", "未及时向社会公开饮用水源地相关信息的", "未按照规定制定饮用水安全突发事件应急预案的，或者发生突发事件未依法采取应急措施的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_0d34ae0a35ec_34 (e : Evidence) :
    review check_0d34ae0a35ec_34 e = .matched ↔ supported check_0d34ae0a35ec_34 e :=
  matched_iff check_0d34ae0a35ec_34 e
example : tests check_0d34ae0a35ec_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
