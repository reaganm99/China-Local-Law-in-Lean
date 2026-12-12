import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十九条（节选）　国家机关及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法决策或者滥用职权造成列入保护名录的红色资源及其历史风貌损毁、破坏的；（二）对发现的违法行为不及时查处或者有其他不依法履行职责行为，造成列入保护名录的红色资源损毁或者灭失等严重后果的；（三）违法使用红色资源保护资金的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_dc5c40e35aa3_39 : Rule := ⟨"国家机关及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法决策或者滥用职权造成列入保护名录的红色资源及其历史风貌损毁、破坏的", ["对发现的违法行为不及时查处或者有其他不依法履行职责行为，造成列入保护名录的红色资源损毁或者灭失等严重后果的", "违法使用红色资源保护资金的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_dc5c40e35aa3_39 (e : Evidence) :
    review check_dc5c40e35aa3_39 e = .matched ↔ supported check_dc5c40e35aa3_39 e :=
  matched_iff check_dc5c40e35aa3_39 e
example : tests check_dc5c40e35aa3_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
