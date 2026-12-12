import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十五条（节选）　县级以上人民政府及其水行政主管部门、流域管理机构和其他有关主管部门及其工作人员，有下列行为之一的，对负有责任的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位或者个人签署审查同意意见的；（二）不执行水量分配方案、水量调度计划或者应急调度的；（三）不按照规定拟定、实施流域水功能区划的；（四）不履行流域水质状况监测、报告职责的；（五）不履行监督职责，或者发现违法行为不予查处的。
列举行为处分核对
-/
def check_7ddfa9096da2_25 : Rule := ⟨"县级以上人民政府及其水行政主管部门、流域管理机构和其他有关主管部门及其工作人员，", "对负有责任的主管人员和其他直接责任人员，依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对不符合法定条件的单位或者个人签署审查同意意见的", ["不执行水量分配方案、水量调度计划或者应急调度的", "不按照规定拟定、实施流域水功能区划的", "不履行流域水质状况监测、报告职责的", "不履行监督职责，或者发现违法行为不予查处的"]⟩
theorem rule_7ddfa9096da2_25 (e : Evidence) :
    review check_7ddfa9096da2_25 e = .matched ↔ supported check_7ddfa9096da2_25 e :=
  matched_iff check_7ddfa9096da2_25 e
example : tests check_7ddfa9096da2_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第四十九条（节选）　县级以上人民政府电力行政主管部门和有关部门的工作人员在供用电管理工作中滥用职权、玩忽职守、徇私舞弊的，由任免机关或者监察机关依法给予处分；
履职行为处分核对
-/
def check_ee428110763c_49 : Rule := ⟨"", "由任免机关或者监察机关依法给予处分", some "任免机关或者监察机关", none, .discipline,
    "县级以上人民政府电力行政主管部门和有关部门的工作人员在供用电管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ee428110763c_49 (e : Evidence) :
    review check_ee428110763c_49 e = .matched ↔ supported check_ee428110763c_49 e :=
  matched_iff check_ee428110763c_49 e
example : tests check_ee428110763c_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第五十条（节选）　科学技术等相关主管部门及其工作人员在科技成果转化活动中滥用职权、玩忽职守、徇私舞弊的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_2f3252d08cc9_50 : Rule := ⟨"", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "科学技术等相关主管部门及其工作人员在科技成果转化活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_2f3252d08cc9_50 (e : Evidence) :
    review check_2f3252d08cc9_50 e = .matched ↔ supported check_2f3252d08cc9_50 e :=
  matched_iff check_2f3252d08cc9_50 e
example : tests check_2f3252d08cc9_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第四十七条（节选）　各级人民政府、县级以上人民政府生态环境主管部门和其他负有固体废物污染环境监督管理职责的部门违反本条例规定，未依法履行监管职责，造成环境污染的，由有关机关依法对负有责任的主管人员和其他直接责任人员给予处分；
履职行为处分核对
-/
def check_1a1749b365d1_47 : Rule := ⟨"", "由有关机关依法对负有责任的主管人员和其他直接责任人员给予处分", some "有关机关", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、县级以上人民政府生态环境主管部门和其他负有固体废物污染环境监督管理职责的部门违反本条例规定，未依法履行监管职责，造成环境污染的", []⟩
theorem rule_1a1749b365d1_47 (e : Evidence) :
    review check_1a1749b365d1_47 e = .matched ↔ supported check_1a1749b365d1_47 e :=
  matched_iff check_1a1749b365d1_47 e
example : tests check_1a1749b365d1_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第五十七条（节选）　各级人民政府以及人力资源和社会保障主管部门、其他有关部门或者机构的工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）管理、使用就业专项资金混乱造成损失的；（二）挪用就业专项资金的；（三）伪造或者协助他人伪造材料骗取就业专项资金的；（四）未按照本办法第十七条规定公开相关内容的；（五）对符合享受补贴、资助、贴息等条件的单位或者个人，拖延或者拒不发放补贴、资助、贴息的；（六）未按照本办法第二十八条规定开展公共就业服务工作的；（七）未按照本办法第三十一条和第三十二条规定办理登记或者备案手续的；（八）虚报就业促进考核指标的；（九）其他弄虚作假、滥用职权、玩忽职守或者徇私舞弊的行为。
列举行为处分核对
-/
def check_2445601d2c54_57 : Rule := ⟨"各级人民政府以及人力资源和社会保障主管部门、其他有关部门或者机构的工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "管理、使用就业专项资金混乱造成损失的", ["挪用就业专项资金的", "伪造或者协助他人伪造材料骗取就业专项资金的", "未按照本办法第十七条规定公开相关内容的", "对符合享受补贴、资助、贴息等条件的单位或者个人，拖延或者拒不发放补贴、资助、贴息的", "未按照本办法第二十八条规定开展公共就业服务工作的", "未按照本办法第三十一条和第三十二条规定办理登记或者备案手续的", "虚报就业促进考核指标的", "其他弄虚作假、滥用职权、玩忽职守或者徇私舞弊的行为"]⟩
theorem rule_2445601d2c54_57 (e : Evidence) :
    review check_2445601d2c54_57 e = .matched ↔ supported check_2445601d2c54_57 e :=
  matched_iff check_2445601d2c54_57 e
example : tests check_2445601d2c54_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十四条（节选）　民办学校的审批机关及其工作人员有下列行为之一的，由监察机关或者上级主管部门对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合法定条件的申请故意刁难、拖延不办或者逾期不予答复的；（二）批准不符合法定条件的申请人举办民办学校的；（三）利用职务上的便利收受他人财物或者其他利益的。
列举行为处分核对
-/
def check_3af66db4b8d8_44 : Rule := ⟨"民办学校的审批机关及其工作人员", "由监察机关或者上级主管部门对负有责任的主管人员和其他直接责任人员依法给予处分", some "监察机关或者上级主管部门", some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对符合法定条件的申请故意刁难、拖延不办或者逾期不予答复的", ["批准不符合法定条件的申请人举办民办学校的", "利用职务上的便利收受他人财物或者其他利益的"]⟩
theorem rule_3af66db4b8d8_44 (e : Evidence) :
    review check_3af66db4b8d8_44 e = .matched ↔ supported check_3af66db4b8d8_44 e :=
  matched_iff check_3af66db4b8d8_44 e
example : tests check_3af66db4b8d8_44 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第五十九条（节选）　计量行政主管部门及其工作人员违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定实施行政许可的；（二）违反规定对同一企业的同一产品进行重复抽检或者监督试验的；（三）抽取、返还、赔偿检验样品不符合规定的；（四）违反规定实施查封、扣押的；（五）对举报或者投诉的计量违法行为没有按本办法的规定及时受理或者查处的；（六）违反国家或者省的规定收取费用的；（七）徇私舞弊、滥用职权、索贿受贿的。
列举行为处分核对
-/
def check_ee598fe0c04e_59 : Rule := ⟨"计量行政主管部门及其工作人员违反本办法规定，", "对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反规定实施行政许可的", ["违反规定对同一企业的同一产品进行重复抽检或者监督试验的", "抽取、返还、赔偿检验样品不符合规定的", "违反规定实施查封、扣押的", "对举报或者投诉的计量违法行为没有按本办法的规定及时受理或者查处的", "违反国家或者省的规定收取费用的", "徇私舞弊、滥用职权、索贿受贿的"]⟩
theorem rule_ee598fe0c04e_59 (e : Evidence) :
    review check_ee598fe0c04e_59 e = .matched ↔ supported check_ee598fe0c04e_59 e :=
  matched_iff check_ee598fe0c04e_59 e
example : tests check_ee598fe0c04e_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十条（节选）　社会保险行政部门工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）无正当理由不受理工伤认定申请，或者弄虚作假将不符合工伤条件的人员认定为工伤职工的；（二）未妥善保管申请工伤认定的证据材料，致使有关证据灭失的；（三）收受当事人财物的。
列举行为处分核对
-/
def check_bc79c915c2e6_60 : Rule := ⟨"社会保险行政部门工作人员", "依法给予处分", none, none, .discipline,
    "无正当理由不受理工伤认定申请，或者弄虚作假将不符合工伤条件的人员认定为工伤职工的", ["未妥善保管申请工伤认定的证据材料，致使有关证据灭失的", "收受当事人财物的"]⟩
theorem rule_bc79c915c2e6_60 (e : Evidence) :
    review check_bc79c915c2e6_60 e = .matched ↔ supported check_bc79c915c2e6_60 e :=
  matched_iff check_bc79c915c2e6_60 e
example : tests check_bc79c915c2e6_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第五十五条（节选）　国家机关工作人员在建设工程质量监督管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行监督检查职责的；（二）违法审批的；（三）对应当受理的投诉、举报案件不受理或者拖延的；（四）泄露举报人信息或者对举报人进行报复、陷害的；（五）干扰和妨碍查处工作的；（六）包庇违法行为或者帮助违法行为人逃避查处的；（七）滥用职权，给公民、法人和其他组织的合法权益造成损害的；（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_fd2496bc8ea2_55 : Rule := ⟨"国家机关工作人员在建设工程质量监督管理工作中", "依法给予处分", none, none, .discipline,
    "未履行监督检查职责的", ["违法审批的", "对应当受理的投诉、举报案件不受理或者拖延的", "泄露举报人信息或者对举报人进行报复、陷害的", "干扰和妨碍查处工作的", "包庇违法行为或者帮助违法行为人逃避查处的", "滥用职权，给公民、法人和其他组织的合法权益造成损害的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_fd2496bc8ea2_55 (e : Evidence) :
    review check_fd2496bc8ea2_55 e = .matched ↔ supported check_fd2496bc8ea2_55 e :=
  matched_iff check_fd2496bc8ea2_55 e
example : tests check_fd2496bc8ea2_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十八条（节选）　国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守或者其他违法行为的，依法给予处分。
履职行为处分核对
-/
def check_6d95c28e5955_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守或者其他违法行为的", []⟩
theorem rule_6d95c28e5955_28 (e : Evidence) :
    review check_6d95c28e5955_28 e = .matched ↔ supported check_6d95c28e5955_28 e :=
  matched_iff check_6d95c28e5955_28 e
example : tests check_6d95c28e5955_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第三十二条（节选）　成品油流通主管部门等有关部门和机构的工作人员在成品油流通管理工作中，有玩忽职守、滥用职权、徇私枉法行为的，依法给予处分。
履职行为处分核对
-/
def check_c1cb9277218b_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "成品油流通主管部门等有关部门和机构的工作人员在成品油流通管理工作中，有玩忽职守、滥用职权、徇私枉法行为的", []⟩
theorem rule_c1cb9277218b_32 (e : Evidence) :
    review check_c1cb9277218b_32 e = .matched ↔ supported check_c1cb9277218b_32 e :=
  matched_iff check_c1cb9277218b_32 e
example : tests check_c1cb9277218b_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第三十五条（节选）　无线电主管部门和其他有关主管部门在无线电监督管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定条件、程序批准使用频率，批准设置、使用无线电台（站）或者发放无线电台（站）执照的；（二）未及时查处违法行为的；（三）利用职权收受、索取财物的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_ef99b9ac4dbb_35 : Rule := ⟨"无线电主管部门和其他有关主管部门在无线电监督管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反规定条件、程序批准使用频率，批准设置、使用无线电台（站）或者发放无线电台（站）执照的", ["未及时查处违法行为的", "利用职权收受、索取财物的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_ef99b9ac4dbb_35 (e : Evidence) :
    review check_ef99b9ac4dbb_35 e = .matched ↔ supported check_ef99b9ac4dbb_35 e :=
  matched_iff check_ef99b9ac4dbb_35 e
example : tests check_ef99b9ac4dbb_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第三十七条（节选）　从事机动车排气污染防治的有关主管部门及其工作人员，有下列行为之一的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）对擅自从事机动车排气污染定期检测，不予取缔或者不依法予以处理的；（二）不依照本条例规定对机动车排放检验机构、机动车维修机构进行监督管理，情节严重的；（三）对不符合规定的污染物排放标准的机动车核发安全技术检验合格标志，予以注册登记上牌，办理相关变更登记、转移登记手续的，或者不依法强制报废的；（四）违反规定要求机动车的所有人、驾驶人到其指定的机构接受机动车检测、检验、维修等服务的；（五）有其他不依法履行监督管理职责、滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_648788fd1c7e_37 : Rule := ⟨"从事机动车排气污染防治的有关主管部门及其工作人员，", "由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予处分", some "所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对擅自从事机动车排气污染定期检测，不予取缔或者不依法予以处理的", ["不依照本条例规定对机动车排放检验机构、机动车维修机构进行监督管理，情节严重的", "对不符合规定的污染物排放标准的机动车核发安全技术检验合格标志，予以注册登记上牌，办理相关变更登记、转移登记手续的，或者不依法强制报废的", "违反规定要求机动车的所有人、驾驶人到其指定的机构接受机动车检测、检验、维修等服务的", "有其他不依法履行监督管理职责、滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_648788fd1c7e_37 (e : Evidence) :
    review check_648788fd1c7e_37 e = .matched ↔ supported check_648788fd1c7e_37 e :=
  matched_iff check_648788fd1c7e_37 e
example : tests check_648788fd1c7e_37 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十六条（节选）　国家工作人员有下列情形之一的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职权包庇违法单位或者个人的；（二）负有查处责任而不履行职责，或者为违法行为人通风报信，帮助其逃避查处的；（三）对依法应当将违法行为人移交司法机关追究刑事责任而不移交或者对依法应当受理的移送案件不受理的；（四）对应当受理的投诉、举报案件不受理或者拖延的；（五）泄露举报人信息或者利用职权对举报人进行报复、陷害的；（六）利用职权干扰和妨碍查处工作的；（七）滥用职权，给公民、法人和其他组织的合法权益造成损害的。
列举行为处分核对
-/
def check_cc1bc7fc310f_66 : Rule := ⟨"国家工作人员", "由有关机关依法给予处分", some "有关机关", none, .discipline,
    "利用职权包庇违法单位或者个人的", ["负有查处责任而不履行职责，或者为违法行为人通风报信，帮助其逃避查处的", "对依法应当将违法行为人移交司法机关追究刑事责任而不移交或者对依法应当受理的移送案件不受理的", "对应当受理的投诉、举报案件不受理或者拖延的", "泄露举报人信息或者利用职权对举报人进行报复、陷害的", "利用职权干扰和妨碍查处工作的", "滥用职权，给公民、法人和其他组织的合法权益造成损害的"]⟩
theorem rule_cc1bc7fc310f_66 (e : Evidence) :
    review check_cc1bc7fc310f_66 e = .matched ↔ supported check_cc1bc7fc310f_66 e :=
  matched_iff check_cc1bc7fc310f_66 e
example : tests check_cc1bc7fc310f_66 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第三十八条（节选）　违反本条例规定，水行政主管部门或者其他有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到举报不予查处的；（三）未按照规定审查水土保持设施设计的；（四）在生产建设项目竣工验收时未同时验收水土保持设施，或者水土保持设施验收不合格仍通过生产建设项目竣工验收的；（五）未按规定对水土保持预防和治理情况进行监督检查的；（六）其他未依照本条例规定履行职责的。
列举行为处分核对
-/
def check_ffbf3ebc24fb_38 : Rule := ⟨"违反本条例规定，水行政主管部门或者其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到举报不予查处的", "未按照规定审查水土保持设施设计的", "在生产建设项目竣工验收时未同时验收水土保持设施，或者水土保持设施验收不合格仍通过生产建设项目竣工验收的", "未按规定对水土保持预防和治理情况进行监督检查的", "其他未依照本条例规定履行职责的"]⟩
theorem rule_ffbf3ebc24fb_38 (e : Evidence) :
    review check_ffbf3ebc24fb_38 e = .matched ↔ supported check_ffbf3ebc24fb_38 e :=
  matched_iff check_ffbf3ebc24fb_38 e
example : tests check_ffbf3ebc24fb_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十六条（节选）　违反本条例规定，县级以上人民政府测绘行政主管部门及其工作人员有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职务上的便利索取、收受他人财物或者谋取其他利益的；（二）办理审批事项或者查处违法行为中，滥用职权、玩忽职守的；（三）不依法履行监督管理职责，造成严重后果的。
列举行为处分核对
-/
def check_ba3a17fc959b_46 : Rule := ⟨"违反本条例规定，县级以上人民政府测绘行政主管部门及其工作人员", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "利用职务上的便利索取、收受他人财物或者谋取其他利益的", ["办理审批事项或者查处违法行为中，滥用职权、玩忽职守的", "不依法履行监督管理职责，造成严重后果的"]⟩
theorem rule_ba3a17fc959b_46 (e : Evidence) :
    review check_ba3a17fc959b_46 e = .matched ↔ supported check_ba3a17fc959b_46 e :=
  matched_iff check_ba3a17fc959b_46 e
example : tests check_ba3a17fc959b_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第六十九条（节选）　国家工作人员在社会保险基金监督工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_1f31acfacfe0_69 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在社会保险基金监督工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1f31acfacfe0_69 (e : Evidence) :
    review check_1f31acfacfe0_69 e = .matched ↔ supported check_1f31acfacfe0_69 e :=
  matched_iff check_1f31acfacfe0_69 e
example : tests check_1f31acfacfe0_69 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第五十六条（节选）　节能行政主管部门及其他有关部门的工作人员、节能监察机构的工作人员有下列行为之一的，给予处分；构成犯罪的，依法追究刑事责任：（一）不按规定使用节能专项资金的；（二）不按规定的权限实施行政处罚的；（三）在节能监督、检查工作中有其他不依法履行职责、滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_50409fafc431_56 : Rule := ⟨"节能行政主管部门及其他有关部门的工作人员、节能监察机构的工作人员", "给予处分", none, none, .discipline,
    "不按规定使用节能专项资金的", ["不按规定的权限实施行政处罚的", "在节能监督、检查工作中有其他不依法履行职责、滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_50409fafc431_56 (e : Evidence) :
    review check_50409fafc431_56 e = .matched ↔ supported check_50409fafc431_56 e :=
  matched_iff check_50409fafc431_56 e
example : tests check_50409fafc431_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第四十一条（节选）　行政执法监督部门及其工作人员在行政执法监督工作中滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_c63a87e21e80_41 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "行政执法监督部门及其工作人员在行政执法监督工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_c63a87e21e80_41 (e : Evidence) :
    review check_c63a87e21e80_41 e = .matched ↔ supported check_c63a87e21e80_41 e :=
  matched_iff check_c63a87e21e80_41 e
example : tests check_c63a87e21e80_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第六十条（节选）　违反本条例规定，交通运输主管部门和道路运输管理机构的工作人员有下列情形之一的，对直接负责的主管人员及其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定设立检查站拦截、检查正常行驶的道路运输车辆的；（二）未按规定如实报告较大以上道路运输事故情况的；（三）无正当理由对投诉举报未及时作出处理、答复的；（四）参与或者变相参与道路运输经营以及道路运输相关业务的；（五）发现违法行为不及时查处的；（六）违法扣留运输车辆、车辆营运证的；（七）索取、收受他人财物，或者谋取不正当利益的；（八）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_853061e5b1f4_60 : Rule := ⟨"违反本条例规定，交通运输主管部门和道路运输管理机构的工作人员", "对直接负责的主管人员及其他直接责任人员依法给予处分", none, some "直接负责的主管人员及其他直接责任人员", .discipline,
    "违反规定设立检查站拦截、检查正常行驶的道路运输车辆的", ["未按规定如实报告较大以上道路运输事故情况的", "无正当理由对投诉举报未及时作出处理、答复的", "参与或者变相参与道路运输经营以及道路运输相关业务的", "发现违法行为不及时查处的", "违法扣留运输车辆、车辆营运证的", "索取、收受他人财物，或者谋取不正当利益的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_853061e5b1f4_60 (e : Evidence) :
    review check_853061e5b1f4_60 e = .matched ↔ supported check_853061e5b1f4_60 e :=
  matched_iff check_853061e5b1f4_60 e
example : tests check_853061e5b1f4_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第六十二条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_f20e1015ece9_62 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f20e1015ece9_62 (e : Evidence) :
    review check_f20e1015ece9_62 e = .matched ↔ supported check_f20e1015ece9_62 e :=
  matched_iff check_f20e1015ece9_62 e
example : tests check_f20e1015ece9_62 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第七十二条（节选）　县级以上人民政府不履行食品安全监督管理的领导、组织、协调职责，导致本行政区域内出现重大食品安全事故、造成严重影响的，对政府的主要负责人和直接负责的主管人员依法给予处分。
履职行为处分核对
-/
def check_963e732d8d37_72 : Rule := ⟨"", "对政府的主要负责人和直接负责的主管人员依法给予处分", none, some "政府的主要负责人和直接负责的主管人员", .discipline,
    "县级以上人民政府不履行食品安全监督管理的领导、组织、协调职责，导致本行政区域内出现重大食品安全事故、造成严重影响的", []⟩
theorem rule_963e732d8d37_72 (e : Evidence) :
    review check_963e732d8d37_72 e = .matched ↔ supported check_963e732d8d37_72 e :=
  matched_iff check_963e732d8d37_72 e
example : tests check_963e732d8d37_72 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
