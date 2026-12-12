import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第五十四条（节选）　国家机关及其工作人员在物业管理监督管理工作中玩忽职守、徇私舞弊、滥用职权的，由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_e2d60c21cc54_54 : Rule := ⟨"", "由其主管机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在物业管理监督管理工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_e2d60c21cc54_54 (e : Evidence) :
    review check_e2d60c21cc54_54 e = .matched ↔ supported check_e2d60c21cc54_54 e :=
  matched_iff check_e2d60c21cc54_54 e
example : tests check_e2d60c21cc54_54 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
