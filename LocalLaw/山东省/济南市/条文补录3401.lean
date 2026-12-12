import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第五十三条（节选）　违反本条例规定，市、县（区）人民政府和负有历史文化名城保护和监督管理职责的部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未组织编制或者未按照法定程序组织编制保护规划的；（二）擅自修改保护规划的；（三）未按照保护规划的要求或者未按照法定程序履行审批职责的；（四）未依法履行保护和监督管理职责，导致历史文化名城、名镇、名村和历史文化街区被警示、撤销称号的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_bf198918c95b_53 : Rule := ⟨"违反本条例规定，市、县（区）人民政府和负有历史文化名城保护和监督管理职责的部门及其工作人员", "依法给予处分", none, none, .discipline,
    "未组织编制或者未按照法定程序组织编制保护规划的", ["擅自修改保护规划的", "未按照保护规划的要求或者未按照法定程序履行审批职责的", "未依法履行保护和监督管理职责，导致历史文化名城、名镇、名村和历史文化街区被警示、撤销称号的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_bf198918c95b_53 (e : Evidence) :
    review check_bf198918c95b_53 e = .matched ↔ supported check_bf198918c95b_53 e :=
  matched_iff check_bf198918c95b_53 e
example : tests check_bf198918c95b_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十九条（节选）　城乡规划主管部门、城市管理行政执法部门及其他相关行政机关的工作人员在执行公务过程中，滥用职权、玩忽职守、徇私舞弊的，由上级主管部门或者监察机关依法给予处分。
履职行为处分核对
-/
def check_e171b07aa5df_89 : Rule := ⟨"", "由上级主管部门或者监察机关依法给予处分", some "上级主管部门或者监察机关", none, .discipline,
    "城乡规划主管部门、城市管理行政执法部门及其他相关行政机关的工作人员在执行公务过程中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e171b07aa5df_89 (e : Evidence) :
    review check_e171b07aa5df_89 e = .matched ↔ supported check_e171b07aa5df_89 e :=
  matched_iff check_e171b07aa5df_89 e
example : tests check_e171b07aa5df_89 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第四十三条（节选）　各级人民政府、负有大气环境保护监督管理职责的部门及其工作人员违反本条例规定，在履行监督管理职责中玩忽职守、滥用职权、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_c779bbecc27a_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、负有大气环境保护监督管理职责的部门及其工作人员违反本条例规定，在履行监督管理职责中玩忽职守、滥用职权、徇私舞弊、弄虚作假的", []⟩
theorem rule_c779bbecc27a_43 (e : Evidence) :
    review check_c779bbecc27a_43 e = .matched ↔ supported check_c779bbecc27a_43 e :=
  matched_iff check_c779bbecc27a_43 e
example : tests check_c779bbecc27a_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第七十一条（节选）　市政设施主管部门和其他有关部门的工作人员在市政设施管理中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_1d68ba7b3e30_71 : Rule := ⟨"市政设施主管部门和其他有关部门的工作人员在市政设施管理中，", "依法给予处分", none, none, .discipline,
    "不依法作出行政许可或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_1d68ba7b3e30_71 (e : Evidence) :
    review check_1d68ba7b3e30_71 e = .matched ↔ supported check_1d68ba7b3e30_71 e :=
  matched_iff check_1d68ba7b3e30_71 e
example : tests check_1d68ba7b3e30_71 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第四十二条（节选）　各级人民政府、气象主管机构和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照气象灾害防御方案或者气象灾害应急预案的要求采取必要措施、履行有关职责的；（二）不及时提供防御气象灾害所需的气象和水情、旱情、灾情等信息，造成严重后果的；（三）因玩忽职守导致重大漏报、错报气象灾害信息的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_556720ee47d8_42 : Rule := ⟨"各级人民政府、气象主管机构和其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照气象灾害防御方案或者气象灾害应急预案的要求采取必要措施、履行有关职责的", ["不及时提供防御气象灾害所需的气象和水情、旱情、灾情等信息，造成严重后果的", "因玩忽职守导致重大漏报、错报气象灾害信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_556720ee47d8_42 (e : Evidence) :
    review check_556720ee47d8_42 e = .matched ↔ supported check_556720ee47d8_42 e :=
  matched_iff check_556720ee47d8_42 e
example : tests check_556720ee47d8_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第四十八条（节选）　燃气主管部门和城管执法等有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由有关部门给予处分。
履职行为处分核对
-/
def check_828f9557fba9_48 : Rule := ⟨"", "由有关部门给予处分", some "有关部门", none, .discipline,
    "燃气主管部门和城管执法等有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_828f9557fba9_48 (e : Evidence) :
    review check_828f9557fba9_48 e = .matched ↔ supported check_828f9557fba9_48 e :=
  matched_iff check_828f9557fba9_48 e
example : tests check_828f9557fba9_48 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第七十三条（节选）　电力行政主管部门和其他有关部门及其工作人员在电力管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更电力发展规划和电网专项规划的；（二）在架空电力线路走廊和地下电缆通道（含管线共同沟）内批准其他妨碍电力设施安全的建设项目的；（三）受理举报、投诉案件未及时处理的；（四）徇私舞弊，对电力违法行为不予查处的；（五）利用职权侵犯他人合法权益的；（六）泄露检查中知悉的商业秘密或者举报人情况的；（七）将罚没财物据为己有的；（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_65a54c721f6f_73 : Rule := ⟨"电力行政主管部门和其他有关部门及其工作人员在电力管理工作中", "依法给予处分", none, none, .discipline,
    "擅自变更电力发展规划和电网专项规划的", ["在架空电力线路走廊和地下电缆通道（含管线共同沟）内批准其他妨碍电力设施安全的建设项目的", "受理举报、投诉案件未及时处理的", "徇私舞弊，对电力违法行为不予查处的", "利用职权侵犯他人合法权益的", "泄露检查中知悉的商业秘密或者举报人情况的", "将罚没财物据为己有的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_65a54c721f6f_73 (e : Evidence) :
    review check_65a54c721f6f_73 e = .matched ↔ supported check_65a54c721f6f_73 e :=
  matched_iff check_65a54c721f6f_73 e
example : tests check_65a54c721f6f_73 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第四十八条（节选）　市、县（市、区）人民政府相关部门工作人员，在防震减灾监督管理工作中滥用职权、徇私舞弊的，由所在单位或者上级主管部门给予处分；
履职行为处分核对
-/
def check_6130f85cc416_48 : Rule := ⟨"", "由所在单位或者上级主管部门给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "市、县（市、区）人民政府相关部门工作人员，在防震减灾监督管理工作中滥用职权、徇私舞弊的", []⟩
theorem rule_6130f85cc416_48 (e : Evidence) :
    review check_6130f85cc416_48 e = .matched ↔ supported check_6130f85cc416_48 e :=
  matched_iff check_6130f85cc416_48 e
example : tests check_6130f85cc416_48 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
