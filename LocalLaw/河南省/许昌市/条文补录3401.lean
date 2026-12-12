import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第三十五条（节选）　城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变城市绿地性质的；（二）擅自调整城市绿线的；（三）对投诉举报不依法处理的；（四）违法实施行政许可和行政处罚的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_a4212af67cb9_35 : Rule := ⟨"城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自改变城市绿地性质的", ["擅自调整城市绿线的", "对投诉举报不依法处理的", "违法实施行政许可和行政处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_a4212af67cb9_35 (e : Evidence) :
    review check_a4212af67cb9_35 e = .matched ↔ supported check_a4212af67cb9_35 e :=
  matched_iff check_a4212af67cb9_35 e
example : tests check_a4212af67cb9_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
