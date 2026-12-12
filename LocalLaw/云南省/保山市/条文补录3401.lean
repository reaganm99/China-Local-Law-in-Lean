import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第三十六条（节选）　城市环境卫生行政主管部门、城市管理综合行政执法部门和其他有关职能部门及其工作人员违反本条例规定有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对依法应当受理的投诉、举报不受理，或者受理后不依法处理的；（二）对依法应当予以制止或者处罚的违法行为不予制止、处罚的；（三）辱骂、殴打当事人的；（四）其他滥用职权、玩忽职守、徇私舞弊行为。
列举行为处分核对
-/
def check_d7c4982696b7_36 : Rule := ⟨"城市环境卫生行政主管部门、城市管理综合行政执法部门和其他有关职能部门及其工作人员违反本条例规定", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "对依法应当受理的投诉、举报不受理，或者受理后不依法处理的", ["对依法应当予以制止或者处罚的违法行为不予制止、处罚的", "辱骂、殴打当事人的", "其他滥用职权、玩忽职守、徇私舞弊行为"]⟩
theorem rule_d7c4982696b7_36 (e : Evidence) :
    review check_d7c4982696b7_36 e = .matched ↔ supported check_d7c4982696b7_36 e :=
  matched_iff check_d7c4982696b7_36 e
example : tests check_d7c4982696b7_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第三十二条（节选）　国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_124ce75c09d8_32 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员违反本条例规定，在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_124ce75c09d8_32 (e : Evidence) :
    review check_124ce75c09d8_32 e = .matched ↔ supported check_124ce75c09d8_32 e :=
  matched_iff check_124ce75c09d8_32 e
example : tests check_124ce75c09d8_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第三十条（节选）　国家机关工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按法定程序编制、审批、修改或者擅自调整、改变、拒不执行田园城市保护规划的；（二）违反田园城市保护规划，在保护区内批准设立三类工业项目的；（三）在县城北部、南部、九甲片区农田批准建设与田园景观保护开发无关的建筑物、构筑物的；（四）对违反本条例规定应当予以制止和处罚的违法行为，不予制止、处罚的；（五）其他玩忽职守、滥用职权、徇私舞弊等行为的。
列举行为处分核对
-/
def check_d7ca7bd1ef78_30 : Rule := ⟨"国家机关工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按法定程序编制、审批、修改或者擅自调整、改变、拒不执行田园城市保护规划的", ["违反田园城市保护规划，在保护区内批准设立三类工业项目的", "在县城北部、南部、九甲片区农田批准建设与田园景观保护开发无关的建筑物、构筑物的", "对违反本条例规定应当予以制止和处罚的违法行为，不予制止、处罚的", "其他玩忽职守、滥用职权、徇私舞弊等行为的"]⟩
theorem rule_d7ca7bd1ef78_30 (e : Evidence) :
    review check_d7ca7bd1ef78_30 e = .matched ↔ supported check_d7ca7bd1ef78_30 e :=
  matched_iff check_d7ca7bd1ef78_30 e
example : tests check_d7ca7bd1ef78_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第三十一条（节选）　负有集中式饮用水水源保护地监督管理职责的部门及其工作人员，在集中式饮用水水源地保护工作中玩忽职守、滥用职权、徇私舞弊的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_98ccfe2faed2_31 : Rule := ⟨"", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有集中式饮用水水源保护地监督管理职责的部门及其工作人员，在集中式饮用水水源地保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_98ccfe2faed2_31 (e : Evidence) :
    review check_98ccfe2faed2_31 e = .matched ↔ supported check_98ccfe2faed2_31 e :=
  matched_iff check_98ccfe2faed2_31 e
example : tests check_98ccfe2faed2_31 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
