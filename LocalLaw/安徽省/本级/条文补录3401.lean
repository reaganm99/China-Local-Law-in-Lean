import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第五十条（节选）　从事专利管理工作的国家机关工作人员以及其他有关国家机关工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予行政处分。
履职行为行政处分核对
-/
def check_f5980266d9bc_50 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "从事专利管理工作的国家机关工作人员以及其他有关国家机关工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_f5980266d9bc_50 (e : Evidence) :
    review check_f5980266d9bc_50 e = .matched ↔ supported check_f5980266d9bc_50 e :=
  matched_iff check_f5980266d9bc_50 e
example : tests check_f5980266d9bc_50 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第四十二条（节选）　违反本条例规定，各级人民政府和有关部门及其工作人员，在传统村落保护传承利用工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_83b51928d353_42 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，各级人民政府和有关部门及其工作人员，在传统村落保护传承利用工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_83b51928d353_42 (e : Evidence) :
    review check_83b51928d353_42 e = .matched ↔ supported check_83b51928d353_42 e :=
  matched_iff check_83b51928d353_42 e
example : tests check_83b51928d353_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第六十二条（节选）　县级以上人民政府信息化主管部门和其他有关部门及其工作人员，在信息化工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）使用财政性资金建设的信息工程竣工验收，建设单位邀请信息化主管部门参加，信息化主管部门未参加的；（二）未履行信息资源的采集、维护、更新、管理职责的；（三）未建立信息安全等级保护、安全预警、风险评估制度的；（四）对社会公众的投诉举报未及时查处的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_37bd207a107a_62 : Rule := ⟨"县级以上人民政府信息化主管部门和其他有关部门及其工作人员，在信息化工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "使用财政性资金建设的信息工程竣工验收，建设单位邀请信息化主管部门参加，信息化主管部门未参加的", ["未履行信息资源的采集、维护、更新、管理职责的", "未建立信息安全等级保护、安全预警、风险评估制度的", "对社会公众的投诉举报未及时查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_37bd207a107a_62 (e : Evidence) :
    review check_37bd207a107a_62 e = .matched ↔ supported check_37bd207a107a_62 e :=
  matched_iff check_37bd207a107a_62 e
example : tests check_37bd207a107a_62 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十六条（节选）　有关机关及其工作人员违反本条例规定，在辅警管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_ef64308d471f_36 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关机关及其工作人员违反本条例规定，在辅警管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ef64308d471f_36 (e : Evidence) :
    review check_ef64308d471f_36 e = .matched ↔ supported check_ef64308d471f_36 e :=
  matched_iff check_ef64308d471f_36 e
example : tests check_ef64308d471f_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第三十条（节选）　有关行政机关、凌家滩遗址保护管理机构及其工作人员在凌家滩遗址保护工作中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未制止与凌家滩遗址保护无关的建设活动的；（二）未依照凌家滩遗址保护规划实施遗址保护的；（三）在遗址保护范围和建设控制地带内违规批准宅基地的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_a3468dc7078a_30 : Rule := ⟨"有关行政机关、凌家滩遗址保护管理机构及其工作人员在凌家滩遗址保护工作中，违反本条例规定，", "对直接负责的主管人员和其他责任人员依法给予行政处分", none, some "直接负责的主管人员和其他责任人员", .administrative,
    "未制止与凌家滩遗址保护无关的建设活动的", ["未依照凌家滩遗址保护规划实施遗址保护的", "在遗址保护范围和建设控制地带内违规批准宅基地的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_a3468dc7078a_30 (e : Evidence) :
    review check_a3468dc7078a_30 e = .matched ↔ supported check_a3468dc7078a_30 e :=
  matched_iff check_a3468dc7078a_30 e
example : tests check_a3468dc7078a_30 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第二十三条（节选）　行政机关、工商联及其工作人员未履行监督管理职责，或者玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_9a2f85d84462_23 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "行政机关、工商联及其工作人员未履行监督管理职责，或者玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_9a2f85d84462_23 (e : Evidence) :
    review check_9a2f85d84462_23 e = .matched ↔ supported check_9a2f85d84462_23 e :=
  matched_iff check_9a2f85d84462_23 e
example : tests check_9a2f85d84462_23 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二十三条（节选）　县级以上人民政府及其地方志工作机构、承担地方志编纂任务的单位及其工作人员不履行本条例规定的职责，致使地方志出现严重质量问题的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_bb83bd2a6dde_23 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "县级以上人民政府及其地方志工作机构、承担地方志编纂任务的单位及其工作人员不履行本条例规定的职责，致使地方志出现严重质量问题的", []⟩
theorem rule_bb83bd2a6dde_23 (e : Evidence) :
    review check_bb83bd2a6dde_23 e = .matched ↔ supported check_bb83bd2a6dde_23 e :=
  matched_iff check_bb83bd2a6dde_23 e
example : tests check_bb83bd2a6dde_23 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第五十九条（节选）　违反本条例规定，地方金融监督管理等有关部门及其工作人员在地方金融监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_1397b993d278_59 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，地方金融监督管理等有关部门及其工作人员在地方金融监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1397b993d278_59 (e : Evidence) :
    review check_1397b993d278_59 e = .matched ↔ supported check_1397b993d278_59 e :=
  matched_iff check_1397b993d278_59 e
example : tests check_1397b993d278_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第四十八条（节选）　市容环境卫生行政执法人员有下列情形之一的，由所在单位或者上级主管机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）对违反城市市容和环境卫生管理规定的行为，不依法进行调查处理的；（二）违法批准或者同意城市市容和环境卫生管理事项的；（三）违法实施行政处罚，或者以行政处罚代替纠正违法行为的；（四）在城市市容和环境卫生管理中违反规定收取费用或者侵占、私分财物的；（五）违反行政执法的有关规定，造成恶劣影响的；（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_1c86b9f9bc44_48 : Rule := ⟨"市容环境卫生行政执法人员", "由所在单位或者上级主管机关给予行政处分", some "所在单位或者上级主管机关", none, .administrative,
    "对违反城市市容和环境卫生管理规定的行为，不依法进行调查处理的", ["违法批准或者同意城市市容和环境卫生管理事项的", "违法实施行政处罚，或者以行政处罚代替纠正违法行为的", "在城市市容和环境卫生管理中违反规定收取费用或者侵占、私分财物的", "违反行政执法的有关规定，造成恶劣影响的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_1c86b9f9bc44_48 (e : Evidence) :
    review check_1c86b9f9bc44_48 e = .matched ↔ supported check_1c86b9f9bc44_48 e :=
  matched_iff check_1c86b9f9bc44_48 e
example : tests check_1c86b9f9bc44_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第三十条（节选）　基本农田保护管理工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级机关给予行政处分；
履职行为行政处分核对
-/
def check_65c0a827f5db_30 : Rule := ⟨"", "由其所在单位或者上级机关给予行政处分", some "其所在单位或者上级机关", none, .administrative,
    "基本农田保护管理工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_65c0a827f5db_30 (e : Evidence) :
    review check_65c0a827f5db_30 e = .matched ↔ supported check_65c0a827f5db_30 e :=
  matched_iff check_65c0a827f5db_30 e
example : tests check_65c0a827f5db_30 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第四十七条（节选）　县级以上人民政府人民防空主管部门、其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他责任人员依法给予处分：（一）违反规定批准免建防空地下室的；（二）违反规定批准减少应建的防空地下室面积或者批准减免人民防空工程易地建设费的；（三）未按照规定易地修建防空地下室的；（四）收取人民防空工程易地建设费但未易地修建人民防空工程的；（五）挤占、截留、挪用人民防空经费的；（六）未履行监管职责，放松人民防空国有资产管理，造成严重后果的;（七）造成人民防空国有资产流失不反映、不报告、不采取相应管理措施的；（八）隐瞒人民防空工程安全隐患的；（九）对违反人民防空法律、法规行为未查处的。
列举行为处分核对
-/
def check_13a30ea78c84_47 : Rule := ⟨"县级以上人民政府人民防空主管部门、其他有关部门及其工作人员", "对直接负责的主管人员和其他责任人员依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "违反规定批准免建防空地下室的", ["违反规定批准减少应建的防空地下室面积或者批准减免人民防空工程易地建设费的", "未按照规定易地修建防空地下室的", "收取人民防空工程易地建设费但未易地修建人民防空工程的", "挤占、截留、挪用人民防空经费的", "未履行监管职责，放松人民防空国有资产管理，造成严重后果的", "造成人民防空国有资产流失不反映、不报告、不采取相应管理措施的", "隐瞒人民防空工程安全隐患的", "对违反人民防空法律、法规行为未查处的"]⟩
theorem rule_13a30ea78c84_47 (e : Evidence) :
    review check_13a30ea78c84_47 e = .matched ↔ supported check_13a30ea78c84_47 e :=
  matched_iff check_13a30ea78c84_47 e
example : tests check_13a30ea78c84_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第四十二条（节选）　县级以上人民政府标准化主管部门和有关部门及其工作人员在标准化工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_bf4738d333a2_42 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府标准化主管部门和有关部门及其工作人员在标准化工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_bf4738d333a2_42 (e : Evidence) :
    review check_bf4738d333a2_42 e = .matched ↔ supported check_bf4738d333a2_42 e :=
  matched_iff check_bf4738d333a2_42 e
example : tests check_bf4738d333a2_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第三十三条（节选）　违反本办法规定，县级以上人民政府水行政主管部门或者其他有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到举报不予查处的；（三）擅自减收、免收水土保持补偿费或者截留、转移、挪用资金，随意调整预算的；（四）在国家级水土流失重点预防区、城市规划区范围内，批准新建破坏植被、损坏地貌等可能造成水土流失的露天采矿生产建设项目的；（五）其他不依法履行职责的情形。
列举行为处分核对
-/
def check_7613982e552a_33 : Rule := ⟨"违反本办法规定，县级以上人民政府水行政主管部门或者其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到举报不予查处的", "擅自减收、免收水土保持补偿费或者截留、转移、挪用资金，随意调整预算的", "在国家级水土流失重点预防区、城市规划区范围内，批准新建破坏植被、损坏地貌等可能造成水土流失的露天采矿生产建设项目的", "其他不依法履行职责的情形"]⟩
theorem rule_7613982e552a_33 (e : Evidence) :
    review check_7613982e552a_33 e = .matched ↔ supported check_7613982e552a_33 e :=
  matched_iff check_7613982e552a_33 e
example : tests check_7613982e552a_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二十八条（节选）　县级以上人民政府、有关部门及其工作人员在湿地保护工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_cfc8f1578083_28 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府、有关部门及其工作人员在湿地保护工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_cfc8f1578083_28 (e : Evidence) :
    review check_cfc8f1578083_28 e = .matched ↔ supported check_cfc8f1578083_28 e :=
  matched_iff check_cfc8f1578083_28 e
example : tests check_cfc8f1578083_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第三十三条（节选）　违反本办法规定，县级以上人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_6af9ac4b316a_33 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本办法规定，县级以上人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_6af9ac4b316a_33 (e : Evidence) :
    review check_6af9ac4b316a_33 e = .matched ↔ supported check_6af9ac4b316a_33 e :=
  matched_iff check_6af9ac4b316a_33 e
example : tests check_6af9ac4b316a_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十九条（节选）　县级以上人民政府交通运输主管部门和其他有关部门不依法履行航道规划、建设、养护、保护职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b3248b2e4633_29 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府交通运输主管部门和其他有关部门不依法履行航道规划、建设、养护、保护职责的", []⟩
theorem rule_b3248b2e4633_29 (e : Evidence) :
    review check_b3248b2e4633_29 e = .matched ↔ supported check_b3248b2e4633_29 e :=
  matched_iff check_b3248b2e4633_29 e
example : tests check_b3248b2e4633_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第四十六条（节选）　市政设施主管部门、其他负有监督职责的部门及其工作人员，在履行市政设施管理职责中滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_e721475e534e_46 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "市政设施主管部门、其他负有监督职责的部门及其工作人员，在履行市政设施管理职责中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e721475e534e_46 (e : Evidence) :
    review check_e721475e534e_46 e = .matched ↔ supported check_e721475e534e_46 e :=
  matched_iff check_e721475e534e_46 e
example : tests check_e721475e534e_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第三十三条（节选）　建设主管部门、工程造价管理机构及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的个人颁发注册证书的；（二）对投诉、举报不依法受理的；（三）发现违法行为不依法查处的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_49976b2cb930_33 : Rule := ⟨"建设主管部门、工程造价管理机构及其工作人员", "依法给予处分", none, none, .discipline,
    "对不符合条件的个人颁发注册证书的", ["对投诉、举报不依法受理的", "发现违法行为不依法查处的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_49976b2cb930_33 (e : Evidence) :
    review check_49976b2cb930_33 e = .matched ↔ supported check_49976b2cb930_33 e :=
  matched_iff check_49976b2cb930_33 e
example : tests check_49976b2cb930_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第三十四条（节选）　违反本条例第二十七条规定，拒不执行上一级人民政府对水事纠纷的裁决，或者在水事纠纷解决前单方面改变水的现状的，对负有责任的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_38276d6bed22_34 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违反本条例第二十七条规定，拒不执行上一级人民政府对水事纠纷的裁决，或者在水事纠纷解决前单方面改变水的现状的", []⟩
theorem rule_38276d6bed22_34 (e : Evidence) :
    review check_38276d6bed22_34 e = .matched ↔ supported check_38276d6bed22_34 e :=
  matched_iff check_38276d6bed22_34 e
example : tests check_38276d6bed22_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第四十二条（节选）　国家机关工作人员在拥军优属工作中滥用职权、玩忽职守、徇私舞弊的，由有关部门依法给予处分。
履职行为处分核对
-/
def check_95cb8e645411_42 : Rule := ⟨"", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "国家机关工作人员在拥军优属工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_95cb8e645411_42 (e : Evidence) :
    review check_95cb8e645411_42 e = .matched ↔ supported check_95cb8e645411_42 e :=
  matched_iff check_95cb8e645411_42 e
example : tests check_95cb8e645411_42 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第四十七条（节选）　林业行政主管部门和森林公园管理机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依照本条例规定实施行政许可的；（二）发现违法行为不查处的；（三）违法实施行政处罚或者作出其他行政处理决定的；（四）其他徇私舞弊、滥用职权、玩忽职守行为的。
列举行为行政处分核对
-/
def check_e7ee7db05ead_47 : Rule := ⟨"林业行政主管部门和森林公园管理机构及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "不依照本条例规定实施行政许可的", ["发现违法行为不查处的", "违法实施行政处罚或者作出其他行政处理决定的", "其他徇私舞弊、滥用职权、玩忽职守行为的"]⟩
theorem rule_e7ee7db05ead_47 (e : Evidence) :
    review check_e7ee7db05ead_47 e = .matched ↔ supported check_e7ee7db05ead_47 e :=
  matched_iff check_e7ee7db05ead_47 e
example : tests check_e7ee7db05ead_47 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第三十五条（节选）　气象主管机构及其所属气象台站的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）因玩忽职守，导致漏报、错报重大灾害性天气预报、警报和气象灾害预警信号的；（二）出具虚假气候可行性论证报告的；（三）未按照应急预案的规定履行职责的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_bbd810c42320_35 : Rule := ⟨"气象主管机构及其所属气象台站的工作人员", "依法给予处分", none, none, .discipline,
    "因玩忽职守，导致漏报、错报重大灾害性天气预报、警报和气象灾害预警信号的", ["出具虚假气候可行性论证报告的", "未按照应急预案的规定履行职责的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_bbd810c42320_35 (e : Evidence) :
    review check_bbd810c42320_35 e = .matched ↔ supported check_bbd810c42320_35 e :=
  matched_iff check_bbd810c42320_35 e
example : tests check_bbd810c42320_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百一十条（节选）　违反本条例规定，县级以上人民政府物业管理主管部门、街道办事处（乡镇人民政府）或者其他有关行政主管部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法干预业主依法成立业主大会和业主委员会的；（二）未按照本条例规定组织召开业主大会会议的；（三）未履行综合查验职责的；（四）违反物业管理投诉处理规定的；（五）发现违法行为或者接到违法行为报告不及时作出处理的；（六）其他滥用职权、徇私舞弊、玩忽职守行为的。
列举行为处分核对
-/
def check_4e5abe519af4_110 : Rule := ⟨"违反本条例规定，县级以上人民政府物业管理主管部门、街道办事处（乡镇人民政府）或者其他有关行政主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违法干预业主依法成立业主大会和业主委员会的", ["未按照本条例规定组织召开业主大会会议的", "未履行综合查验职责的", "违反物业管理投诉处理规定的", "发现违法行为或者接到违法行为报告不及时作出处理的", "其他滥用职权、徇私舞弊、玩忽职守行为的"]⟩
theorem rule_4e5abe519af4_110 (e : Evidence) :
    review check_4e5abe519af4_110 e = .matched ↔ supported check_4e5abe519af4_110 e :=
  matched_iff check_4e5abe519af4_110 e
example : tests check_4e5abe519af4_110 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第四十五条（节选）　电力行政主管部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定的条件、程序实施批准行为的；（二）对危害电力设施和窃电行为，不依法查处的；（三）从电力设施和电能保护监督管理工作中谋取非法利益的；（四）对供电企业违反本条例行为不依法查处的；（五）违反监督管理职责的其他行为。
列举行为行政处分核对
-/
def check_d623e5a040e0_45 : Rule := ⟨"电力行政主管部门和其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反规定的条件、程序实施批准行为的", ["对危害电力设施和窃电行为，不依法查处的", "从电力设施和电能保护监督管理工作中谋取非法利益的", "对供电企业违反本条例行为不依法查处的", "违反监督管理职责的其他行为"]⟩
theorem rule_d623e5a040e0_45 (e : Evidence) :
    review check_d623e5a040e0_45 e = .matched ↔ supported check_d623e5a040e0_45 e :=
  matched_iff check_d623e5a040e0_45 e
example : tests check_d623e5a040e0_45 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十六条（节选）　地质矿产主管部门工作人员和其他有关国家机关工作人员在矿产资源勘查、开采管理工作中，以权谋私、徇私舞弊、滥用职权或者玩忽职守，未按规定时间办理有关勘查和采矿登记手续，或者违反规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法勘查、开采矿产资源行为不予制止、处罚的，给予行政处分。
履职行为行政处分核对
-/
def check_a5e857bb1b65_46 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "地质矿产主管部门工作人员和其他有关国家机关工作人员在矿产资源勘查、开采管理工作中，以权谋私、徇私舞弊、滥用职权或者玩忽职守，未按规定时间办理有关勘查和采矿登记手续，或者违反规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，或者对违法勘查、开采矿产资源行为不予制止、处罚的", []⟩
theorem rule_a5e857bb1b65_46 (e : Evidence) :
    review check_a5e857bb1b65_46 e = .matched ↔ supported check_a5e857bb1b65_46 e :=
  matched_iff check_a5e857bb1b65_46 e
example : tests check_a5e857bb1b65_46 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第五十条（节选）　红色资源管理部门、相关单位及其工作人员违反本条例规定，未依法履行红色资源管理职责的，由监察机关、公职人员任免机关或者单位依法给予处分。
履职行为处分核对
-/
def check_e62c607305a7_50 : Rule := ⟨"", "由监察机关、公职人员任免机关或者单位依法给予处分", some "监察机关、公职人员任免机关或者单位", none, .discipline,
    "红色资源管理部门、相关单位及其工作人员违反本条例规定，未依法履行红色资源管理职责的", []⟩
theorem rule_e62c607305a7_50 (e : Evidence) :
    review check_e62c607305a7_50 e = .matched ↔ supported check_e62c607305a7_50 e :=
  matched_iff check_e62c607305a7_50 e
example : tests check_e62c607305a7_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第二十八条（节选）　各级人民政府和有关部门及其工作人员，在自建房屋安全管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_79468768a60d_28 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府和有关部门及其工作人员，在自建房屋安全管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_79468768a60d_28 (e : Evidence) :
    review check_79468768a60d_28 e = .matched ↔ supported check_79468768a60d_28 e :=
  matched_iff check_79468768a60d_28 e
example : tests check_79468768a60d_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第四十八条（节选）　县级以上人民政府水行政主管部门和有关部门及其工作人员在节约用水管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未编制或者履行节约用水专业规划、行业用水定额、以及年度用水计划的；（二）未按照规定审批取水申请的；（三）未按照规定征收水资源费的；（四）未依法履行节约用水监管职责的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_bbd6fd231906_48 : Rule := ⟨"县级以上人民政府水行政主管部门和有关部门及其工作人员在节约用水管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未编制或者履行节约用水专业规划、行业用水定额、以及年度用水计划的", ["未按照规定审批取水申请的", "未按照规定征收水资源费的", "未依法履行节约用水监管职责的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_bbd6fd231906_48 (e : Evidence) :
    review check_bbd6fd231906_48 e = .matched ↔ supported check_bbd6fd231906_48 e :=
  matched_iff check_bbd6fd231906_48 e
example : tests check_bbd6fd231906_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第六十九条（节选）　违反本条例规定，交通运输主管部门及其他有关部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依照法定的条件、程序和期限实施行政许可的；（二）参与或者变相参与道路运输经营以及道路运输相关业务的；（三）发现违法行为不及时查处的；（四）违反规定拦截、检查正常行驶的道路运输车辆的；（五）违法扣留车辆、车辆营运证的；（六）索取、收受他人财物或者谋取其他利益的；（七）发现相关犯罪线索不移送的；（八）其他违法行为。
列举行为处分核对
-/
def check_36842c2a0965_69 : Rule := ⟨"违反本条例规定，交通运输主管部门及其他有关部门的工作人员", "依法给予处分", none, none, .discipline,
    "不依照法定的条件、程序和期限实施行政许可的", ["参与或者变相参与道路运输经营以及道路运输相关业务的", "发现违法行为不及时查处的", "违反规定拦截、检查正常行驶的道路运输车辆的", "违法扣留车辆、车辆营运证的", "索取、收受他人财物或者谋取其他利益的", "发现相关犯罪线索不移送的", "其他违法行为"]⟩
theorem rule_36842c2a0965_69 (e : Evidence) :
    review check_36842c2a0965_69 e = .matched ↔ supported check_36842c2a0965_69 e :=
  matched_iff check_36842c2a0965_69 e
example : tests check_36842c2a0965_69 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第五十八条（节选）　负有船舶污染防治监管职责的管理部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a0207cd7bf41_58 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "负有船舶污染防治监管职责的管理部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a0207cd7bf41_58 (e : Evidence) :
    review check_a0207cd7bf41_58 e = .matched ↔ supported check_a0207cd7bf41_58 e :=
  matched_iff check_a0207cd7bf41_58 e
example : tests check_a0207cd7bf41_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第五十条（节选）　县级以上人民政府劳动行政部门工作人员在审查集体合同或者协调处理集体合同争议过程中，滥用职权、玩忽职守的，由其所在单位或者主管机关给予行政处分。
履职行为行政处分核对
-/
def check_cd8f31594cfb_50 : Rule := ⟨"", "由其所在单位或者主管机关给予行政处分", some "其所在单位或者主管机关", none, .administrative,
    "县级以上人民政府劳动行政部门工作人员在审查集体合同或者协调处理集体合同争议过程中，滥用职权、玩忽职守的", []⟩
theorem rule_cd8f31594cfb_50 (e : Evidence) :
    review check_cd8f31594cfb_50 e = .matched ↔ supported check_cd8f31594cfb_50 e :=
  matched_iff check_cd8f31594cfb_50 e
example : tests check_cd8f31594cfb_50 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四十三条（节选）　县级以上人民政府文化主管部门、其他有关部门及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护管理职责的；（二）在代表性项目和传承人的评审认定过程中徇私舞弊的；（三）未对濒危的非物质文化遗产及时采取抢救性保护措施的；（四）截留、挪用、挤占非物质文化遗产保护经费的。
列举行为处分核对
-/
def check_68013b865e6c_43 : Rule := ⟨"县级以上人民政府文化主管部门、其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护管理职责的", ["在代表性项目和传承人的评审认定过程中徇私舞弊的", "未对濒危的非物质文化遗产及时采取抢救性保护措施的", "截留、挪用、挤占非物质文化遗产保护经费的"]⟩
theorem rule_68013b865e6c_43 (e : Evidence) :
    review check_68013b865e6c_43 e = .matched ↔ supported check_68013b865e6c_43 e :=
  matched_iff check_68013b865e6c_43 e
example : tests check_68013b865e6c_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第三十一条（节选）　县级以上人民政府及其相关部门未依法履行预防接种工作职责的，对直接负责的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_03ed492b3fcc_31 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府及其相关部门未依法履行预防接种工作职责的", []⟩
theorem rule_03ed492b3fcc_31 (e : Evidence) :
    review check_03ed492b3fcc_31 e = .matched ↔ supported check_03ed492b3fcc_31 e :=
  matched_iff check_03ed492b3fcc_31 e
example : tests check_03ed492b3fcc_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
