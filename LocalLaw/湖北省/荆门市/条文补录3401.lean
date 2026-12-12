import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第五十六条（节选）　城市管理主管部门和相关主管部门及其工作人员违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）继续行使已经相对集中到城市管理主管部门的行政处罚权；（二）不履行或者不正当履行法律、法规和本条例规定职责；（三）无法定依据或者违反法定程序改变已作出的行政处罚决定；（四）不具有行政执法资格或者不按照规定使用执法证件执法；（五）截留、私分或者变相私分查封、扣押、没收的非法财物、违法所得或者罚款；（六）包庇、纵容违法行为；（七）泄露国家秘密或者泄露商业秘密造成恶劣影响和严重后果；（八）利用职务上的便利，故意损毁行政相对人财物或者索要、收受行政相对人财物；（九）故意刁难、辱骂、殴打或者唆使他人殴打行政相对人；（十）违反法律、法规规定的其他情形。
列举行为处分核对
-/
def check_0369012b6af4_56 : Rule := ⟨"城市管理主管部门和相关主管部门及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "继续行使已经相对集中到城市管理主管部门的行政处罚权", ["不履行或者不正当履行法律、法规和本条例规定职责", "无法定依据或者违反法定程序改变已作出的行政处罚决定", "不具有行政执法资格或者不按照规定使用执法证件执法", "截留、私分或者变相私分查封、扣押、没收的非法财物、违法所得或者罚款", "包庇、纵容违法行为", "泄露国家秘密或者泄露商业秘密造成恶劣影响和严重后果", "利用职务上的便利，故意损毁行政相对人财物或者索要、收受行政相对人财物", "故意刁难、辱骂、殴打或者唆使他人殴打行政相对人", "违反法律、法规规定的其他情形"]⟩
theorem rule_0369012b6af4_56 (e : Evidence) :
    review check_0369012b6af4_56 e = .matched ↔ supported check_0369012b6af4_56 e :=
  matched_iff check_0369012b6af4_56 e
example : tests check_0369012b6af4_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第三十条（节选）　国家机关及其工作人员在既有住宅加装电梯工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4f107cc1857d_30 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在既有住宅加装电梯工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4f107cc1857d_30 (e : Evidence) :
    review check_4f107cc1857d_30 e = .matched ↔ supported check_4f107cc1857d_30 e :=
  matched_iff check_4f107cc1857d_30 e
example : tests check_4f107cc1857d_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
