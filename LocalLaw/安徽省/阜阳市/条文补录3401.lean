import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十六条（节选）　市、县（市、区）人民政府、市、县（市、区）人民政府燃气管理部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_20b1da958355_46 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市、县（市、区）人民政府、市、县（市、区）人民政府燃气管理部门和其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_20b1da958355_46 (e : Evidence) :
    review check_20b1da958355_46 e = .matched ↔ supported check_20b1da958355_46 e :=
  matched_iff check_20b1da958355_46 e
example : tests check_20b1da958355_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
