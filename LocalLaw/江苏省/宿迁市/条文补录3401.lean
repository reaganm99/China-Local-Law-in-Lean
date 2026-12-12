import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三十七条（节选）　负有农贸市场监督管理职责的部门以及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对主要责任人和其他直接责任人依法给予处分。
履职行为处分核对
-/
def check_713f456be461_37 : Rule := ⟨"", "由有权机关对主要责任人和其他直接责任人依法给予处分", some "有权机关", some "主要责任人和其他直接责任人", .discipline,
    "负有农贸市场监督管理职责的部门以及其工作人员不履行农贸市场监督管理职责或者有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_713f456be461_37 (e : Evidence) :
    review check_713f456be461_37 e = .matched ↔ supported check_713f456be461_37 e :=
  matched_iff check_713f456be461_37 e
example : tests check_713f456be461_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三十三条（节选）　有关行政管理部门及其工作人员在海绵城市建设与管理中有滥用职权、玩忽职守、徇私舞弊等行为的，由有权机关对主要责任人和其他直接责任人依法给予处分。
履职行为处分核对
-/
def check_2e2b94654fd9_33 : Rule := ⟨"", "由有权机关对主要责任人和其他直接责任人依法给予处分", some "有权机关", some "主要责任人和其他直接责任人", .discipline,
    "有关行政管理部门及其工作人员在海绵城市建设与管理中有滥用职权、玩忽职守、徇私舞弊等行为的", []⟩
theorem rule_2e2b94654fd9_33 (e : Evidence) :
    review check_2e2b94654fd9_33 e = .matched ↔ supported check_2e2b94654fd9_33 e :=
  matched_iff check_2e2b94654fd9_33 e
example : tests check_2e2b94654fd9_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
