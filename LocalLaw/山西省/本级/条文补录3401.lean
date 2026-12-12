import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第二十四条（节选）　有关行政主管部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对负有直接责任的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_8e94426cd2ad_24 : Rule := ⟨"", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "有关行政主管部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_8e94426cd2ad_24 (e : Evidence) :
    review check_8e94426cd2ad_24 e = .matched ↔ supported check_8e94426cd2ad_24 e :=
  matched_iff check_8e94426cd2ad_24 e
example : tests check_8e94426cd2ad_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十四条（节选）　人事行政部门和其他有关部门的工作人员，在人才市场管理活动中滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分;
履职行为行政处分核对
-/
def check_e0cc60f4ad96_44 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "人事行政部门和其他有关部门的工作人员，在人才市场管理活动中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e0cc60f4ad96_44 (e : Evidence) :
    review check_e0cc60f4ad96_44 e = .matched ↔ supported check_e0cc60f4ad96_44 e :=
  matched_iff check_e0cc60f4ad96_44 e
example : tests check_e0cc60f4ad96_44 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文节选
第二十五条（节选）　违反本条例规定，人民防空行政主管部门和其他有关机关工作人员，在人民防空工程建设和管理工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对应当依法修建防空地下室的建设单位，批准缴纳易地建设费；（二）对不符合减免条件的新建民用建筑项目，批准减免易地建设费的；（三）除国家规定的减免项目外，批准少建或者不建防空地下室的；（四）挤占、截留和挪用防空地下室易地建设费的；（五）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_ca579b765dad_25 : Rule := ⟨"违反本条例规定，人民防空行政主管部门和其他有关机关工作人员，在人民防空工程建设和管理工作中，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "对应当依法修建防空地下室的建设单位，批准缴纳易地建设费", ["对不符合减免条件的新建民用建筑项目，批准减免易地建设费的", "除国家规定的减免项目外，批准少建或者不建防空地下室的", "挤占、截留和挪用防空地下室易地建设费的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_ca579b765dad_25 (e : Evidence) :
    review check_ca579b765dad_25 e = .matched ↔ supported check_ca579b765dad_25 e :=
  matched_iff check_ca579b765dad_25 e
example : tests check_ca579b765dad_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十四条（节选）　县级以上人民政府及其有关部门的工作人员，在对企业民主管理工作实施监督的过程中滥用职权、玩忽职守、徇私舞弊的，由同级人民政府或者有关部门依法给予行政处分;
履职行为行政处分核对
-/
def check_eae9ad3893a9_44 : Rule := ⟨"", "由同级人民政府或者有关部门依法给予行政处分", some "同级人民政府或者有关部门", none, .administrative,
    "县级以上人民政府及其有关部门的工作人员，在对企业民主管理工作实施监督的过程中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_eae9ad3893a9_44 (e : Evidence) :
    review check_eae9ad3893a9_44 e = .matched ↔ supported check_eae9ad3893a9_44 e :=
  matched_iff check_eae9ad3893a9_44 e
example : tests check_eae9ad3893a9_44 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第六十六条（节选）　违反本条例规定，交通运输主管部门、公路管理机构工作人员以及其他行政机关工作人员玩忽职守、滥用职权、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_42190a381f1e_66 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，交通运输主管部门、公路管理机构工作人员以及其他行政机关工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_42190a381f1e_66 (e : Evidence) :
    review check_42190a381f1e_66 e = .matched ↔ supported check_42190a381f1e_66 e :=
  matched_iff check_42190a381f1e_66 e
example : tests check_42190a381f1e_66 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文节选
第四十四条（节选）　县级以上人民政府主管农业机械化工作的部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对负有直接责任的主管人员和其他直接责任人员给予行政处分;
履职行为行政处分核对
-/
def check_b56e1dea9421_44 : Rule := ⟨"", "对负有直接责任的主管人员和其他直接责任人员给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "县级以上人民政府主管农业机械化工作的部门和其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_b56e1dea9421_44 (e : Evidence) :
    review check_b56e1dea9421_44 e = .matched ↔ supported check_b56e1dea9421_44 e :=
  matched_iff check_b56e1dea9421_44 e
example : tests check_b56e1dea9421_44 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第四十三条（节选）　国家机关工作人员在土壤污染防治工作中徇私舞弊、滥用职权、玩忽职守的，依法给予处分。
履职行为处分核对
-/
def check_a3f3f8843a0e_43 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在土壤污染防治工作中徇私舞弊、滥用职权、玩忽职守的", []⟩
theorem rule_a3f3f8843a0e_43 (e : Evidence) :
    review check_a3f3f8843a0e_43 e = .matched ↔ supported check_a3f3f8843a0e_43 e :=
  matched_iff check_a3f3f8843a0e_43 e
example : tests check_a3f3f8843a0e_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第三十三条（节选）　违反本条例规定，从事地质灾害防治工作的国家工作人员滥用职权、徇私舞弊、玩忽职守的，依法给予处分;
履职行为处分核对
-/
def check_97375abc40cf_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，从事地质灾害防治工作的国家工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_97375abc40cf_33 (e : Evidence) :
    review check_97375abc40cf_33 e = .matched ↔ supported check_97375abc40cf_33 e :=
  matched_iff check_97375abc40cf_33 e
example : tests check_97375abc40cf_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第二十四条（节选）　违反本条例规定，社会保险行政部门以及其他相关部门的工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）克扣或者不按时支付城乡居民养老保险待遇的；（二）丢失或者篡改养老保险缴费记录、享受待遇记录等数据的；（三）侵占、挪用、违规运营城乡居民养老保险基金的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_215eb8c8f34a_24 : Rule := ⟨"违反本条例规定，社会保险行政部门以及其他相关部门的工作人员，", "依法给予处分", none, none, .discipline,
    "克扣或者不按时支付城乡居民养老保险待遇的", ["丢失或者篡改养老保险缴费记录、享受待遇记录等数据的", "侵占、挪用、违规运营城乡居民养老保险基金的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_215eb8c8f34a_24 (e : Evidence) :
    review check_215eb8c8f34a_24 e = .matched ↔ supported check_215eb8c8f34a_24 e :=
  matched_iff check_215eb8c8f34a_24 e
example : tests check_215eb8c8f34a_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4
原文节选
第四十三条（节选）　人民防空行政主管部门和其他有关机关的工作人员，在人民防空工作中玩忽职守、滥用职权、徇私舞弊或有其他违法、失职行为的，给予行政处分;
履职行为行政处分核对
-/
def check_eee1ab8ac9ee_43 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "人民防空行政主管部门和其他有关机关的工作人员，在人民防空工作中玩忽职守、滥用职权、徇私舞弊或有其他违法、失职行为的", []⟩
theorem rule_eee1ab8ac9ee_43 (e : Evidence) :
    review check_eee1ab8ac9ee_43 e = .matched ↔ supported check_eee1ab8ac9ee_43 e :=
  matched_iff check_eee1ab8ac9ee_43 e
example : tests check_eee1ab8ac9ee_43 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十六条（节选）　有关部门的工作人员在土地管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、条件和程序修改国土空间规划的；（二）违反法定权限、条件和程序批准占用和使用土地的；（三）违反法定权限、条件和程序实施土地征收的；（四）违反国土空间规划以及用途管制核发规划许可的；（五）违法减免耕地占用税、土地有偿使用费、开垦费、复垦费、闲置费、被征地农民社会保障费的；（六）以低于国家规定的最低价格出让国有土地使用权的；（七）对土地违法行为依法应当给予行政处罚而不处罚的；（八）未依法履行土地监督检查职责的；（九）在土地开垦、复垦、综合整治验收中弄虚作假的；（十）其他滥用职权、玩忽职守、徇私舞弊的行为的。
列举行为处分核对
-/
def check_d2a70db78af1_46 : Rule := ⟨"有关部门的工作人员在土地管理工作中", "依法给予处分", none, none, .discipline,
    "违反法定权限、条件和程序修改国土空间规划的", ["违反法定权限、条件和程序批准占用和使用土地的", "违反法定权限、条件和程序实施土地征收的", "违反国土空间规划以及用途管制核发规划许可的", "违法减免耕地占用税、土地有偿使用费、开垦费、复垦费、闲置费、被征地农民社会保障费的", "以低于国家规定的最低价格出让国有土地使用权的", "对土地违法行为依法应当给予行政处罚而不处罚的", "未依法履行土地监督检查职责的", "在土地开垦、复垦、综合整治验收中弄虚作假的", "其他滥用职权、玩忽职守、徇私舞弊的行为的"]⟩
theorem rule_d2a70db78af1_46 (e : Evidence) :
    review check_d2a70db78af1_46 e = .matched ↔ supported check_d2a70db78af1_46 e :=
  matched_iff check_d2a70db78af1_46 e
example : tests check_d2a70db78af1_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十七条（节选）　县级以上人民政府及其侨务行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，致使归侨、侨眷的合法权益受到损害的，对直接负责的主管人员和其他直接责任人员依法给予行政处分;
履职行为行政处分核对
-/
def check_17149e0ce26b_17 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "县级以上人民政府及其侨务行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊，致使归侨、侨眷的合法权益受到损害的", []⟩
theorem rule_17149e0ce26b_17 (e : Evidence) :
    review check_17149e0ce26b_17 e = .matched ↔ supported check_17149e0ce26b_17 e :=
  matched_iff check_17149e0ce26b_17 e
example : tests check_17149e0ce26b_17 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第二十八条（节选）　国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_af2c12cd3728_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在科普工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_af2c12cd3728_28 (e : Evidence) :
    review check_af2c12cd3728_28 e = .matched ↔ supported check_af2c12cd3728_28 e :=
  matched_iff check_af2c12cd3728_28 e
example : tests check_af2c12cd3728_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第三十五条（节选）　违反本条例规定，各级人民政府、有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分;构成犯罪的，依法追究刑事责任:（一）未按照国家和本省有关规定落实税收优惠、行政事业性收费减免、各项就业创业补贴等扶持政策的;（二）未按照国家和本省有关规定安排就业专项资金或者创业资金的;（三）截留、侵占、挪用、套取就业专项资金或者创业资金的;（四）未按照国家和本省有关规定对就业困难人员提供扶持和帮助的。
列举行为处分核对
-/
def check_6a0607183667_35 : Rule := ⟨"违反本条例规定，各级人民政府、有关部门及其工作人员滥用职权、玩忽职守、徇私舞弊，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照国家和本省有关规定落实税收优惠、行政事业性收费减免、各项就业创业补贴等扶持政策的", ["未按照国家和本省有关规定安排就业专项资金或者创业资金的", "截留、侵占、挪用、套取就业专项资金或者创业资金的", "未按照国家和本省有关规定对就业困难人员提供扶持和帮助的"]⟩
theorem rule_6a0607183667_35 (e : Evidence) :
    review check_6a0607183667_35 e = .matched ↔ supported check_6a0607183667_35 e :=
  matched_iff check_6a0607183667_35 e
example : tests check_6a0607183667_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十七条（节选）　有关行政监督部门及其工作人员在工程建设项目招标投标活动的监督工作中，有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分;构成犯罪的，依法追究刑事责任:（一）擅自增加审批事项;（二）非法干涉招标人自主权;（三）违法向招标人、招标代理机构收取费用和财物;（四）违法从事招标代理工作;（五）违反法律、法规的其他行为。
列举行为行政处分核对
-/
def check_18b91f7b3923_37 : Rule := ⟨"有关行政监督部门及其工作人员在工程建设项目招标投标活动的监督工作中，", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "擅自增加审批事项", ["非法干涉招标人自主权", "违法向招标人、招标代理机构收取费用和财物", "违法从事招标代理工作", "违反法律、法规的其他行为"]⟩
theorem rule_18b91f7b3923_37 (e : Evidence) :
    review check_18b91f7b3923_37 e = .matched ↔ supported check_18b91f7b3923_37 e :=
  matched_iff check_18b91f7b3923_37 e
example : tests check_18b91f7b3923_37 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第六十条（节选）　旅游管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分。
履职行为行政处分核对
-/
def check_d1eefdaebe9d_60 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "旅游管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_d1eefdaebe9d_60 (e : Evidence) :
    review check_d1eefdaebe9d_60 e = .matched ↔ supported check_d1eefdaebe9d_60 e :=
  matched_iff check_d1eefdaebe9d_60 e
example : tests check_d1eefdaebe9d_60 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四十四条（节选）　违反本条例规定，县级以上人民政府建设、规划等有关主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任:（一）对设计方案不符合民用建筑节能强制性标准的民用建筑项目颁发建设工程规划许可证的;（二）对施工图设计文件不符合民用建筑节能强制性标准和可再生能源利用要求的民用建筑项目颁发施工许可证的;（三）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_fe8bf1208709_44 : Rule := ⟨"违反本条例规定，县级以上人民政府建设、规划等有关主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对设计方案不符合民用建筑节能强制性标准的民用建筑项目颁发建设工程规划许可证的", ["对施工图设计文件不符合民用建筑节能强制性标准和可再生能源利用要求的民用建筑项目颁发施工许可证的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_fe8bf1208709_44 (e : Evidence) :
    review check_fe8bf1208709_44 e = .matched ↔ supported check_fe8bf1208709_44 e :=
  matched_iff check_fe8bf1208709_44 e
example : tests check_fe8bf1208709_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文节选
第二十四条（节选）　气象主管机构及其工作人员有下列行为之一的，对其直接负责的主管人员和其他直接责任人员依法给予处分;构成犯罪的，依法追究刑事责任:（一）出具虚假书面评审意见的；（二）未在规定期限内出具书面评审意见的；（三）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_8722c52b9c5c_24 : Rule := ⟨"气象主管机构及其工作人员", "对其直接负责的主管人员和其他直接责任人员依法给予处分", none, some "其直接负责的主管人员和其他直接责任人员", .discipline,
    "出具虚假书面评审意见的", ["未在规定期限内出具书面评审意见的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_8722c52b9c5c_24 (e : Evidence) :
    review check_8722c52b9c5c_24 e = .matched ↔ supported check_8722c52b9c5c_24 e :=
  matched_iff check_8722c52b9c5c_24 e
example : tests check_8722c52b9c5c_24 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第五十条（节选）　水行政主管部门或者其他有关部门以及流域、泉域管理机构及其工作人员，有下列情形之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位或者个人核发取水许可证、签署审查同意意见的；（二）不按照水量分配方案分配水量或者不服从水量统一调度的；（三）不按照国家有关规定收取水资源税的；（四）不按照规定核定取用水指标的；（五）不履行监督职责、发现违法行为不予查处的；（六）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为处分核对
-/
def check_1afa8a0a96d5_50 : Rule := ⟨"水行政主管部门或者其他有关部门以及流域、泉域管理机构及其工作人员，", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "对不符合法定条件的单位或者个人核发取水许可证、签署审查同意意见的", ["不按照水量分配方案分配水量或者不服从水量统一调度的", "不按照国家有关规定收取水资源税的", "不按照规定核定取用水指标的", "不履行监督职责、发现违法行为不予查处的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_1afa8a0a96d5_50 (e : Evidence) :
    review check_1afa8a0a96d5_50 e = .matched ↔ supported check_1afa8a0a96d5_50 e :=
  matched_iff check_1afa8a0a96d5_50 e
example : tests check_1afa8a0a96d5_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第二十三条（节选）　流域内的县级以上人民政府及其工作人员在水资源管理和水环境保护工作中滥用职权、玩忽职守、徇私舞弊的，由其上级主管部门或者同级监察机关依法给予行政处分;
履职行为行政处分核对
-/
def check_e47aae4d68ce_23 : Rule := ⟨"", "由其上级主管部门或者同级监察机关依法给予行政处分", some "其上级主管部门或者同级监察机关", none, .administrative,
    "流域内的县级以上人民政府及其工作人员在水资源管理和水环境保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e47aae4d68ce_23 (e : Evidence) :
    review check_e47aae4d68ce_23 e = .matched ↔ supported check_e47aae4d68ce_23 e :=
  matched_iff check_e47aae4d68ce_23 e
example : tests check_e47aae4d68ce_23 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第三十五条（节选）　省人民政府和汾河流域市、县（市、区）人民政府及其有关部门的负责人，违反本条例规定，有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制或者组织实施汾河流域水污染防治规划的；（二）擅自批准或者授意、放任在太原市城市规划区范围内和汾河流域其他行政区域的重点排污控制区范围内，新建严重污染水环境的企业的；（三）在省人民政府规定的时限内，未建成城市污水集中处理设施和垃圾处理厂或者建成后未正常运行的；（四）对严重污染水环境的排污单位，未按照规定责令停业、关闭的；（五）对本行政区域严重污染水环境的违法行为失察的；（六）违反本条例规定的其他行为。
列举行为行政处分核对
-/
def check_65a5093646bd_35 : Rule := ⟨"省人民政府和汾河流域市、县（市、区）人民政府及其有关部门的负责人，违反本条例规定，", "依法给予行政处分", none, none, .administrative,
    "未按照规定编制或者组织实施汾河流域水污染防治规划的", ["擅自批准或者授意、放任在太原市城市规划区范围内和汾河流域其他行政区域的重点排污控制区范围内，新建严重污染水环境的企业的", "在省人民政府规定的时限内，未建成城市污水集中处理设施和垃圾处理厂或者建成后未正常运行的", "对严重污染水环境的排污单位，未按照规定责令停业、关闭的", "对本行政区域严重污染水环境的违法行为失察的", "违反本条例规定的其他行为"]⟩
theorem rule_65a5093646bd_35 (e : Evidence) :
    review check_65a5093646bd_35 e = .matched ↔ supported check_65a5093646bd_35 e :=
  matched_iff check_65a5093646bd_35 e
example : tests check_65a5093646bd_35 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第三十六条（节选）　省人民政府环境保护行政主管部门和汾河流域市、县（市、区）人民政府环境保护行政主管部门及其工作人员，违反本条例规定，有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照规定核发排污许可证的；（二）未及时报告、通报水污染事故的；（三）违反本条例规定的其他行为。
列举行为行政处分核对
-/
def check_65a5093646bd_36 : Rule := ⟨"省人民政府环境保护行政主管部门和汾河流域市、县（市、区）人民政府环境保护行政主管部门及其工作人员，违反本条例规定，", "对负有直接责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有直接责任的主管人员和其他直接责任人员", .administrative,
    "未按照规定核发排污许可证的", ["未及时报告、通报水污染事故的", "违反本条例规定的其他行为"]⟩
theorem rule_65a5093646bd_36 (e : Evidence) :
    review check_65a5093646bd_36 e = .matched ↔ supported check_65a5093646bd_36 e :=
  matched_iff check_65a5093646bd_36 e
example : tests check_65a5093646bd_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第二十五条（节选）　县级以上人民政府民族事务行政主管部门和其他有关部门的执法人员，在清真食品生产经营监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分;
履职行为行政处分核对
-/
def check_81b35950058a_25 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "县级以上人民政府民族事务行政主管部门和其他有关部门的执法人员，在清真食品生产经营监督管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_81b35950058a_25 (e : Evidence) :
    review check_81b35950058a_25 e = .matched ↔ supported check_81b35950058a_25 e :=
  matched_iff check_81b35950058a_25 e
example : tests check_81b35950058a_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第四十五条（节选）　地质矿产主管部门的国家工作人员和其他有关工作人员玩忽职守、弄虚作假、滥用职权、徇私舞弊，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，对违法采矿行为不依法予以制止、处罚，或者泄露当事人商业秘密的，由其所在单位或上级主管部门给予行政处分;
履职行为行政处分核对
-/
def check_d758c040305c_45 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "地质矿产主管部门的国家工作人员和其他有关工作人员玩忽职守、弄虚作假、滥用职权、徇私舞弊，违反本条例规定批准勘查、开采矿产资源和颁发勘查许可证、采矿许可证，对违法采矿行为不依法予以制止、处罚，或者泄露当事人商业秘密的", []⟩
theorem rule_d758c040305c_45 (e : Evidence) :
    review check_d758c040305c_45 e = .matched ↔ supported check_d758c040305c_45 e :=
  matched_iff check_d758c040305c_45 e
example : tests check_d758c040305c_45 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第四十八条（节选）　违反本条例规定，有关部门和单位的工作人员在社会信用工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分;
履职行为处分核对
-/
def check_6a9c7b1d79ed_48 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "违反本条例规定，有关部门和单位的工作人员在社会信用工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6a9c7b1d79ed_48 (e : Evidence) :
    review check_6a9c7b1d79ed_48 e = .matched ↔ supported check_6a9c7b1d79ed_48 e :=
  matched_iff check_6a9c7b1d79ed_48 e
example : tests check_6a9c7b1d79ed_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第二十四条（节选）　科协工作人员玩忽职守给国家和社会造成损失的，由其所在单位或上级主管部门给予行政处分;
履职行为行政处分核对
-/
def check_07071f8c04c6_24 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "科协工作人员玩忽职守给国家和社会造成损失的", []⟩
theorem rule_07071f8c04c6_24 (e : Evidence) :
    review check_07071f8c04c6_24 e = .matched ↔ supported check_07071f8c04c6_24 e :=
  matched_iff check_07071f8c04c6_24 e
example : tests check_07071f8c04c6_24 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第三十四条（节选）　计量监督执法人员滥用职权、玩忽职守、徇私舞弊的，给予行政处分;
履职行为行政处分核对
-/
def check_e2127be64680_34 : Rule := ⟨"", "给予行政处分", none, none, .administrative,
    "计量监督执法人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e2127be64680_34 (e : Evidence) :
    review check_e2127be64680_34 e = .matched ↔ supported check_e2127be64680_34 e :=
  matched_iff check_e2127be64680_34 e
example : tests check_e2127be64680_34 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第五十一条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_e2e5ce352c7f_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e2e5ce352c7f_51 (e : Evidence) :
    review check_e2e5ce352c7f_51 e = .matched ↔ supported check_e2e5ce352c7f_51 e :=
  matched_iff check_e2e5ce352c7f_51 e
example : tests check_e2e5ce352c7f_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十七条（节选）　违反本条例规定，国家级风景名胜区内重大建设工程项目以外的建设工程项目的选址方案和省级风景名胜区内建设工程项目的选址方案，没有依法经省人民政府建设行政主管部门或者设区的市人民政府建设（规划）行政主管部门批准，建设（规划）行政主管部门核发选址意见书的，对直接负责的主管人员和其他直接责任人员依法给予处分;
履职行为处分核对
-/
def check_3b799e172a21_47 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，国家级风景名胜区内重大建设工程项目以外的建设工程项目的选址方案和省级风景名胜区内建设工程项目的选址方案，没有依法经省人民政府建设行政主管部门或者设区的市人民政府建设（规划）行政主管部门批准，建设（规划）行政主管部门核发选址意见书的", []⟩
theorem rule_3b799e172a21_47 (e : Evidence) :
    review check_3b799e172a21_47 e = .matched ↔ supported check_3b799e172a21_47 e :=
  matched_iff check_3b799e172a21_47 e
example : tests check_3b799e172a21_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
