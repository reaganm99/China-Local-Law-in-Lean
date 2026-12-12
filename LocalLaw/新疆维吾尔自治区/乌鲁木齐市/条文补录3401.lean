import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十六条（节选）　城市热力管理工作人员有下列行为之一的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依法履行职责的；（二）违法行政造成后果的；（三）对用热户的投诉故意拖延不及时办理的；（四）对供热企业的报告不及时处理造成后果的；（五）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_b5316fb27c78_56 : Rule := ⟨"城市热力管理工作人员", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "不依法履行职责的", ["违法行政造成后果的", "对用热户的投诉故意拖延不及时办理的", "对供热企业的报告不及时处理造成后果的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_b5316fb27c78_56 (e : Evidence) :
    review check_b5316fb27c78_56 e = .matched ↔ supported check_b5316fb27c78_56 e :=
  matched_iff check_b5316fb27c78_56 e
example : tests check_b5316fb27c78_56 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第二十四条（节选）　政府有关部门及其工作人员在居家养老服务活动中不履行职责的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_8bd8b17d80c3_24 : Rule := ⟨"", "由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其所在单位或者上级主管机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "政府有关部门及其工作人员在居家养老服务活动中不履行职责的", []⟩
theorem rule_8bd8b17d80c3_24 (e : Evidence) :
    review check_8bd8b17d80c3_24 e = .matched ↔ supported check_8bd8b17d80c3_24 e :=
  matched_iff check_8bd8b17d80c3_24 e
example : tests check_8bd8b17d80c3_24 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
