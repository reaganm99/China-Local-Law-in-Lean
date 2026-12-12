import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十六条（节选）　文物行政主管部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不履行职责或者发现违法行为不予查处，造成严重后果的；（二）擅自借用或者非法侵占国有工业遗产的；（三）因不负责任造成工业遗产损毁或者流失的；（四）贪污、挪用工业遗产保护经费的。
列举行为行政处分核对
-/
def check_50efdab57984_36 : Rule := ⟨"文物行政主管部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不履行职责或者发现违法行为不予查处，造成严重后果的", ["擅自借用或者非法侵占国有工业遗产的", "因不负责任造成工业遗产损毁或者流失的", "贪污、挪用工业遗产保护经费的"]⟩
theorem rule_50efdab57984_36 (e : Evidence) :
    review check_50efdab57984_36 e = .matched ↔ supported check_50efdab57984_36 e :=
  matched_iff check_50efdab57984_36 e
example : tests check_50efdab57984_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
