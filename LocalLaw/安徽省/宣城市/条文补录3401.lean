import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六十五条（节选）　城市管理等部门及其工作人员在城市管理活动中有下列情形之一的，由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的；（二）截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的；（三）包庇、纵容违法行为人的；（四）利用职务上的便利，索要、收受当事人财物的；（五）要求当事人承担超出法律、法规规定义务的；（六）欺骗、引诱当事人实施违法行为的；（七）其他违反法律、法规规定的情形。
列举行为行政处分核对
-/
def check_48202f8019e7_65 : Rule := ⟨"城市管理等部门及其工作人员在城市管理活动中", "由所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "所在单位或者上级主管部门、监察机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的", ["截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的", "包庇、纵容违法行为人的", "利用职务上的便利，索要、收受当事人财物的", "要求当事人承担超出法律、法规规定义务的", "欺骗、引诱当事人实施违法行为的", "其他违反法律、法规规定的情形"]⟩
theorem rule_48202f8019e7_65 (e : Evidence) :
    review check_48202f8019e7_65 e = .matched ↔ supported check_48202f8019e7_65 e :=
  matched_iff check_48202f8019e7_65 e
example : tests check_48202f8019e7_65 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十八条（节选）　违反本条例规定，负有居家养老服务管理和监督职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_045075261cb0_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，负有居家养老服务管理和监督职责的单位及其工作人员在工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_045075261cb0_28 (e : Evidence) :
    review check_045075261cb0_28 e = .matched ↔ supported check_045075261cb0_28 e :=
  matched_iff check_045075261cb0_28 e
example : tests check_045075261cb0_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景区规划在风景区内设立各类开发区的；（二）擅自修改风景区规划的；（三）风景区规划批准前批准在风景区内进行建设活动的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_44669932dc69_36 : Rule := ⟨"县级以上人民政府及其有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景区规划在风景区内设立各类开发区的", ["擅自修改风景区规划的", "风景区规划批准前批准在风景区内进行建设活动的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_44669932dc69_36 (e : Evidence) :
    review check_44669932dc69_36 e = .matched ↔ supported check_44669932dc69_36 e :=
  matched_iff check_44669932dc69_36 e
example : tests check_44669932dc69_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
