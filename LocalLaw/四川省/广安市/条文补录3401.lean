import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第三十三条（节选）　负有监督管理责任的行政机关及其工作人员违反本条例规定，失职、渎职或者有其他未正确履行职责，影响饮用水安全的，由有权机关对相关单位负有责任的主管人员和直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_6d672fd32cbf_33 : Rule := ⟨"", "由有权机关对相关单位负有责任的主管人员和直接责任人员给予行政处分", some "有权机关", some "相关单位负有责任的主管人员和直接责任人员", .administrative,
    "负有监督管理责任的行政机关及其工作人员违反本条例规定，失职、渎职或者有其他未正确履行职责，影响饮用水安全的", []⟩
theorem rule_6d672fd32cbf_33 (e : Evidence) :
    review check_6d672fd32cbf_33 e = .matched ↔ supported check_6d672fd32cbf_33 e :=
  matched_iff check_6d672fd32cbf_33 e
example : tests check_6d672fd32cbf_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
