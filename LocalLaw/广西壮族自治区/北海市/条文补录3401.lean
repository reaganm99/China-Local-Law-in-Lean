import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第二十六条（节选）　有关部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊的，对主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_1ceda34ac6d6_26 : Rule := ⟨"", "对主管人员和其他直接责任人员，依法给予处分", none, some "主管人员和其他直接责任人员", .discipline,
    "有关部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1ceda34ac6d6_26 (e : Evidence) :
    review check_1ceda34ac6d6_26 e = .matched ↔ supported check_1ceda34ac6d6_26 e :=
  matched_iff check_1ceda34ac6d6_26 e
example : tests check_1ceda34ac6d6_26 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第三十四条（节选）　国家工作人员以及合浦汉墓群的保护管理机构直接负责的主管人员和其他直接责任人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未纠正、制止破坏或者危害合浦汉墓群的生产建设活动的；（二）未依照合浦汉墓群保护规划实施保护的；（三）在合浦汉墓群的保护范围内违规批准宅基地的；（四）未制定应急预案，或者未及时启动应急预案，造成严重后果的；（五）不履行监督管理职能，造成合浦汉墓群损坏、损毁的；（六）不移交依法没收、追缴的合浦汉墓群附属文物，私自占有的；（七）其他滥用职权、玩忽职守、徇私舞弊或者发现违法行为不予查处，造成严重后果的。
列举行为行政处分核对
-/
def check_8db319d20e08_34 : Rule := ⟨"国家工作人员以及合浦汉墓群的保护管理机构直接负责的主管人员和其他直接责任人员违反本条例规定，", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "未纠正、制止破坏或者危害合浦汉墓群的生产建设活动的", ["未依照合浦汉墓群保护规划实施保护的", "在合浦汉墓群的保护范围内违规批准宅基地的", "未制定应急预案，或者未及时启动应急预案，造成严重后果的", "不履行监督管理职能，造成合浦汉墓群损坏、损毁的", "不移交依法没收、追缴的合浦汉墓群附属文物，私自占有的", "其他滥用职权、玩忽职守、徇私舞弊或者发现违法行为不予查处，造成严重后果的"]⟩
theorem rule_8db319d20e08_34 (e : Evidence) :
    review check_8db319d20e08_34 e = .matched ↔ supported check_8db319d20e08_34 e :=
  matched_iff check_8db319d20e08_34 e
example : tests check_8db319d20e08_34 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第三十五条（节选）　政府有关部门的主管人员和其他直接责任人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法批准变更城市绿地性质的；（二）违规核发规划许可、砍伐许可或者临时占用绿地许可的；（三）包庇、纵容违法当事人，对依法应当处罚的城市绿化违法当事人不予处罚的；（四）其他滥用职权、玩忽职守、徇私舞弊的；（五）其他在绿化监督、管理过程中应当追究责任的行为。
列举行为处分核对
-/
def check_5beb8b9688e2_35 : Rule := ⟨"政府有关部门的主管人员和其他直接责任人员", "依法给予处分", none, none, .discipline,
    "违法批准变更城市绿地性质的", ["违规核发规划许可、砍伐许可或者临时占用绿地许可的", "包庇、纵容违法当事人，对依法应当处罚的城市绿化违法当事人不予处罚的", "其他滥用职权、玩忽职守、徇私舞弊的", "其他在绿化监督、管理过程中应当追究责任的行为"]⟩
theorem rule_5beb8b9688e2_35 (e : Evidence) :
    review check_5beb8b9688e2_35 e = .matched ↔ supported check_5beb8b9688e2_35 e :=
  matched_iff check_5beb8b9688e2_35 e
example : tests check_5beb8b9688e2_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十九条（节选）　国家机关工作人员以及海丝史迹管理机构工作人员和其他直接责任人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_cdb6d0aa831b_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员以及海丝史迹管理机构工作人员和其他直接责任人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_cdb6d0aa831b_29 (e : Evidence) :
    review check_cdb6d0aa831b_29 e = .matched ↔ supported check_cdb6d0aa831b_29 e :=
  matched_iff check_cdb6d0aa831b_29 e
example : tests check_cdb6d0aa831b_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
