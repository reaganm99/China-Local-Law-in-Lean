import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第七十四条（节选）　市容市貌主管部门和其他管理部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）应当作为而不作为造成严重后果的；（二）无法律依据或者不遵守法定程序实施行政处罚的；（三）无法定事由或者违反法定程序擅自改变已作出的行政处罚决定的；（四）刁难、侮辱、殴打或者唆使他人殴打当事人的；（五）故意损毁当事人财物的；（六）截留、挪用、私分罚款或者扣押、没收财物的；（七）索要、收受他人财物的；（八）要求当事人承担非法定义务的；（九）有其他违法执法行为的。
列举行为行政处分核对
-/
def check_acb4bdf41d93_74 : Rule := ⟨"市容市貌主管部门和其他管理部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "应当作为而不作为造成严重后果的", ["无法律依据或者不遵守法定程序实施行政处罚的", "无法定事由或者违反法定程序擅自改变已作出的行政处罚决定的", "刁难、侮辱、殴打或者唆使他人殴打当事人的", "故意损毁当事人财物的", "截留、挪用、私分罚款或者扣押、没收财物的", "索要、收受他人财物的", "要求当事人承担非法定义务的", "有其他违法执法行为的"]⟩
theorem rule_acb4bdf41d93_74 (e : Evidence) :
    review check_acb4bdf41d93_74 e = .matched ↔ supported check_acb4bdf41d93_74 e :=
  matched_iff check_acb4bdf41d93_74 e
example : tests check_acb4bdf41d93_74 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
