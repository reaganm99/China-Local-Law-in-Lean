import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第二十八条（节选）　农贸市场监督管理相关部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对主要责任人和其他直接责任人依法给予处分。
履职行为处分核对
-/
def check_24c5a6cae68f_28 : Rule := ⟨"", "由有权机关对主要责任人和其他直接责任人依法给予处分", some "有权机关", some "主要责任人和其他直接责任人", .discipline,
    "农贸市场监督管理相关部门及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_24c5a6cae68f_28 (e : Evidence) :
    review check_24c5a6cae68f_28 e = .matched ↔ supported check_24c5a6cae68f_28 e :=
  matched_iff check_24c5a6cae68f_28 e
example : tests check_24c5a6cae68f_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
