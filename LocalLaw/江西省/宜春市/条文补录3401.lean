import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第二十二条（节选）　负有四方井水库饮用水水源保护职责的各级人民政府和有关部门及其工作人员，违反本条例规定，不履行或者不正确履行职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_8c1344660cc4_22 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有四方井水库饮用水水源保护职责的各级人民政府和有关部门及其工作人员，违反本条例规定，不履行或者不正确履行职责的", []⟩
theorem rule_8c1344660cc4_22 (e : Evidence) :
    review check_8c1344660cc4_22 e = .matched ↔ supported check_8c1344660cc4_22 e :=
  matched_iff check_8c1344660cc4_22 e
example : tests check_8c1344660cc4_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
