import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第三十三条（节选）　市、县（市、区）人民政府民政部门以及其他有关部门在失能老年人照护服务监督管理工作中，违反本条例规定，有下列情形之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定履行监督管理职责，造成不良影响的；（二）未按照规定落实相关扶持、保障、优惠政策的；（三）对相关投诉、举报，不及时核实处理的；（四）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_ce119d5a9910_33 : Rule := ⟨"市、县（市、区）人民政府民政部门以及其他有关部门在失能老年人照护服务监督管理工作中，违反本条例规定，", "对其直接负责的主管人员和其他直接责任人员依法给予处分", none, some "其直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定履行监督管理职责，造成不良影响的", ["未按照规定落实相关扶持、保障、优惠政策的", "对相关投诉、举报，不及时核实处理的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_ce119d5a9910_33 (e : Evidence) :
    review check_ce119d5a9910_33 e = .matched ↔ supported check_ce119d5a9910_33 e :=
  matched_iff check_ce119d5a9910_33 e
example : tests check_ce119d5a9910_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
