import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第三十八条（节选）　违反本办法规定，有关行政主管部门及其工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法审批建设管廊、管线的；（二）未履行监督职责，导致管廊建设不符合建设工程质量要求的；（三）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_f63c41f8068a_38 : Rule := ⟨"违反本办法规定，有关行政主管部门及其工作人员", "依法给予行政处分", none, none, .administrative,
    "违法审批建设管廊、管线的", ["未履行监督职责，导致管廊建设不符合建设工程质量要求的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_f63c41f8068a_38 (e : Evidence) :
    review check_f63c41f8068a_38 e = .matched ↔ supported check_f63c41f8068a_38 e :=
  matched_iff check_f63c41f8068a_38 e
example : tests check_f63c41f8068a_38 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
