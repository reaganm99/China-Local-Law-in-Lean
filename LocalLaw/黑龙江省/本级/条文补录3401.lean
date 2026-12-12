import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十九条（节选）　县级以上人民政府有关部门及其工作人员，气象主管机构、评价机构及其工作人员违反本条例规定，在农产品气候品质评价确定备选目录、申报、评价、证书和标识发放、监督管理中徇私舞弊、滥用职权、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_d1fd2b37119a_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府有关部门及其工作人员，气象主管机构、评价机构及其工作人员违反本条例规定，在农产品气候品质评价确定备选目录、申报、评价、证书和标识发放、监督管理中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_d1fd2b37119a_29 (e : Evidence) :
    review check_d1fd2b37119a_29 e = .matched ↔ supported check_d1fd2b37119a_29 e :=
  matched_iff check_d1fd2b37119a_29 e
example : tests check_d1fd2b37119a_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五十八条（节选）　违反本条例规定，医疗保障、卫生健康、税务等行政部门工作人员未履行医疗保障基金监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_afcbd31cdcbd_58 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，医疗保障、卫生健康、税务等行政部门工作人员未履行医疗保障基金监督管理职责，或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_afcbd31cdcbd_58 (e : Evidence) :
    review check_afcbd31cdcbd_58 e = .matched ↔ supported check_afcbd31cdcbd_58 e :=
  matched_iff check_afcbd31cdcbd_58 e
example : tests check_afcbd31cdcbd_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十三条（节选）　县级以上人民政府以及自然资源、农业农村等有关部门和乡（镇）人民政府及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分:（一）违反法定权限、程序，擅自批准或者修改国土空间规划的；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的；（三）违反法定权限、程序审批同意占用耕地开展绿化造林、超标准建设绿色通道、挖田造湖造景等活动，或者占用永久基本农田扩大自然保护地的；（四）违反法定权限、程序进行土地征收的；（五）违法减免土地有偿使用费等土地费用的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c35184502caf_53 : Rule := ⟨"县级以上人民政府以及自然资源、农业农村等有关部门和乡（镇）人民政府及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序，擅自批准或者修改国土空间规划的", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的", "违反法定权限、程序审批同意占用耕地开展绿化造林、超标准建设绿色通道、挖田造湖造景等活动，或者占用永久基本农田扩大自然保护地的", "违反法定权限、程序进行土地征收的", "违法减免土地有偿使用费等土地费用的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c35184502caf_53 (e : Evidence) :
    review check_c35184502caf_53 e = .matched ↔ supported check_c35184502caf_53 e :=
  matched_iff check_c35184502caf_53 e
example : tests check_c35184502caf_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十八条（节选）　国家机关工作人员在房地产开发监督管理工作中玩忽职守、徇私舞弊、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_cd1a5c8936f2_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在房地产开发监督管理工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_cd1a5c8936f2_28 (e : Evidence) :
    review check_cd1a5c8936f2_28 e = .matched ↔ supported check_cd1a5c8936f2_28 e :=
  matched_iff check_cd1a5c8936f2_28 e
example : tests check_cd1a5c8936f2_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门工作人员，在投资促进和服务保障工作中滥用职权、徇私舞弊、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_bd7007b3b854_35 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府及其有关部门工作人员，在投资促进和服务保障工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_bd7007b3b854_35 (e : Evidence) :
    review check_bd7007b3b854_35 e = .matched ↔ supported check_bd7007b3b854_35 e :=
  matched_iff check_bd7007b3b854_35 e
example : tests check_bd7007b3b854_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第四十条（节选）　县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员不依法履行测绘地理信息监督管理职责，玩忽职守、滥用职权、徇私舞弊的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_e6885318f8d5_40 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员不依法履行测绘地理信息监督管理职责，玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e6885318f8d5_40 (e : Evidence) :
    review check_e6885318f8d5_40 e = .matched ↔ supported check_e6885318f8d5_40 e :=
  matched_iff check_e6885318f8d5_40 e
example : tests check_e6885318f8d5_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第五十七条（节选）　各级人民政府有关部门及其工作人员，在消防工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_b3b514684164_57 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府有关部门及其工作人员，在消防工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b3b514684164_57 (e : Evidence) :
    review check_b3b514684164_57 e = .matched ↔ supported check_b3b514684164_57 e :=
  matched_iff check_b3b514684164_57 e
example : tests check_b3b514684164_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十三条（节选）　爱国卫生监督员及其他有关国家机关工作人员在爱国卫生监督检查工作中，滥用职权、玩忽职守、徇私舞弊或借机报复的，由其所在单位或上级机关给予行政处分。
履职行为行政处分核对
-/
def check_7ef417de5629_33 : Rule := ⟨"", "由其所在单位或上级机关给予行政处分", some "其所在单位或上级机关", none, .administrative,
    "爱国卫生监督员及其他有关国家机关工作人员在爱国卫生监督检查工作中，滥用职权、玩忽职守、徇私舞弊或借机报复的", []⟩
theorem rule_7ef417de5629_33 (e : Evidence) :
    review check_7ef417de5629_33 e = .matched ↔ supported check_7ef417de5629_33 e :=
  matched_iff check_7ef417de5629_33 e
example : tests check_7ef417de5629_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十八条（节选）　电力行政主管部门和有关行政部门的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对于受理的举报案件，未予及时处理的；（二）在执法过程中徇私舞弊，发现违法行为不予查处的；（三）利用职权，侵犯他人合法权益的；（四）泄露电力用户的商业秘密或者举报人情况的；（五）将收缴、罚没的财物据为己有的；（六）不依法履行电力设施建设与保护职责的其他行为。
列举行为行政处分核对
-/
def check_6609f2a8cf6b_48 : Rule := ⟨"电力行政主管部门和有关行政部门的工作人员", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对于受理的举报案件，未予及时处理的", ["在执法过程中徇私舞弊，发现违法行为不予查处的", "利用职权，侵犯他人合法权益的", "泄露电力用户的商业秘密或者举报人情况的", "将收缴、罚没的财物据为己有的", "不依法履行电力设施建设与保护职责的其他行为"]⟩
theorem rule_6609f2a8cf6b_48 (e : Evidence) :
    review check_6609f2a8cf6b_48 e = .matched ↔ supported check_6609f2a8cf6b_48 e :=
  matched_iff check_6609f2a8cf6b_48 e
example : tests check_6609f2a8cf6b_48 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十八条（节选）　违反本条例规定，有关部门及其工作人员未履行电动车管理职责，或者滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_687c4032369b_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，有关部门及其工作人员未履行电动车管理职责，或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_687c4032369b_28 (e : Evidence) :
    review check_687c4032369b_28 e = .matched ↔ supported check_687c4032369b_28 e :=
  matched_iff check_687c4032369b_28 e
example : tests check_687c4032369b_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第五十四条（节选）　违反本条例规定，各级人民政府和县级以上人民政府有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_7a7488f3677f_54 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，各级人民政府和县级以上人民政府有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_7a7488f3677f_54 (e : Evidence) :
    review check_7a7488f3677f_54 e = .matched ↔ supported check_7a7488f3677f_54 e :=
  matched_iff check_7a7488f3677f_54 e
example : tests check_7a7488f3677f_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第二十八条（节选）　交通运输主管部门以及其他有关行政主管部门不依法履行本条例规定的职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_05babb19b552_28 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "交通运输主管部门以及其他有关行政主管部门不依法履行本条例规定的职责的", []⟩
theorem rule_05babb19b552_28 (e : Evidence) :
    review check_05babb19b552_28 e = .matched ↔ supported check_05babb19b552_28 e :=
  matched_iff check_05babb19b552_28 e
example : tests check_05babb19b552_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
