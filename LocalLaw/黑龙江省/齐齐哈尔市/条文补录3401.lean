import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十七条（节选）　教育、规划、国土资源等行政管理部门的行政管理人员和中小学校负责人违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_926f2a0c6d85_17 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "教育、规划、国土资源等行政管理部门的行政管理人员和中小学校负责人违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_926f2a0c6d85_17 (e : Evidence) :
    review check_926f2a0c6d85_17 e = .matched ↔ supported check_926f2a0c6d85_17 e :=
  matched_iff check_926f2a0c6d85_17 e
example : tests check_926f2a0c6d85_17 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十四条（节选）　市容环境卫生行政执法人员玩忽职守、滥用职权、徇私舞弊的，由所在单位、上级行政机关或者有关机关依法给予处分。
履职行为处分核对
-/
def check_6677b34f8a8a_34 : Rule := ⟨"", "由所在单位、上级行政机关或者有关机关依法给予处分", some "所在单位、上级行政机关或者有关机关", none, .discipline,
    "市容环境卫生行政执法人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_6677b34f8a8a_34 (e : Evidence) :
    review check_6677b34f8a8a_34 e = .matched ↔ supported check_6677b34f8a8a_34 e :=
  matched_iff check_6677b34f8a8a_34 e
example : tests check_6677b34f8a8a_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第十九条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由有权机关依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_5234542de907_19 : Rule := ⟨"", "由有权机关依法对直接负责的主管人员和其他直接责任人员给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员违反本条例规定，在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_5234542de907_19 (e : Evidence) :
    review check_5234542de907_19 e = .matched ↔ supported check_5234542de907_19 e :=
  matched_iff check_5234542de907_19 e
example : tests check_5234542de907_19 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
