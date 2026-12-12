import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第三十九条（节选）　县级以上人民政府住房和城乡建设主管部门、其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_1df13cb0f7ea_39 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府住房和城乡建设主管部门、其他有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1df13cb0f7ea_39 (e : Evidence) :
    review check_1df13cb0f7ea_39 e = .matched ↔ supported check_1df13cb0f7ea_39 e :=
  matched_iff check_1df13cb0f7ea_39 e
example : tests check_1df13cb0f7ea_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第六十四条（节选）　城市管理有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者不正当履行法律、法规和本条例规定职责的；（二）无法定依据或者违反法定程序改变已作出的行政处罚决定的；（三）不具有行政执法资格或者不按照规定使用执法证件执法的；（四）截留、私分或者变相私分查封、扣押、没收的财物、违法所得或者罚款的；（五）包庇、纵容违法行为的；（六）泄露国家秘密或者泄露商业秘密造成恶劣影响和严重后果的；（七）利用职务上的便利，故意损毁行政相对人财物或者索要、收受行政相对人财物的；（八）故意刁难、辱骂、殴打或者唆使他人殴打行政相对人的；（九）违反法律、法规、规章规定的其他情形。
列举行为处分核对
-/
def check_b173d151d448_64 : Rule := ⟨"城市管理有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行或者不正当履行法律、法规和本条例规定职责的", ["无法定依据或者违反法定程序改变已作出的行政处罚决定的", "不具有行政执法资格或者不按照规定使用执法证件执法的", "截留、私分或者变相私分查封、扣押、没收的财物、违法所得或者罚款的", "包庇、纵容违法行为的", "泄露国家秘密或者泄露商业秘密造成恶劣影响和严重后果的", "利用职务上的便利，故意损毁行政相对人财物或者索要、收受行政相对人财物的", "故意刁难、辱骂、殴打或者唆使他人殴打行政相对人的", "违反法律、法规、规章规定的其他情形"]⟩
theorem rule_b173d151d448_64 (e : Evidence) :
    review check_b173d151d448_64 e = .matched ↔ supported check_b173d151d448_64 e :=
  matched_iff check_b173d151d448_64 e
example : tests check_b173d151d448_64 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
