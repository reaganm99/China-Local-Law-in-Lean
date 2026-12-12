import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第二十二条（节选）　市、县级人民政府及其交通运输主管部门、其他有关部门的工作人员在城市公共交通管理工作中存在滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_d18274ccfc10_22 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、县级人民政府及其交通运输主管部门、其他有关部门的工作人员在城市公共交通管理工作中存在滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_d18274ccfc10_22 (e : Evidence) :
    review check_d18274ccfc10_22 e = .matched ↔ supported check_d18274ccfc10_22 e :=
  matched_iff check_d18274ccfc10_22 e
example : tests check_d18274ccfc10_22 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第三十二条（节选）　市、县（市、区）人民政府或者城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更造林绿化规划或者城市绿地系统规划的；（二）对绿化违法行为包庇、纵容的；（三）不依法行使职权，并造成严重后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_aa8f62a46f6d_32 : Rule := ⟨"市、县（市、区）人民政府或者城市绿化行政主管部门和其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自变更造林绿化规划或者城市绿地系统规划的", ["对绿化违法行为包庇、纵容的", "不依法行使职权，并造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_aa8f62a46f6d_32 (e : Evidence) :
    review check_aa8f62a46f6d_32 e = .matched ↔ supported check_aa8f62a46f6d_32 e :=
  matched_iff check_aa8f62a46f6d_32 e
example : tests check_aa8f62a46f6d_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
