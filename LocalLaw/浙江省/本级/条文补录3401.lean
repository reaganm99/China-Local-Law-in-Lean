import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《浙江省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f65b5736b2
原文节选
第五十条（节选）　专利行政部门工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或者有关主管机关给予行政处分。
履职行为行政处分核对
-/
def check_22d3c53fcb99_50 : Rule := ⟨"", "由所在单位或者有关主管机关给予行政处分", some "所在单位或者有关主管机关", none, .administrative,
    "专利行政部门工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_22d3c53fcb99_50 (e : Evidence) :
    review check_22d3c53fcb99_50 e = .matched ↔ supported check_22d3c53fcb99_50 e :=
  matched_iff check_22d3c53fcb99_50 e
example : tests check_22d3c53fcb99_50 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十八条（节选）　有关行政机关和散装水泥管理机构及其工作人员违反本条例规定，有下列行为之一的，由有关部门按照管理权限对直接负责的主管人员和其他直接责任人员给予处分:（一）不依法作出核准或者批准决定的；（二）违反规定收取培训费用的；（三）不依法实施行政处罚的；（四）有其他玩忽职守、徇私舞弊、滥用职权行为的。
列举行为处分核对
-/
def check_dfafabc849dc_28 : Rule := ⟨"有关行政机关和散装水泥管理机构及其工作人员违反本条例规定，", "由有关部门按照管理权限对直接负责的主管人员和其他直接责任人员给予处分", some "有关部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出核准或者批准决定的", ["违反规定收取培训费用的", "不依法实施行政处罚的", "有其他玩忽职守、徇私舞弊、滥用职权行为的"]⟩
theorem rule_dfafabc849dc_28 (e : Evidence) :
    review check_dfafabc849dc_28 e = .matched ↔ supported check_dfafabc849dc_28 e :=
  matched_iff check_dfafabc849dc_28 e
example : tests check_dfafabc849dc_28 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a22951980
原文节选
第四十三条（节选）　体育、建设、规划、国土资源等部门及其工作人员违反本条例规定，不依法履行职责或者发现违法行为不予依法查处的，由其上级主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
履职行为行政处分核对
-/
def check_b7d210d21da6_43 : Rule := ⟨"", "由其上级主管部门或者监察部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其上级主管部门或者监察部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "体育、建设、规划、国土资源等部门及其工作人员违反本条例规定，不依法履行职责或者发现违法行为不予依法查处的", []⟩
theorem rule_b7d210d21da6_43 (e : Evidence) :
    review check_b7d210d21da6_43 e = .matched ↔ supported check_b7d210d21da6_43 e :=
  matched_iff check_b7d210d21da6_43 e
example : tests check_b7d210d21da6_43 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第五十条（节选）　各级人民政府及其有关部门的工作人员在农村集体资产监督管理工作中滥用职权、徇私舞弊或者玩忽职守的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_5d5bd3105c82_50 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "各级人民政府及其有关部门的工作人员在农村集体资产监督管理工作中滥用职权、徇私舞弊或者玩忽职守的", []⟩
theorem rule_5d5bd3105c82_50 (e : Evidence) :
    review check_5d5bd3105c82_50 e = .matched ↔ supported check_5d5bd3105c82_50 e :=
  matched_iff check_5d5bd3105c82_50 e
example : tests check_5d5bd3105c82_50 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第三十三条（节选）　国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，致使华侨合法权益受到损害的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_eeb3a9097f59_33 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员滥用职权、玩忽职守、徇私舞弊，致使华侨合法权益受到损害的", []⟩
theorem rule_eeb3a9097f59_33 (e : Evidence) :
    review check_eeb3a9097f59_33 e = .matched ↔ supported check_eeb3a9097f59_33 e :=
  matched_iff check_eeb3a9097f59_33 e
example : tests check_eeb3a9097f59_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第七十条（节选）　县级以上人民政府及自然资源、农业农村等有关部门和乡镇人民政府、街道办事处及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分:（一）违反法定权限、程序，擅自批准或者修改国土空间规划的；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的；（三）违反规定占用耕地开展绿化造林、超标准建设绿色通道、挖田造湖造景等活动，或者占用永久基本农田扩大自然保护地的；（四）违反法定权限和程序进行土地征收的；（五）违法减免土地有偿使用费等土地费用的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_e17812b3f9ad_70 : Rule := ⟨"县级以上人民政府及自然资源、农业农村等有关部门和乡镇人民政府、街道办事处及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序，擅自批准或者修改国土空间规划的", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的", "违反规定占用耕地开展绿化造林、超标准建设绿色通道、挖田造湖造景等活动，或者占用永久基本农田扩大自然保护地的", "违反法定权限和程序进行土地征收的", "违法减免土地有偿使用费等土地费用的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_e17812b3f9ad_70 (e : Evidence) :
    review check_e17812b3f9ad_70 e = .matched ↔ supported check_e17812b3f9ad_70 e :=
  matched_iff check_e17812b3f9ad_70 e
example : tests check_e17812b3f9ad_70 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第四十三条（节选）　违反本条例规定，有关人民政府、国土资源主管部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分:（一）截留、挪用、移用地质灾害防治经费的；（二）未将地质灾害防治规划、年度地质灾害防治方案、规划区地质灾害危险性评估报告及时向社会公布，或者拒绝提供查询服务的；（三）未及时划定、公告地质灾害危险区，并设置警示标志的；（四）接到地质灾害险情或者灾情报告后，未立即派人进行现场调查或者未采取有效措施，造成人员伤亡或者重大财产损失的；（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为行政处分核对
-/
def check_ae19cd47572f_43 : Rule := ⟨"违反本条例规定，有关人民政府、国土资源主管部门和其他有关部门", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "截留、挪用、移用地质灾害防治经费的", ["未将地质灾害防治规划、年度地质灾害防治方案、规划区地质灾害危险性评估报告及时向社会公布，或者拒绝提供查询服务的", "未及时划定、公告地质灾害危险区，并设置警示标志的", "接到地质灾害险情或者灾情报告后，未立即派人进行现场调查或者未采取有效措施，造成人员伤亡或者重大财产损失的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_ae19cd47572f_43 (e : Evidence) :
    review check_ae19cd47572f_43 e = .matched ↔ supported check_ae19cd47572f_43 e :=
  matched_iff check_ae19cd47572f_43 e
example : tests check_ae19cd47572f_43 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第二十七条（节选）　县级以上人民政府、有关部门及其工作人员，在城市景观风貌监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_13650b78b3d6_27 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府、有关部门及其工作人员，在城市景观风貌监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_13650b78b3d6_27 (e : Evidence) :
    review check_13650b78b3d6_27 e = .matched ↔ supported check_13650b78b3d6_27 e :=
  matched_iff check_13650b78b3d6_27 e
example : tests check_13650b78b3d6_27 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第三十九条（节选）　国家机关及其工作人员在城镇社区更新工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_a369c3f6ba6e_39 : Rule := ⟨"", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关及其工作人员在城镇社区更新工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_a369c3f6ba6e_39 (e : Evidence) :
    review check_a369c3f6ba6e_39 e = .matched ↔ supported check_a369c3f6ba6e_39 e :=
  matched_iff check_a369c3f6ba6e_39 e
example : tests check_a369c3f6ba6e_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十九条（节选）　各级人民政府及其工作人员有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按规定落实道路交通安全责任制的；（二）对应当听证、公示的事项未听证、公示的；（三）对有重大伤亡或者有重大影响的交通事故，不按规定实施紧急处置，导致事故后果扩大的。
列举行为行政处分核对
-/
def check_8466f6c8c5a3_89 : Rule := ⟨"各级人民政府及其工作人员", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "不按规定落实道路交通安全责任制的", ["对应当听证、公示的事项未听证、公示的", "对有重大伤亡或者有重大影响的交通事故，不按规定实施紧急处置，导致事故后果扩大的"]⟩
theorem rule_8466f6c8c5a3_89 (e : Evidence) :
    review check_8466f6c8c5a3_89 e = .matched ↔ supported check_8466f6c8c5a3_89 e :=
  matched_iff check_8466f6c8c5a3_89 e
example : tests check_8466f6c8c5a3_89 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十一条（节选）　交通、建设等其他有关道路管理部门及其工作人员有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）开辟和调整公交线路或者车站，未按规定向社会公告的；（二）道路交通安全设施未经验收或者验收不合格即投入使用的；（三）对存在的交通安全隐患，不按规定进行整改的；（四）未按规定及时实施救援清障造成不利后果的。
列举行为行政处分核对
-/
def check_8466f6c8c5a3_91 : Rule := ⟨"交通、建设等其他有关道路管理部门及其工作人员", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "开辟和调整公交线路或者车站，未按规定向社会公告的", ["道路交通安全设施未经验收或者验收不合格即投入使用的", "对存在的交通安全隐患，不按规定进行整改的", "未按规定及时实施救援清障造成不利后果的"]⟩
theorem rule_8466f6c8c5a3_91 (e : Evidence) :
    review check_8466f6c8c5a3_91 e = .matched ↔ supported check_8466f6c8c5a3_91 e :=
  matched_iff check_8466f6c8c5a3_91 e
example : tests check_8466f6c8c5a3_91 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第四十二条（节选）　各级人民政府及有关部门违反本条例，未依法履行职责，严重损害少数民族合法权益的，对人民政府有关领导人员、部门主要负责人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_adda88e9c657_42 : Rule := ⟨"", "对人民政府有关领导人员、部门主要负责人员和直接责任人员依法给予处分", none, some "人民政府有关领导人员、部门主要负责人员和直接责任人员", .discipline,
    "各级人民政府及有关部门违反本条例，未依法履行职责，严重损害少数民族合法权益的", []⟩
theorem rule_adda88e9c657_42 (e : Evidence) :
    review check_adda88e9c657_42 e = .matched ↔ supported check_adda88e9c657_42 e :=
  matched_iff check_adda88e9c657_42 e
example : tests check_adda88e9c657_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十五条（节选）　广播电视工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的，由其主管部门给予处分。
履职行为处分核对
-/
def check_572cf33c114c_45 : Rule := ⟨"", "由其主管部门给予处分", some "其主管部门", none, .discipline,
    "广播电视工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假的", []⟩
theorem rule_572cf33c114c_45 (e : Evidence) :
    review check_572cf33c114c_45 e = .matched ↔ supported check_572cf33c114c_45 e :=
  matched_iff check_572cf33c114c_45 e
example : tests check_572cf33c114c_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第三十五条（节选）　国家机关及其工作人员在开发区管理和服务工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5c1378a6bab0_35 : Rule := ⟨"", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关及其工作人员在开发区管理和服务工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5c1378a6bab0_35 (e : Evidence) :
    review check_5c1378a6bab0_35 e = .matched ↔ supported check_5c1378a6bab0_35 e :=
  matched_iff check_5c1378a6bab0_35 e
example : tests check_5c1378a6bab0_35 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第二十七条（节选）　国家工作人员在技术市场管理中徇私舞弊、收受贿赂、玩忽职守或者滥用职权的，由所在单位或者上级主管部门给予处分。
履职行为处分核对
-/
def check_ab5d506e1e08_27 : Rule := ⟨"", "由所在单位或者上级主管部门给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "国家工作人员在技术市场管理中徇私舞弊、收受贿赂、玩忽职守或者滥用职权的", []⟩
theorem rule_ab5d506e1e08_27 (e : Evidence) :
    review check_ab5d506e1e08_27 e = .matched ↔ supported check_ab5d506e1e08_27 e :=
  matched_iff check_ab5d506e1e08_27 e
example : tests check_ab5d506e1e08_27 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第六十一条（节选）　县级以上人民政府有关负责人指使、强令文物行政部门或者其他有关行政管理部门不依法履行文物保护管理职责的，依法给予行政处分。
履职行为行政处分核对
-/
def check_50e39c7537f2_61 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "县级以上人民政府有关负责人指使、强令文物行政部门或者其他有关行政管理部门不依法履行文物保护管理职责的", []⟩
theorem rule_50e39c7537f2_61 (e : Evidence) :
    review check_50e39c7537f2_61 e = .matched ↔ supported check_50e39c7537f2_61 e :=
  matched_iff check_50e39c7537f2_61 e
example : tests check_50e39c7537f2_61 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第二十五条（节选）　无线电管理机构、文化广电旅游、海事、渔业等有关部门及其工作人员在无线电管理工作中有滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_733d5bc98035_25 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "无线电管理机构、文化广电旅游、海事、渔业等有关部门及其工作人员在无线电管理工作中有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_733d5bc98035_25 (e : Evidence) :
    review check_733d5bc98035_25 e = .matched ↔ supported check_733d5bc98035_25 e :=
  matched_iff check_733d5bc98035_25 e
example : tests check_733d5bc98035_25 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第三十七条（节选）　曹娥江流域内县级以上人民政府及其有关主管部门未依法履行曹娥江流域水环境保护监督管理职责，造成重大水污染事故或者引起群体性事件的，按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_cd402b52b1fa_37 : Rule := ⟨"", "按照管理权限对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "曹娥江流域内县级以上人民政府及其有关主管部门未依法履行曹娥江流域水环境保护监督管理职责，造成重大水污染事故或者引起群体性事件的", []⟩
theorem rule_cd402b52b1fa_37 (e : Evidence) :
    review check_cd402b52b1fa_37 e = .matched ↔ supported check_cd402b52b1fa_37 e :=
  matched_iff check_cd402b52b1fa_37 e
example : tests check_cd402b52b1fa_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第五十八条（节选）　县级以上人民政府标准化主管部门和其他有关主管部门及其工作人员在标准化工作中，滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_93dc882ded32_58 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府标准化主管部门和其他有关主管部门及其工作人员在标准化工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_93dc882ded32_58 (e : Evidence) :
    review check_93dc882ded32_58 e = .matched ↔ supported check_93dc882ded32_58 e :=
  matched_iff check_93dc882ded32_58 e
example : tests check_93dc882ded32_58 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十七条（节选）　档案主管部门及其工作人员在档案工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d499ecdbddb1_47 : Rule := ⟨"", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "档案主管部门及其工作人员在档案工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d499ecdbddb1_47 (e : Evidence) :
    review check_d499ecdbddb1_47 e = .matched ↔ supported check_d499ecdbddb1_47 e :=
  matched_iff check_d499ecdbddb1_47 e
example : tests check_d499ecdbddb1_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第四十四条（节选）　各级人民政府、林业等有关主管部门、自然保护地管理机构及其工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊行为的，由有权机关对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bb778b941e24_44 : Rule := ⟨"", "由有权机关对负有责任的领导人员和直接责任人员依法给予处分", some "有权机关", some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、林业等有关主管部门、自然保护地管理机构及其工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_bb778b941e24_44 (e : Evidence) :
    review check_bb778b941e24_44 e = .matched ↔ supported check_bb778b941e24_44 e :=
  matched_iff check_bb778b941e24_44 e
example : tests check_bb778b941e24_44 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第二十五条（节选）　特种设备安全监督管理部门及其工作人员在特种设备安全监督管理工作中玩忽职守、徇私舞弊、滥用职权的，依法给予处分。
履职行为处分核对
-/
def check_1b573c856149_25 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "特种设备安全监督管理部门及其工作人员在特种设备安全监督管理工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_1b573c856149_25 (e : Evidence) :
    review check_1b573c856149_25 e = .matched ↔ supported check_1b573c856149_25 e :=
  matched_iff check_1b573c856149_25 e
example : tests check_1b573c856149_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十九条（节选）　电力管理部门和其他行政管理部门的工作人员在电力监督管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_db3c70e51283_79 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "电力管理部门和其他行政管理部门的工作人员在电力监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_db3c70e51283_79 (e : Evidence) :
    review check_db3c70e51283_79 e = .matched ↔ supported check_db3c70e51283_79 e :=
  matched_iff check_db3c70e51283_79 e
example : tests check_db3c70e51283_79 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第七十六条（节选）　科学技术等部门及其工作人员以及其他依法履行公职的人员在科技进步服务和管理活动中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_84498656d85e_76 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "科学技术等部门及其工作人员以及其他依法履行公职的人员在科技进步服务和管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_84498656d85e_76 (e : Evidence) :
    review check_84498656d85e_76 e = .matched ↔ supported check_84498656d85e_76 e :=
  matched_iff check_84498656d85e_76 e
example : tests check_84498656d85e_76 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四十九条（节选）　县级以上人民政府城乡建设主管部门和其他有关部门及其工作人员，在绿色建筑活动监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_1084ab218d70_49 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府城乡建设主管部门和其他有关部门及其工作人员，在绿色建筑活动监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_1084ab218d70_49 (e : Evidence) :
    review check_1084ab218d70_49 e = .matched ↔ supported check_1084ab218d70_49 e :=
  matched_iff check_1084ab218d70_49 e
example : tests check_1084ab218d70_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第四十四条（节选）　铁路沿线各级人民政府有关部门及其工作人员，在铁路安全管理相关工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e87d283d2616_44 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "铁路沿线各级人民政府有关部门及其工作人员，在铁路安全管理相关工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e87d283d2616_44 (e : Evidence) :
    review check_e87d283d2616_44 e = .matched ↔ supported check_e87d283d2616_44 e :=
  matched_iff check_e87d283d2616_44 e
example : tests check_e87d283d2616_44 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第四十四条（节选）　人力资源和社会保障主管部门或者其他有关部门工作人员违反本条例规定，不履行职责或者违法行使职权的，由所在单位或者行政监察机关给予行政处分。
履职行为行政处分核对
-/
def check_b368bf21137f_44 : Rule := ⟨"", "由所在单位或者行政监察机关给予行政处分", some "所在单位或者行政监察机关", none, .administrative,
    "人力资源和社会保障主管部门或者其他有关部门工作人员违反本条例规定，不履行职责或者违法行使职权的", []⟩
theorem rule_b368bf21137f_44 (e : Evidence) :
    review check_b368bf21137f_44 e = .matched ↔ supported check_b368bf21137f_44 e :=
  matched_iff check_b368bf21137f_44 e
example : tests check_b368bf21137f_44 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《浙江省高新技术促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b765d97ad4
原文节选
第三十条（节选）　有关部门工作人员在高新技术及其产业发展管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_1eb9bd6134b5_30 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门工作人员在高新技术及其产业发展管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_1eb9bd6134b5_30 (e : Evidence) :
    review check_1eb9bd6134b5_30 e = .matched ↔ supported check_1eb9bd6134b5_30 e :=
  matched_iff check_1eb9bd6134b5_30 e
example : tests check_1eb9bd6134b5_30 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
