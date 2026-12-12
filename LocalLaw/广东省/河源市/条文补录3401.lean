import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第三十一条（节选）　各级人民政府有关部门及其工作人员，违反本条例规定，不履行或者不正确履行农村生活垃圾管理职责的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_c1ef0ed3419a_31 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "各级人民政府有关部门及其工作人员，违反本条例规定，不履行或者不正确履行农村生活垃圾管理职责的", []⟩
theorem rule_c1ef0ed3419a_31 (e : Evidence) :
    review check_c1ef0ed3419a_31 e = .matched ↔ supported check_c1ef0ed3419a_31 e :=
  matched_iff check_c1ef0ed3419a_31 e
example : tests check_c1ef0ed3419a_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
