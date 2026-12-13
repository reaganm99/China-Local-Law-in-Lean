import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第五十二条（节选）　从事专利管理工作的国家机关工作人员以及其他有关国家机关工作人员玩忽职守、徇私舞弊的，依法给予行政处分;
履职行为行政处分核对
-/
def check_f1f6318e690d_52 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "从事专利管理工作的国家机关工作人员以及其他有关国家机关工作人员玩忽职守、徇私舞弊的", []⟩
theorem rule_f1f6318e690d_52 (e : Evidence) :
    review check_f1f6318e690d_52 e = .matched ↔ supported check_f1f6318e690d_52 e :=
  matched_iff check_f1f6318e690d_52 e
example : tests check_f1f6318e690d_52 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四十三条（节选）　有关行政机关和公共体育设施管理单位及其工作人员不依法履行职责或者滥用职权、谋取私利的，对直接负责的主管人员和其他直接责任人员依法给予行政处分;
履职行为行政处分核对
-/
def check_b9927828a38e_43 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "有关行政机关和公共体育设施管理单位及其工作人员不依法履行职责或者滥用职权、谋取私利的", []⟩
theorem rule_b9927828a38e_43 (e : Evidence) :
    review check_b9927828a38e_43 e = .matched ↔ supported check_b9927828a38e_43 e :=
  matched_iff check_b9927828a38e_43 e
example : tests check_b9927828a38e_43 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
