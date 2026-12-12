import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第三十一条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b0d5e4261d63_31 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", []⟩
theorem rule_b0d5e4261d63_31 (e : Evidence) :
    review check_b0d5e4261d63_31 e = .matched ↔ supported check_b0d5e4261d63_31 e :=
  matched_iff check_b0d5e4261d63_31 e
example : tests check_b0d5e4261d63_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
