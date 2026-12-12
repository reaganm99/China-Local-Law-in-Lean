import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第四十三条（节选）　管理专利工作的部门的工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职务便利，索取、收受他人财物的；（二）查封扣押不当，给当事人合法权益造成损失的；（三）包庇、放纵假冒专利的单位或者个人，或者通风报信帮助其逃避查处的；（四）在专利申请公布或者公告之前泄露发明创造内容的；（五）其他不依法履行职责的情形。
列举行为处分核对
-/
def check_cb3d125c8f0f_43 : Rule := ⟨"管理专利工作的部门的工作人员", "依法给予处分", none, none, .discipline,
    "利用职务便利，索取、收受他人财物的", ["查封扣押不当，给当事人合法权益造成损失的", "包庇、放纵假冒专利的单位或者个人，或者通风报信帮助其逃避查处的", "在专利申请公布或者公告之前泄露发明创造内容的", "其他不依法履行职责的情形"]⟩
theorem rule_cb3d125c8f0f_43 (e : Evidence) :
    review check_cb3d125c8f0f_43 e = .matched ↔ supported check_cb3d125c8f0f_43 e :=
  matched_iff check_cb3d125c8f0f_43 e
example : tests check_cb3d125c8f0f_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第五十八条（节选）　县级以上地方人民政府人力资源社会保障行政部门和其他有关部门工作人员违反本条例规定，在人力资源市场管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_863a85107256_58 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上地方人民政府人力资源社会保障行政部门和其他有关部门工作人员违反本条例规定，在人力资源市场管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_863a85107256_58 (e : Evidence) :
    review check_863a85107256_58 e = .matched ↔ supported check_863a85107256_58 e :=
  matched_iff check_863a85107256_58 e
example : tests check_863a85107256_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第四十一条（节选）　国家机关工作人员有下列行为之一的，由其主管机关或者监察机关对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定批准免建、少建、缓建防空地下室或者降低防空地下室防护等级的；（二）违反规定批准免交、减交或者缓交防空地下室易地建设费的；（三）违反规定排除、限制具备相应等级资质的设计、施工、监理和防护设备生产单位参加投标的；（四）改变防空地下室易地建设费用途或者挪用人民防空经费的；（五）违反规定出具或者不及时出具认可文件的；（六）未经防空地下室设计审核核发建设工程规划许可证的；（七）未经人民防空主管部门出具认可文件接受竣工备案的；（八）违反规定影响人民防空主管部门依法履行行政审批职责的；（九）其他违反人民防空法律、法规规定的。
列举行为行政处分核对
-/
def check_2dcc2e042df1_41 : Rule := ⟨"国家机关工作人员", "由其主管机关或者监察机关对主要负责人、直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其主管机关或者监察机关", some "主要负责人、直接负责的主管人员和其他直接责任人员", .administrative,
    "违反规定批准免建、少建、缓建防空地下室或者降低防空地下室防护等级的", ["违反规定批准免交、减交或者缓交防空地下室易地建设费的", "违反规定排除、限制具备相应等级资质的设计、施工、监理和防护设备生产单位参加投标的", "改变防空地下室易地建设费用途或者挪用人民防空经费的", "违反规定出具或者不及时出具认可文件的", "未经防空地下室设计审核核发建设工程规划许可证的", "未经人民防空主管部门出具认可文件接受竣工备案的", "违反规定影响人民防空主管部门依法履行行政审批职责的", "其他违反人民防空法律、法规规定的"]⟩
theorem rule_2dcc2e042df1_41 (e : Evidence) :
    review check_2dcc2e042df1_41 e = .matched ↔ supported check_2dcc2e042df1_41 e :=
  matched_iff check_2dcc2e042df1_41 e
example : tests check_2dcc2e042df1_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第四十三条（节选）　违反本条例规定，依法负有传统风貌建筑保护职责的工作人员不履行监督管理职责，发现违法行为不查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的，依法给予处分。
履职行为处分核对
-/
def check_541ff0189d65_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，依法负有传统风貌建筑保护职责的工作人员不履行监督管理职责，发现违法行为不查处或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_541ff0189d65_43 (e : Evidence) :
    review check_541ff0189d65_43 e = .matched ↔ supported check_541ff0189d65_43 e :=
  matched_iff check_541ff0189d65_43 e
example : tests check_541ff0189d65_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十四条（节选）　县级以上地方人民政府散装水泥行政主管部门及散装水泥管理机构和有关行政主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行监督管理职责的；（二）限定或者变相限定行政管理相对人购买、使用其指定的水泥和水泥制品的；（三）未按本条例第十二条规定及时办理通行手续的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_c40d9fef15ef_24 : Rule := ⟨"县级以上地方人民政府散装水泥行政主管部门及散装水泥管理机构和有关行政主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行监督管理职责的", ["限定或者变相限定行政管理相对人购买、使用其指定的水泥和水泥制品的", "未按本条例第十二条规定及时办理通行手续的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_c40d9fef15ef_24 (e : Evidence) :
    review check_c40d9fef15ef_24 e = .matched ↔ supported check_c40d9fef15ef_24 e :=
  matched_iff check_c40d9fef15ef_24 e
example : tests check_c40d9fef15ef_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第五十条（节选）　国家机关工作人员在科技成果转化活动中不履行法定职责，有下列行为之一的，由任免机关或者监察机关对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）阻碍、干扰科技成果转化活动，造成严重后果的；（二）泄露国家秘密、他人商业秘密或者侵犯知识产权的；（三）截留、挪用、贪污科技成果转化资金的；（四）包庇他人骗取科技成果转化奖励资金的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_36b1793e431f_50 : Rule := ⟨"国家机关工作人员在科技成果转化活动中不履行法定职责，", "由任免机关或者监察机关对直接负责的主管人员和直接责任人员依法给予处分", some "任免机关或者监察机关", some "直接负责的主管人员和直接责任人员", .discipline,
    "阻碍、干扰科技成果转化活动，造成严重后果的", ["泄露国家秘密、他人商业秘密或者侵犯知识产权的", "截留、挪用、贪污科技成果转化资金的", "包庇他人骗取科技成果转化奖励资金的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_36b1793e431f_50 (e : Evidence) :
    review check_36b1793e431f_50 e = .matched ↔ supported check_36b1793e431f_50 e :=
  matched_iff check_36b1793e431f_50 e
example : tests check_36b1793e431f_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第二十六条（节选）　国家工作人员在调处土地权属争议中，玩忽职守、徇私舞弊、索贿受贿、敲诈勒索的，由有关部门给予行政处分；
履职行为行政处分核对
-/
def check_e799d3fb3980_26 : Rule := ⟨"", "由有关部门给予行政处分", some "有关部门", none, .administrative,
    "国家工作人员在调处土地权属争议中，玩忽职守、徇私舞弊、索贿受贿、敲诈勒索的", []⟩
theorem rule_e799d3fb3980_26 (e : Evidence) :
    review check_e799d3fb3980_26 e = .matched ↔ supported check_e799d3fb3980_26 e :=
  matched_iff check_e799d3fb3980_26 e
example : tests check_e799d3fb3980_26 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第八十一条（节选）　地方各级人民政府、生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_451fcd34a361_81 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "地方各级人民政府、生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_451fcd34a361_81 (e : Evidence) :
    review check_451fcd34a361_81 e = .matched ↔ supported check_451fcd34a361_81 e :=
  matched_iff check_451fcd34a361_81 e
example : tests check_451fcd34a361_81 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第三十六条（节选）　社会保障主管部门、主管地方税务机关、失业保险经办机构和其他有关部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分:（一）不为符合享受失业保险待遇条件的失业人员办理失业登记和求职登记手续的；（二）未按规定为符合享受失业保险待遇条件的人员发放失业保险金或者生活补助费的；（三）未按规定为职工或者失业人员办理失业保险转迁手续，或者违反规定程序办理的；（四）未按规定出具缴费凭证，或者提供单位缴费数额和参保职工名单的；（五）未按规定履行失业保险费用征收和失业保险待遇发放等监督管理职责，或者发现违法行为不予查处的。
列举行为处分核对
-/
def check_0bf2f3cfdc27_36 : Rule := ⟨"社会保障主管部门、主管地方税务机关、失业保险经办机构和其他有关部门的工作人员违反本条例规定，", "由其所在单位或者有关主管部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者有关主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不为符合享受失业保险待遇条件的失业人员办理失业登记和求职登记手续的", ["未按规定为符合享受失业保险待遇条件的人员发放失业保险金或者生活补助费的", "未按规定为职工或者失业人员办理失业保险转迁手续，或者违反规定程序办理的", "未按规定出具缴费凭证，或者提供单位缴费数额和参保职工名单的", "未按规定履行失业保险费用征收和失业保险待遇发放等监督管理职责，或者发现违法行为不予查处的"]⟩
theorem rule_0bf2f3cfdc27_36 (e : Evidence) :
    review check_0bf2f3cfdc27_36 e = .matched ↔ supported check_0bf2f3cfdc27_36 e :=
  matched_iff check_0bf2f3cfdc27_36 e
example : tests check_0bf2f3cfdc27_36 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第六十五条（节选）　违反本条例规定，地方人民政府有关部门及其工作人员不履行相关职责或者滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_50df47bf24e8_65 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，地方人民政府有关部门及其工作人员不履行相关职责或者滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_50df47bf24e8_65 (e : Evidence) :
    review check_50df47bf24e8_65 e = .matched ↔ supported check_50df47bf24e8_65 e :=
  matched_iff check_50df47bf24e8_65 e
example : tests check_50df47bf24e8_65 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第六十八条（节选）　地方各级人民政府、生态环境主管部门及其派出机构和其他负有水环境保护监督管理职责的部门及其工作人员在水污染防治工作中，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b68f96ee18c7_68 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "地方各级人民政府、生态环境主管部门及其派出机构和其他负有水环境保护监督管理职责的部门及其工作人员在水污染防治工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b68f96ee18c7_68 (e : Evidence) :
    review check_b68f96ee18c7_68 e = .matched ↔ supported check_b68f96ee18c7_68 e :=
  matched_iff check_b68f96ee18c7_68 e
example : tests check_b68f96ee18c7_68 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第四十六条（节选）　县级以上地方人民政府以及履行河道管理职责的部门及其工作人员有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实施行政许可；（二）未依法履行监督管理职责，造成严重后果；（三）其他玩忽职守、徇私舞弊、滥用职权的行为。
列举行为处分核对
-/
def check_798fa7fb70fa_46 : Rule := ⟨"县级以上地方人民政府以及履行河道管理职责的部门及其工作人员", "由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有关机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法实施行政许可", ["未依法履行监督管理职责，造成严重后果", "其他玩忽职守、徇私舞弊、滥用职权的行为"]⟩
theorem rule_798fa7fb70fa_46 (e : Evidence) :
    review check_798fa7fb70fa_46 e = .matched ↔ supported check_798fa7fb70fa_46 e :=
  matched_iff check_798fa7fb70fa_46 e
example : tests check_798fa7fb70fa_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十四条（节选）　县级以上地方人民政府有关部门、高速公路经营者及其工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合国家机动车安全技术标准的货物运输车辆予以注册登记、核发检验合格标志的；（二）对不符合国家机动车安全技术标准和道路运输车辆技术管理规定的货物运输车辆核发车辆营运证的；（三）固定站点检测与流动检测违反规定放行超限超载货物运输车辆或者未责令货物承运人消除违法行为的；（四）违法放行无合法有效证件的货物运输车辆的；（五）违反规定放行超限超载车辆进入高速公路的；（六）接到货物运输车辆超限超载违法行为的实名举报，未组织核查并依法处理的；（七）对有关部门抄告的信息未依法查处的；（八）未按照规定共享治超信息的；（九）索取、收受他人财物或者谋取利益的；（十）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_a068e8f87dec_44 : Rule := ⟨"县级以上地方人民政府有关部门、高速公路经营者及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对不符合国家机动车安全技术标准的货物运输车辆予以注册登记、核发检验合格标志的", ["对不符合国家机动车安全技术标准和道路运输车辆技术管理规定的货物运输车辆核发车辆营运证的", "固定站点检测与流动检测违反规定放行超限超载货物运输车辆或者未责令货物承运人消除违法行为的", "违法放行无合法有效证件的货物运输车辆的", "违反规定放行超限超载车辆进入高速公路的", "接到货物运输车辆超限超载违法行为的实名举报，未组织核查并依法处理的", "对有关部门抄告的信息未依法查处的", "未按照规定共享治超信息的", "索取、收受他人财物或者谋取利益的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_a068e8f87dec_44 (e : Evidence) :
    review check_a068e8f87dec_44 e = .matched ↔ supported check_a068e8f87dec_44 e :=
  matched_iff check_a068e8f87dec_44 e
example : tests check_a068e8f87dec_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十六条（节选）　县级以上地方人民政府及其海洋行政主管部门或者海洋监察机构，以及其他有关部门，在海域使用监督管理工作中，有下列情形之一的，由其上级行政主管部门或者监察机关对实施违法行为单位的主要负责人、直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自改变海洋功能区划规定的海域功能的；（二）违反本条例的规定擅自颁发不动产权属证书的；（三）未按照本条例规定的期限作出核准或者审批决定的；（四）发现违法行为不予查处的；（五）不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的；（六）玩忽职守、滥用职权、徇私舞弊以及其他违法行为。
列举行为行政处分核对
-/
def check_5d90097a694d_36 : Rule := ⟨"县级以上地方人民政府及其海洋行政主管部门或者海洋监察机构，以及其他有关部门，在海域使用监督管理工作中，", "由其上级行政主管部门或者监察机关对实施违法行为单位的主要负责人、直接负责的主管人员和其他直接责任人员，依法给予行政处分", some "其上级行政主管部门或者监察机关", some "实施违法行为单位的主要负责人、直接负责的主管人员和其他直接责任人员", .administrative,
    "擅自改变海洋功能区划规定的海域功能的", ["违反本条例的规定擅自颁发不动产权属证书的", "未按照本条例规定的期限作出核准或者审批决定的", "发现违法行为不予查处的", "不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的", "玩忽职守、滥用职权、徇私舞弊以及其他违法行为"]⟩
theorem rule_5d90097a694d_36 (e : Evidence) :
    review check_5d90097a694d_36 e = .matched ↔ supported check_5d90097a694d_36 e :=
  matched_iff check_5d90097a694d_36 e
example : tests check_5d90097a694d_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第四十条（节选）　县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处及相关工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_34bc449f8e32_40 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上地方人民政府及其有关部门、乡（镇）人民政府、街道办事处及相关工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_34bc449f8e32_40 (e : Evidence) :
    review check_34bc449f8e32_40 e = .matched ↔ supported check_34bc449f8e32_40 e :=
  matched_iff check_34bc449f8e32_40 e
example : tests check_34bc449f8e32_40 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第六十八条（节选）　地方各级人民政府，省、设区的市人民政府生态环境主管部门及其派出机构，其他负有生态环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
履职行为处分核对
-/
def check_476cf185ee3b_68 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "地方各级人民政府，省、设区的市人民政府生态环境主管部门及其派出机构，其他负有生态环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_476cf185ee3b_68 (e : Evidence) :
    review check_476cf185ee3b_68 e = .matched ↔ supported check_476cf185ee3b_68 e :=
  matched_iff check_476cf185ee3b_68 e
example : tests check_476cf185ee3b_68 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十七条（节选）　县级以上地方人民政府节能主管部门及其他有关部门的工作人员有下列行为之一的，给予处分；构成犯罪的，依法追究刑事责任:（一）不按规定使用节能专项资金的；（二）不按规定的权限实施行政处罚的；（三）在节能监督、检查工作中有其他不依法履行职责、滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_d3d7983851b4_47 : Rule := ⟨"县级以上地方人民政府节能主管部门及其他有关部门的工作人员", "给予处分", none, none, .discipline,
    "不按规定使用节能专项资金的", ["不按规定的权限实施行政处罚的", "在节能监督、检查工作中有其他不依法履行职责、滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_d3d7983851b4_47 (e : Evidence) :
    review check_d3d7983851b4_47 e = .matched ↔ supported check_d3d7983851b4_47 e :=
  matched_iff check_d3d7983851b4_47 e
example : tests check_d3d7983851b4_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第七十六条（节选）　从事道路运输管理的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依照法定的条件、程序和期限实施行政许可的；（二）参与或者变相参与道路运输经营以及道路运输相关业务的；（三）发现违法行为不及时查处的；（四）违反规定拦截、检查正常行驶的道路运输车辆的；（五）违法扣留车辆、车辆营运证的；（六）索取、收受他人财物或者谋取其他利益的；（七）其他违法行为的。
列举行为处分核对
-/
def check_5a4237eca946_76 : Rule := ⟨"从事道路运输管理的工作人员", "依法给予处分", none, none, .discipline,
    "不依照法定的条件、程序和期限实施行政许可的", ["参与或者变相参与道路运输经营以及道路运输相关业务的", "发现违法行为不及时查处的", "违反规定拦截、检查正常行驶的道路运输车辆的", "违法扣留车辆、车辆营运证的", "索取、收受他人财物或者谋取其他利益的", "其他违法行为的"]⟩
theorem rule_5a4237eca946_76 (e : Evidence) :
    review check_5a4237eca946_76 e = .matched ↔ supported check_5a4237eca946_76 e :=
  matched_iff check_5a4237eca946_76 e
example : tests check_5a4237eca946_76 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四十六条（节选）　县级以上地方人民政府有关部门和非物质文化遗产保护工作机构及其工作人员，在非物质文化遗产保护、保存工作中有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行保护、保存工作职责，造成严重后果的；（二）未按照规定程序认定代表性项目、代表性传承人和保护单位的；（三）违法占有、毁损非物质文化遗产资料、实物和场所的；（四）截留、挤占、挪用非物质文化遗产保护专项资金的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_a7b32e078eb1_46 : Rule := ⟨"县级以上地方人民政府有关部门和非物质文化遗产保护工作机构及其工作人员，在非物质文化遗产保护、保存工作中", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行保护、保存工作职责，造成严重后果的", ["未按照规定程序认定代表性项目、代表性传承人和保护单位的", "违法占有、毁损非物质文化遗产资料、实物和场所的", "截留、挤占、挪用非物质文化遗产保护专项资金的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_a7b32e078eb1_46 (e : Evidence) :
    review check_a7b32e078eb1_46 e = .matched ↔ supported check_a7b32e078eb1_46 e :=
  matched_iff check_a7b32e078eb1_46 e
example : tests check_a7b32e078eb1_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
