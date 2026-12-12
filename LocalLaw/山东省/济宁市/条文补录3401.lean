import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三十五条（节选）　违反本条例规定，市、县（市、区）人民政府及其有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不符合行政许可条件准予行政许可的；（二）未依法履行监督检查职责，造成严重后果的；（三）索取、收受他人财物，或者谋取其他不正当利益的；（四）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_461c8651c8b6_35 : Rule := ⟨"违反本条例规定，市、县（市、区）人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不符合行政许可条件准予行政许可的", ["未依法履行监督检查职责，造成严重后果的", "索取、收受他人财物，或者谋取其他不正当利益的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_461c8651c8b6_35 (e : Evidence) :
    review check_461c8651c8b6_35 e = .matched ↔ supported check_461c8651c8b6_35 e :=
  matched_iff check_461c8651c8b6_35 e
example : tests check_461c8651c8b6_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
