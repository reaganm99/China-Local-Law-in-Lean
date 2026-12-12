import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《焦作市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
原文节选
第三十三条（节选）　市、县（市）、区人民政府有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定标准规划配置养老服务设施的；（二）擅自改变养老服务设施建设用地用途或者养老服务设施使用性质的；（三）未按照规定履行监督管理职责，造成严重后果的；（四）未按照规定落实养老服务优惠扶持政策的；（五）未按照规定及时处理反馈投诉举报，造成恶劣影响的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_fcbba564cc12_33 : Rule := ⟨"市、县（市）、区人民政府有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定标准规划配置养老服务设施的", ["擅自改变养老服务设施建设用地用途或者养老服务设施使用性质的", "未按照规定履行监督管理职责，造成严重后果的", "未按照规定落实养老服务优惠扶持政策的", "未按照规定及时处理反馈投诉举报，造成恶劣影响的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_fcbba564cc12_33 (e : Evidence) :
    review check_fcbba564cc12_33 e = .matched ↔ supported check_fcbba564cc12_33 e :=
  matched_iff check_fcbba564cc12_33 e
example : tests check_fcbba564cc12_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第三十一条（节选）　市、县（市）、区人民政府文化和旅游等部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、挪用、挤占太极拳保护和发展专项经费的；（二）非法占有、损毁太极拳资料、实物、场所、设施的；（三）在太极拳代表性传承人认定过程中，徇私舞弊、弄虚作假的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_39c6edf11b33_31 : Rule := ⟨"市、县（市）、区人民政府文化和旅游等部门及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "截留、挪用、挤占太极拳保护和发展专项经费的", ["非法占有、损毁太极拳资料、实物、场所、设施的", "在太极拳代表性传承人认定过程中，徇私舞弊、弄虚作假的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_39c6edf11b33_31 (e : Evidence) :
    review check_39c6edf11b33_31 e = .matched ↔ supported check_39c6edf11b33_31 e :=
  matched_iff check_39c6edf11b33_31 e
example : tests check_39c6edf11b33_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
