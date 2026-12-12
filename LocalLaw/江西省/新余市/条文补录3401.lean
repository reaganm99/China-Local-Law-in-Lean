import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第十八条（节选）　林业主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，造成森林资源和森林公园财产重大损失或者重大安全事故的，对直接负责的主管人员和其他责任人员依法给予处分。
履职行为处分核对
-/
def check_cc1afb0255c4_18 : Rule := ⟨"", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "林业主管部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，造成森林资源和森林公园财产重大损失或者重大安全事故的", []⟩
theorem rule_cc1afb0255c4_18 (e : Evidence) :
    review check_cc1afb0255c4_18 e = .matched ↔ supported check_cc1afb0255c4_18 e :=
  matched_iff check_cc1afb0255c4_18 e
example : tests check_cc1afb0255c4_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
