import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第三十三条（节选）　有关行政机关及其工作人员在黑龙滩水库生态环境保护工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的，由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1b8df62c3d2f_33 : Rule := ⟨"", "由有权机关对负有责任的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "有关行政机关及其工作人员在黑龙滩水库生态环境保护工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的", []⟩
theorem rule_1b8df62c3d2f_33 (e : Evidence) :
    review check_1b8df62c3d2f_33 e = .matched ↔ supported check_1b8df62c3d2f_33 e :=
  matched_iff check_1b8df62c3d2f_33 e
example : tests check_1b8df62c3d2f_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
