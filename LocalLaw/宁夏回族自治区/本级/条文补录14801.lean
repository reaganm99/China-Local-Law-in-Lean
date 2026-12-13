import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十八条（节选）　价格主管部门和其他相关部门的工作人员在价格工作中，玩忽职守、徇私舞弊、滥用职权的，由上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_3496d91579d0_38 : Rule := ⟨"", "由上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "上级主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "价格主管部门和其他相关部门的工作人员在价格工作中，玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_3496d91579d0_38 (e : Evidence) :
    review check_3496d91579d0_38 e = .matched ↔ supported check_3496d91579d0_38 e :=
  matched_iff check_3496d91579d0_38 e
example : tests check_3496d91579d0_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
