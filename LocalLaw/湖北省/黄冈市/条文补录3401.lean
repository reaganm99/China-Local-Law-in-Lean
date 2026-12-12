import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第四十四条（节选）　国家机关及其工作人员在物业服务监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_f1658a0f6288_44 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在物业服务监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f1658a0f6288_44 (e : Evidence) :
    review check_f1658a0f6288_44 e = .matched ↔ supported check_f1658a0f6288_44 e :=
  matched_iff check_f1658a0f6288_44 e
example : tests check_f1658a0f6288_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第四十三条（节选）　国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，依法给予处分;
履职行为处分核对
-/
def check_32969c8180e7_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_32969c8180e7_43 (e : Evidence) :
    review check_32969c8180e7_43 e = .matched ↔ supported check_32969c8180e7_43 e :=
  matched_iff check_32969c8180e7_43 e
example : tests check_32969c8180e7_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
