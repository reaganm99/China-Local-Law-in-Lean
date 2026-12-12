import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十五条（节选）　文化、体育等有关行政主管部门及其工作人员违反本条例规定，不依法履行职责或者发现违法行为不予依法查处的，对负有责任的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_95eacf9f6f5d_25 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "文化、体育等有关行政主管部门及其工作人员违反本条例规定，不依法履行职责或者发现违法行为不予依法查处的", []⟩
theorem rule_95eacf9f6f5d_25 (e : Evidence) :
    review check_95eacf9f6f5d_25 e = .matched ↔ supported check_95eacf9f6f5d_25 e :=
  matched_iff check_95eacf9f6f5d_25 e
example : tests check_95eacf9f6f5d_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
