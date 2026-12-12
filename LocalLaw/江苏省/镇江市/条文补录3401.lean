import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第八十一条（节选）　物业管理主管部门、街道办镇政府、其他有关行政主管部门工作人员以及受委托从事公务的人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_d7f796a17a9e_81 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "物业管理主管部门、街道办镇政府、其他有关行政主管部门工作人员以及受委托从事公务的人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_d7f796a17a9e_81 (e : Evidence) :
    review check_d7f796a17a9e_81 e = .matched ↔ supported check_d7f796a17a9e_81 e :=
  matched_iff check_d7f796a17a9e_81 e
example : tests check_d7f796a17a9e_81 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第三十八条（节选）　市、县级市（区）人民政府有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法批准使用长江岸线资源；（二）未依法履行监督检查职责，造成严重后果；（三）索取、收受他人财物，或者谋取其他利益；（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_6e25e1714a0c_38 : Rule := ⟨"市、县级市（区）人民政府有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法批准使用长江岸线资源", ["未依法履行监督检查职责，造成严重后果", "索取、收受他人财物，或者谋取其他利益", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_6e25e1714a0c_38 (e : Evidence) :
    review check_6e25e1714a0c_38 e = .matched ↔ supported check_6e25e1714a0c_38 e :=
  matched_iff check_6e25e1714a0c_38 e
example : tests check_6e25e1714a0c_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
