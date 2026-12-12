import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第三十二条（节选）　国家机关及其工作人员在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7c25b2964ba1_32 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关及其工作人员在扬尘污染防治工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_7c25b2964ba1_32 (e : Evidence) :
    review check_7c25b2964ba1_32 e = .matched ↔ supported check_7c25b2964ba1_32 e :=
  matched_iff check_7c25b2964ba1_32 e
example : tests check_7c25b2964ba1_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
