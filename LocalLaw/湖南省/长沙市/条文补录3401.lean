import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第五十五条（节选）　行政机关及客运管理机构的工作人员违反本条例规定滥用职权、徇私舞弊、玩忽职守的，由有关部门依法给予行政处分；
履职行为行政处分核对
-/
def check_186f49e2f736_55 : Rule := ⟨"", "由有关部门依法给予行政处分", some "有关部门", none, .administrative,
    "行政机关及客运管理机构的工作人员违反本条例规定滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_186f49e2f736_55 (e : Evidence) :
    review check_186f49e2f736_55 e = .matched ↔ supported check_186f49e2f736_55 e :=
  matched_iff check_186f49e2f736_55 e
example : tests check_186f49e2f736_55 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第五十三条（节选）　行政机关及其工作人员违反本条例规定，在大围山区域生态和人文资源保护工作中未履行监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者其他有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_23dc8af0ed94_53 : Rule := ⟨"", "由其所在单位或者其他有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者其他有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "行政机关及其工作人员违反本条例规定，在大围山区域生态和人文资源保护工作中未履行监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_23dc8af0ed94_53 (e : Evidence) :
    review check_23dc8af0ed94_53 e = .matched ↔ supported check_23dc8af0ed94_53 e :=
  matched_iff check_23dc8af0ed94_53 e
example : tests check_23dc8af0ed94_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第五十一条（节选）　有关单位及工作人员在平安建设及相关监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_0031ec4127a1_51 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关单位及工作人员在平安建设及相关监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_0031ec4127a1_51 (e : Evidence) :
    review check_0031ec4127a1_51 e = .matched ↔ supported check_0031ec4127a1_51 e :=
  matched_iff check_0031ec4127a1_51 e
example : tests check_0031ec4127a1_51 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第三十二条（节选）　市生态环境主管部门和其他负有监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_007f4facfc71_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市生态环境主管部门和其他负有监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_007f4facfc71_32 (e : Evidence) :
    review check_007f4facfc71_32 e = .matched ↔ supported check_007f4facfc71_32 e :=
  matched_iff check_007f4facfc71_32 e
example : tests check_007f4facfc71_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
原文节选
第十条（节选）　国家机关及其工作人员违反本规定，在餐饮业油烟污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_50fd231f0d79_10 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员违反本规定，在餐饮业油烟污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_50fd231f0d79_10 (e : Evidence) :
    review check_50fd231f0d79_10 e = .matched ↔ supported check_50fd231f0d79_10 e :=
  matched_iff check_50fd231f0d79_10 e
example : tests check_50fd231f0d79_10 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十一条（节选）　相关行政机关、长沙铜官窑遗址保护管理机构及其工作人员在长沙铜官窑遗址保护管理工作中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依照遗址保护总体规划和专项保护方案实施遗址保护的；（二）在遗址保护范围和建设控制地带内违规批准宅基地的；（三）违规批准改变遗址保护范围和建设控制地带水利、水系、植被、山体等环境地貌现状的；（四）违规批准从事旅游或者其他经营活动的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_ccf8c61819f7_31 : Rule := ⟨"相关行政机关、长沙铜官窑遗址保护管理机构及其工作人员在长沙铜官窑遗址保护管理工作中，违反本条例规定，", "对直接负责的主管人员和其他责任人员依法给予行政处分", none, some "直接负责的主管人员和其他责任人员", .administrative,
    "不依照遗址保护总体规划和专项保护方案实施遗址保护的", ["在遗址保护范围和建设控制地带内违规批准宅基地的", "违规批准改变遗址保护范围和建设控制地带水利、水系、植被、山体等环境地貌现状的", "违规批准从事旅游或者其他经营活动的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_ccf8c61819f7_31 (e : Evidence) :
    review check_ccf8c61819f7_31 e = .matched ↔ supported check_ccf8c61819f7_31 e :=
  matched_iff check_ccf8c61819f7_31 e
example : tests check_ccf8c61819f7_31 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
