import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十九条（节选）　各级人民政府有关行政主管部门及其工作人员，因玩忽职守、滥用职权或者不履行法定职责延误重点工程建设期限或给重点工程建设造成其他损失的，由其所在单位、上级机关或行政监察部门依法给予行政处分；
履职行为行政处分核对
-/
def check_c5bd880177c3_19 : Rule := ⟨"", "由其所在单位、上级机关或行政监察部门依法给予行政处分", some "其所在单位、上级机关或行政监察部门", none, .administrative,
    "各级人民政府有关行政主管部门及其工作人员，因玩忽职守、滥用职权或者不履行法定职责延误重点工程建设期限或给重点工程建设造成其他损失的", []⟩
theorem rule_c5bd880177c3_19 (e : Evidence) :
    review check_c5bd880177c3_19 e = .matched ↔ supported check_c5bd880177c3_19 e :=
  matched_iff check_c5bd880177c3_19 e
example : tests check_c5bd880177c3_19 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第五十二条（节选）　违反本条例，科学技术行政主管部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者主管机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7e245bdd920b_52 : Rule := ⟨"", "由其所在单位或者主管机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者主管机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例，科学技术行政主管部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_7e245bdd920b_52 (e : Evidence) :
    review check_7e245bdd920b_52 e = .matched ↔ supported check_7e245bdd920b_52 e :=
  matched_iff check_7e245bdd920b_52 e
example : tests check_7e245bdd920b_52 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
