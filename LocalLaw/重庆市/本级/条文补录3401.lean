import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十七条（节选）　市、区县（自治县）供销合作社及其所属事业单位工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_b6d4c568f101_17 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "市、区县（自治县）供销合作社及其所属事业单位工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b6d4c568f101_17 (e : Evidence) :
    review check_b6d4c568f101_17 e = .matched ↔ supported check_b6d4c568f101_17 e :=
  matched_iff check_b6d4c568f101_17 e
example : tests check_b6d4c568f101_17 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第三十四条（节选）　国家工作人员有下列行为之一的，由有关部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自同意占用公园用地的；（二）擅自发给公园建设工程规划许可证、建设工程施工许可证的；（三）越权发放移植、砍伐公园树木许可证的；（四）挤占、挪用、贪污赔偿费、建设费的；（五）滥用职权、徇私舞弊、玩忽职守的。
列举行为处分核对
-/
def check_52d3e02b61e6_34 : Rule := ⟨"国家工作人员", "由有关部门依法给予处分", some "有关部门", none, .discipline,
    "擅自同意占用公园用地的", ["擅自发给公园建设工程规划许可证、建设工程施工许可证的", "越权发放移植、砍伐公园树木许可证的", "挤占、挪用、贪污赔偿费、建设费的", "滥用职权、徇私舞弊、玩忽职守的"]⟩
theorem rule_52d3e02b61e6_34 (e : Evidence) :
    review check_52d3e02b61e6_34 e = .matched ↔ supported check_52d3e02b61e6_34 e :=
  matched_iff check_52d3e02b61e6_34 e
example : tests check_52d3e02b61e6_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第四十条（节选）　相关主管部门、农业机械技术推广机构的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处分。
履职行为处分核对
-/
def check_546193f402a3_40 : Rule := ⟨"", "由有权机关依法给予处分", some "有权机关", none, .discipline,
    "相关主管部门、农业机械技术推广机构的工作人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_546193f402a3_40 (e : Evidence) :
    review check_546193f402a3_40 e = .matched ↔ supported check_546193f402a3_40 e :=
  matched_iff check_546193f402a3_40 e
example : tests check_546193f402a3_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第五十八条（节选）　有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未组织编制或者未按照法定权限、依据、程序组织编制、修改保护规划的；（二）未依法核实、处理单位或者个人举报和投诉的；（三）其他滥用职权、玩忽职守或者徇私舞弊的行为。
列举行为处分核对
-/
def check_ddf2fb5a196c_58 : Rule := ⟨"有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未组织编制或者未按照法定权限、依据、程序组织编制、修改保护规划的", ["未依法核实、处理单位或者个人举报和投诉的", "其他滥用职权、玩忽职守或者徇私舞弊的行为"]⟩
theorem rule_ddf2fb5a196c_58 (e : Evidence) :
    review check_ddf2fb5a196c_58 e = .matched ↔ supported check_ddf2fb5a196c_58 e :=
  matched_iff check_ddf2fb5a196c_58 e
example : tests check_ddf2fb5a196c_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六十条（节选）　国家工作人员在从事备案审查工作中滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_db50c4654fe3_60 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在从事备案审查工作中滥用职权、徇私舞弊的", []⟩
theorem rule_db50c4654fe3_60 (e : Evidence) :
    review check_db50c4654fe3_60 e = .matched ↔ supported check_db50c4654fe3_60 e :=
  matched_iff check_db50c4654fe3_60 e
example : tests check_db50c4654fe3_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十四条（节选）　登记机构工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任:（一）擅自涂改、毁损、伪造不动产登记簿的；（二）对不符合登记条件的登记申请予以登记的；（三）对符合登记条件的登记申请不予登记，或者没有按照本条例规定的时限进行登记的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_093e81c0475a_94 : Rule := ⟨"登记机构工作人员", "依法给予处分", none, none, .discipline,
    "擅自涂改、毁损、伪造不动产登记簿的", ["对不符合登记条件的登记申请予以登记的", "对符合登记条件的登记申请不予登记，或者没有按照本条例规定的时限进行登记的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_093e81c0475a_94 (e : Evidence) :
    review check_093e81c0475a_94 e = .matched ↔ supported check_093e81c0475a_94 e :=
  matched_iff check_093e81c0475a_94 e
example : tests check_093e81c0475a_94 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十九条（节选）　各级人民政府和规划自然资源、农业农村等部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、条件和程序批准农用地转用、实施和批准土地征收的；（二）违反法定权限、条件和程序批准用地的；（三）未达到耕地保护目标的；（四）对发现的土地违法行为，未依法处理的；（五）其他滥用职权、玩忽职守或者徇私舞弊的行为。
列举行为处分核对
-/
def check_22e4e7aa1373_69 : Rule := ⟨"各级人民政府和规划自然资源、农业农村等部门及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、条件和程序批准农用地转用、实施和批准土地征收的", ["违反法定权限、条件和程序批准用地的", "未达到耕地保护目标的", "对发现的土地违法行为，未依法处理的", "其他滥用职权、玩忽职守或者徇私舞弊的行为"]⟩
theorem rule_22e4e7aa1373_69 (e : Evidence) :
    review check_22e4e7aa1373_69 e = .matched ↔ supported check_22e4e7aa1373_69 e :=
  matched_iff check_22e4e7aa1373_69 e
example : tests check_22e4e7aa1373_69 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第五十条（节选）　地方金融管理部门以及其他有关部门工作人员在地方金融管理工作中有滥用职权、玩忽职守、徇私舞弊等违法行为的，依法给予处分。
履职行为处分核对
-/
def check_c676c9272f7e_50 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "地方金融管理部门以及其他有关部门工作人员在地方金融管理工作中有滥用职权、玩忽职守、徇私舞弊等违法行为的", []⟩
theorem rule_c676c9272f7e_50 (e : Evidence) :
    review check_c676c9272f7e_50 e = .matched ↔ supported check_c676c9272f7e_50 e :=
  matched_iff check_c676c9272f7e_50 e
example : tests check_c676c9272f7e_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第四十九条（节选）　国家机关及其工作人员有下列行为之一的，由其所在单位上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自改变城市园林绿地性质、城市绿线及永久保护绿地的；（二）擅自同意移植城市园林公共绿地内树木，砍伐城市园林树木，占用和临时占用城市园林绿地的；（三）违反规定降低绿地率指标要求的；（四）出租、出让、抵押公园绿地、防护绿地、广场用地和道路附属绿地的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_11d468cecb90_49 : Rule := ⟨"国家机关及其工作人员", "由其所在单位上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位上级主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "擅自改变城市园林绿地性质、城市绿线及永久保护绿地的", ["擅自同意移植城市园林公共绿地内树木，砍伐城市园林树木，占用和临时占用城市园林绿地的", "违反规定降低绿地率指标要求的", "出租、出让、抵押公园绿地、防护绿地、广场用地和道路附属绿地的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_11d468cecb90_49 (e : Evidence) :
    review check_11d468cecb90_49 e = .matched ↔ supported check_11d468cecb90_49 e :=
  matched_iff check_11d468cecb90_49 e
example : tests check_11d468cecb90_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十九条（节选）　住房城乡建设主管部门及其工作人员有徇私舞弊、玩忽职守、滥用职权、索贿、受贿等违法违纪行为的，由有权机关依法给予行政处分。
履职行为行政处分核对
-/
def check_5ac1555f3637_69 : Rule := ⟨"", "由有权机关依法给予行政处分", some "有权机关", none, .administrative,
    "住房城乡建设主管部门及其工作人员有徇私舞弊、玩忽职守、滥用职权、索贿、受贿等违法违纪行为的", []⟩
theorem rule_5ac1555f3637_69 (e : Evidence) :
    review check_5ac1555f3637_69 e = .matched ↔ supported check_5ac1555f3637_69 e :=
  matched_iff check_5ac1555f3637_69 e
example : tests check_5ac1555f3637_69 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三十五条（节选）　违反本条例规定，大足石刻保护管理机构工作人员和有关国家工作人员滥用职权、玩忽职守、徇私舞弊的，对负有责任的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_b84bd87824c1_35 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，大足石刻保护管理机构工作人员和有关国家工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_b84bd87824c1_35 (e : Evidence) :
    review check_b84bd87824c1_35 e = .matched ↔ supported check_b84bd87824c1_35 e :=
  matched_iff check_b84bd87824c1_35 e
example : tests check_b84bd87824c1_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第六十二条（节选）　违反本条例规定，天然气管理部门和其他相关部门及其工作人员在天然气管理中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_bb459f0b56b4_62 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，天然气管理部门和其他相关部门及其工作人员在天然气管理中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_bb459f0b56b4_62 (e : Evidence) :
    review check_bb459f0b56b4_62 e = .matched ↔ supported check_bb459f0b56b4_62 e :=
  matched_iff check_bb459f0b56b4_62 e
example : tests check_bb459f0b56b4_62 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第七十四条（节选）　旅游主管部门或者其他有关部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在旅游管理中失职、渎职，对应当查处的违法行为不予受理或者不依法查处的；（二）违法实施行政许可或者行政处罚的；（三）向旅游经营者摊派或者违法收费、检查的；（四）徇私枉法、以权谋私、贪污受贿的；（五）其他违反法律、法规的行为。
列举行为处分核对
-/
def check_f9de6045d20c_74 : Rule := ⟨"旅游主管部门或者其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在旅游管理中失职、渎职，对应当查处的违法行为不予受理或者不依法查处的", ["违法实施行政许可或者行政处罚的", "向旅游经营者摊派或者违法收费、检查的", "徇私枉法、以权谋私、贪污受贿的", "其他违反法律、法规的行为"]⟩
theorem rule_f9de6045d20c_74 (e : Evidence) :
    review check_f9de6045d20c_74 e = .matched ↔ supported check_f9de6045d20c_74 e :=
  matched_iff check_f9de6045d20c_74 e
example : tests check_f9de6045d20c_74 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第五十三条（节选）　国家工作人员在村镇供水监督管理和检测工作中滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_c4c5ea623b58_53 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在村镇供水监督管理和检测工作中滥用职权、玩忽职守或者徇私舞弊的", []⟩
theorem rule_c4c5ea623b58_53 (e : Evidence) :
    review check_c4c5ea623b58_53 e = .matched ↔ supported check_c4c5ea623b58_53 e :=
  matched_iff check_c4c5ea623b58_53 e
example : tests check_c4c5ea623b58_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四十五条（节选）　有关行政部门、残疾人组织的工作人员在残疾人权益保障工作中，有下列情形之一的，由监察机关或者其所在单位依法给予处分；构成犯罪的，依法追究刑事责任：（一）不认真履行残疾人权益保障职责，导致残疾人权益受到侵犯的；（二）贪污、挪用、截留或者私分残疾人就业保障金或者其他专项用于残疾人事业经费的；（三）不按照国家和本市规定核发和管理残疾人证的；（四）其他滥用职权、玩忽职守、徇私舞弊、索贿受贿的行为。
列举行为处分核对
-/
def check_f2bf49c1e2d0_45 : Rule := ⟨"有关行政部门、残疾人组织的工作人员在残疾人权益保障工作中，", "由监察机关或者其所在单位依法给予处分", some "监察机关或者其所在单位", none, .discipline,
    "不认真履行残疾人权益保障职责，导致残疾人权益受到侵犯的", ["贪污、挪用、截留或者私分残疾人就业保障金或者其他专项用于残疾人事业经费的", "不按照国家和本市规定核发和管理残疾人证的", "其他滥用职权、玩忽职守、徇私舞弊、索贿受贿的行为"]⟩
theorem rule_f2bf49c1e2d0_45 (e : Evidence) :
    review check_f2bf49c1e2d0_45 e = .matched ↔ supported check_f2bf49c1e2d0_45 e :=
  matched_iff check_f2bf49c1e2d0_45 e
example : tests check_f2bf49c1e2d0_45 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第五十三条（节选）　违反本条例规定，规划自然资源主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_df27ece25c7e_53 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，规划自然资源主管部门或者其他有关部门工作人员利用职务上的便利收受他人财物、其他好处或者玩忽职守，对不符合法定条件的单位核发测绘资质证书，不依法履行监督管理职责，或者发现违法行为不予查处的", []⟩
theorem rule_df27ece25c7e_53 (e : Evidence) :
    review check_df27ece25c7e_53 e = .matched ↔ supported check_df27ece25c7e_53 e :=
  matched_iff check_df27ece25c7e_53 e
example : tests check_df27ece25c7e_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十六条（节选）　爱卫会办公室及其工作人员在爱国卫生工作中，滥用职权、徇私舞弊、玩忽职守的，由行政监察机关给予行政处分。
履职行为行政处分核对
-/
def check_bd80839530a4_36 : Rule := ⟨"", "由行政监察机关给予行政处分", some "行政监察机关", none, .administrative,
    "爱卫会办公室及其工作人员在爱国卫生工作中，滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_bd80839530a4_36 (e : Evidence) :
    review check_bd80839530a4_36 e = .matched ↔ supported check_bd80839530a4_36 e :=
  matched_iff check_bd80839530a4_36 e
example : tests check_bd80839530a4_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第六十一条（节选）　负责矿产资源勘查、开采和保护监督管理工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_6a8481b08d26_61 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "负责矿产资源勘查、开采和保护监督管理工作的国家工作人员和其他有关国家工作人员徇私舞弊、滥用职权或者玩忽职守的", []⟩
theorem rule_6a8481b08d26_61 (e : Evidence) :
    review check_6a8481b08d26_61 e = .matched ↔ supported check_6a8481b08d26_61 e :=
  matched_iff check_6a8481b08d26_61 e
example : tests check_6a8481b08d26_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市节约能源条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8bb57330ed
原文节选
第三十八条（节选）　国家工作人员在节能监督管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e23e4cd68bef_38 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在节能监督管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_e23e4cd68bef_38 (e : Evidence) :
    review check_e23e4cd68bef_38 e = .matched ↔ supported check_e23e4cd68bef_38 e :=
  matched_iff check_e23e4cd68bef_38 e
example : tests check_e23e4cd68bef_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十八条（节选）　违反本条例规定，文化主管部门和其他有关部门在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_004e049e1fa0_38 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，文化主管部门和其他有关部门在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_004e049e1fa0_38 (e : Evidence) :
    review check_004e049e1fa0_38 e = .matched ↔ supported check_004e049e1fa0_38 e :=
  matched_iff check_004e049e1fa0_38 e
example : tests check_004e049e1fa0_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十七条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_da9d7d22325c_57 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_da9d7d22325c_57 (e : Evidence) :
    review check_da9d7d22325c_57 e = .matched ↔ supported check_da9d7d22325c_57 e :=
  matched_iff check_da9d7d22325c_57 e
example : tests check_da9d7d22325c_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
