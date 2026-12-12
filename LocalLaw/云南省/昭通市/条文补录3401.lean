import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第三十二条（节选）　城市管理行政部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，由司法机关依法追究刑事责任：（一）未按照法定程序实施行政管理和执法的；（二）违规收费或者收缴罚款后不出具专用票据的；（三）侵犯当事人合法权益的；（四）其他违反法律、法规规定的行为。
列举行为行政处分核对
-/
def check_7e1e9b627027_32 : Rule := ⟨"城市管理行政部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按照法定程序实施行政管理和执法的", ["违规收费或者收缴罚款后不出具专用票据的", "侵犯当事人合法权益的", "其他违反法律、法规规定的行为"]⟩
theorem rule_7e1e9b627027_32 (e : Evidence) :
    review check_7e1e9b627027_32 e = .matched ↔ supported check_7e1e9b627027_32 e :=
  matched_iff check_7e1e9b627027_32 e
example : tests check_7e1e9b627027_32 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
