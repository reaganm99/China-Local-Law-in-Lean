import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第六十一条（节选）　国家机关及其工作人员在生态文明建设中，有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更生态文明建设规划的；（二）未依法公开生态文明建设信息或者弄虚作假的；（三）未依法实施监督管理的；（四）无正当理由不接受监督的；（五）未依法受理投诉、举报或者未及时对投诉、举报事项进行处理的；（六）其他玩忽职守、滥用职权、徇私舞弊行为。
列举行为处分核对
-/
def check_1626f539fee1_61 : Rule := ⟨"国家机关及其工作人员在生态文明建设中，", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "擅自变更生态文明建设规划的", ["未依法公开生态文明建设信息或者弄虚作假的", "未依法实施监督管理的", "无正当理由不接受监督的", "未依法受理投诉、举报或者未及时对投诉、举报事项进行处理的", "其他玩忽职守、滥用职权、徇私舞弊行为"]⟩
theorem rule_1626f539fee1_61 (e : Evidence) :
    review check_1626f539fee1_61 e = .matched ↔ supported check_1626f539fee1_61 e :=
  matched_iff check_1626f539fee1_61 e
example : tests check_1626f539fee1_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
