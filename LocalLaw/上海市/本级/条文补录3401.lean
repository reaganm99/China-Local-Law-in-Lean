import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第九十一条（节选）　房屋行政管理部门，乡、镇人民政府，街道办事处，房管机构以及相关行政管理部门的工作人员违反本规定，有下列情形之一的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）未按照本规定履行监督检查职责的；（三）发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的情形。
列举行为处分核对
-/
def check_8951bc663b8b_91 : Rule := ⟨"房屋行政管理部门，乡、镇人民政府，街道办事处，房管机构以及相关行政管理部门的工作人员违反本规定，", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "违法实施行政许可或者行政处罚的", ["未按照本规定履行监督检查职责的", "发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的", "其他玩忽职守、滥用职权、徇私舞弊的情形"]⟩
theorem rule_8951bc663b8b_91 (e : Evidence) :
    review check_8951bc663b8b_91 e = .matched ↔ supported check_8951bc663b8b_91 e :=
  matched_iff check_8951bc663b8b_91 e
example : tests check_8951bc663b8b_91 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百零九条（节选）　违反本条例规定，各级人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定标准规划配置养老服务设施、安排养老服务设施年度用地计划的；（二）未经法定程序，擅自改变养老服务设施建设用地用途或者养老服务设施使用性质的；（三）未按照规定履行监督管理职责，造成不良后果的；（四）未按照规定落实养老服务扶持、优惠政策的；（五）对接到的投诉、举报，未及时核实处理的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_47edc0560861_109 : Rule := ⟨"违反本条例规定，各级人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定标准规划配置养老服务设施、安排养老服务设施年度用地计划的", ["未经法定程序，擅自改变养老服务设施建设用地用途或者养老服务设施使用性质的", "未按照规定履行监督管理职责，造成不良后果的", "未按照规定落实养老服务扶持、优惠政策的", "对接到的投诉、举报，未及时核实处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_47edc0560861_109 (e : Evidence) :
    review check_47edc0560861_109 e = .matched ↔ supported check_47edc0560861_109 e :=
  matched_iff check_47edc0560861_109 e
example : tests check_47edc0560861_109 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第四十一条（节选）　各级人民政府及其有关部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）侵占、损害农村集体资产，强制农村集体经济组织捐助，或者向农村集体经济组织摊派的；（二）财政投入实施的农村公共设施建设和公共服务项目，强制农村集体经济组织安排配套资金的；（三）收到投诉举报或者农村集体经济组织提交的报告，未及时处理，造成不良影响的；（四）在农村集体资产监督管理工作中滥用职权、玩忽职守或者徇私舞弊的其他行为。
列举行为处分核对
-/
def check_9bb66f7a66d1_41 : Rule := ⟨"各级人民政府及其有关部门的工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "侵占、损害农村集体资产，强制农村集体经济组织捐助，或者向农村集体经济组织摊派的", ["财政投入实施的农村公共设施建设和公共服务项目，强制农村集体经济组织安排配套资金的", "收到投诉举报或者农村集体经济组织提交的报告，未及时处理，造成不良影响的", "在农村集体资产监督管理工作中滥用职权、玩忽职守或者徇私舞弊的其他行为"]⟩
theorem rule_9bb66f7a66d1_41 (e : Evidence) :
    review check_9bb66f7a66d1_41 e = .matched ↔ supported check_9bb66f7a66d1_41 e :=
  matched_iff check_9bb66f7a66d1_41 e
example : tests check_9bb66f7a66d1_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十三条（节选）　国家工作人员有下列行为之一的，由其所在单位或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定程序委托司法鉴定机构进行司法鉴定的；（二）违反法定条件和程序办理司法鉴定机构、司法鉴定人登记的；（三）收受或者索取鉴定机构、鉴定人财物为其谋取利益的；（四）收到投诉或者发现违法行为线索，怠于履行调查处理和监督职责的；（五）干涉鉴定机构、鉴定人独立开展司法鉴定活动的;（六）有其他滥用职权、玩忽职守、徇私舞弊情形的。
列举行为处分核对
-/
def check_48d2c42b3aa9_53 : Rule := ⟨"国家工作人员", "由其所在单位或者监察机关依法给予处分", some "其所在单位或者监察机关", none, .discipline,
    "违反规定程序委托司法鉴定机构进行司法鉴定的", ["违反法定条件和程序办理司法鉴定机构、司法鉴定人登记的", "收受或者索取鉴定机构、鉴定人财物为其谋取利益的", "收到投诉或者发现违法行为线索，怠于履行调查处理和监督职责的", "干涉鉴定机构、鉴定人独立开展司法鉴定活动的", "有其他滥用职权、玩忽职守、徇私舞弊情形的"]⟩
theorem rule_48d2c42b3aa9_53 (e : Evidence) :
    review check_48d2c42b3aa9_53 e = .matched ↔ supported check_48d2c42b3aa9_53 e :=
  matched_iff check_48d2c42b3aa9_53 e
example : tests check_48d2c42b3aa9_53 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第六十二条（节选）　有关部门及其工作人员违反本条例规定的，由其上级机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_6b4826a0ef79_62 : Rule := ⟨"", "由其上级机关或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分", some "其上级机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关部门及其工作人员违反本条例规定的", []⟩
theorem rule_6b4826a0ef79_62 (e : Evidence) :
    review check_6b4826a0ef79_62 e = .matched ↔ supported check_6b4826a0ef79_62 e :=
  matched_iff check_6b4826a0ef79_62 e
example : tests check_6b4826a0ef79_62 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第四十四条（节选）　市建设行政管理部门及市市管处、区县市政工程管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）不依照本条例规定的条件、程序和期限实施行政许可的；（二）城市道路损坏影响交通安全时，未按照规定及时采取措施造成后果的；（三）未按照规定对城市道路进行检查、检测，造成后果的；（四）选择不符合条件的单位承担城市道路养护、维修作业的；（五）发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_228b198d9dc6_44 : Rule := ⟨"市建设行政管理部门及市市管处、区县市政工程管理部门的工作人员违反本条例规定，", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "不依照本条例规定的条件、程序和期限实施行政许可的", ["城市道路损坏影响交通安全时，未按照规定及时采取措施造成后果的", "未按照规定对城市道路进行检查、检测，造成后果的", "选择不符合条件的单位承担城市道路养护、维修作业的", "发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_228b198d9dc6_44 (e : Evidence) :
    review check_228b198d9dc6_44 e = .matched ↔ supported check_228b198d9dc6_44 e :=
  matched_iff check_228b198d9dc6_44 e
example : tests check_228b198d9dc6_44 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第二十条（节选）　本市有关部门的工作人员滥用职权或者不履行法定职责的，由其所在单位或者上级主管部门依法给予行政处分。
履职行为行政处分核对
-/
def check_073535fbf1cb_20 : Rule := ⟨"", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "本市有关部门的工作人员滥用职权或者不履行法定职责的", []⟩
theorem rule_073535fbf1cb_20 (e : Evidence) :
    review check_073535fbf1cb_20 e = .matched ↔ supported check_073535fbf1cb_20 e :=
  matched_iff check_073535fbf1cb_20 e
example : tests check_073535fbf1cb_20 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文节选
第四十二条（节选）　有关行政管理部门工作人员在家政服务管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_473182527b7b_42 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关行政管理部门工作人员在家政服务管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_473182527b7b_42 (e : Evidence) :
    review check_473182527b7b_42 e = .matched ↔ supported check_473182527b7b_42 e :=
  matched_iff check_473182527b7b_42 e
example : tests check_473182527b7b_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第六十一条（节选）　相关行政管理部门的工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）违法干预建设工程的发包和承包的；（三）未按照本条例规定履行监督检查职责的；（四）发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_0520e5e1d2ae_61 : Rule := ⟨"相关行政管理部门的工作人员违反本条例规定，", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "违法实施行政许可或者行政处罚的", ["违法干预建设工程的发包和承包的", "未按照本条例规定履行监督检查职责的", "发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_0520e5e1d2ae_61 (e : Evidence) :
    review check_0520e5e1d2ae_61 e = .matched ↔ supported check_0520e5e1d2ae_61 e :=
  matched_iff check_0520e5e1d2ae_61 e
example : tests check_0520e5e1d2ae_61 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第六十九条（节选）　建设行政管理部门和其他有关部门的工作人员违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）未按照本条例规定履行监督检查职责的；（三）发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_d7062fcb715b_69 : Rule := ⟨"建设行政管理部门和其他有关部门的工作人员违反本条例规定，", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "违法实施行政许可或者行政处罚的", ["未按照本条例规定履行监督检查职责的", "发现违法行为不及时查处，或者包庇、纵容违法行为，造成后果的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_d7062fcb715b_69 (e : Evidence) :
    review check_d7062fcb715b_69 e = .matched ↔ supported check_d7062fcb715b_69 e :=
  matched_iff check_d7062fcb715b_69 e
example : tests check_d7062fcb715b_69 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第二十条（节选）　拆违实施部门、有关行政管理部门及其工作人员在发现和查处违法建筑过程中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按规定履行巡查职责，或者发现违法建筑不报告、不制止，情节严重的；（二）依法应当作出拆除违法建筑决定而未作出的；（三）对属于本部门的职责推诿的；（四）对正在搭建的违法建筑应当立即拆除而未拆除的；（五）违法办理房地产权利登记、营业执照等相关证照的；（六）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_074fa8033073_20 : Rule := ⟨"拆违实施部门、有关行政管理部门及其工作人员在发现和查处违法建筑过程中，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按规定履行巡查职责，或者发现违法建筑不报告、不制止，情节严重的", ["依法应当作出拆除违法建筑决定而未作出的", "对属于本部门的职责推诿的", "对正在搭建的违法建筑应当立即拆除而未拆除的", "违法办理房地产权利登记、营业执照等相关证照的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_074fa8033073_20 (e : Evidence) :
    review check_074fa8033073_20 e = .matched ↔ supported check_074fa8033073_20 e :=
  matched_iff check_074fa8033073_20 e
example : tests check_074fa8033073_20 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十九条（节选）　海事管理机构和其他有关部门及其工作人员在水上搜救工作中有玩忽职守、滥用职权、徇私舞弊行为的，依法对直接负责的主管人员和其他直接责任人员给予处分。
履职行为处分核对
-/
def check_c2f81e80b2e6_39 : Rule := ⟨"", "依法对直接负责的主管人员和其他直接责任人员给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "海事管理机构和其他有关部门及其工作人员在水上搜救工作中有玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_c2f81e80b2e6_39 (e : Evidence) :
    review check_c2f81e80b2e6_39 e = .matched ↔ supported check_c2f81e80b2e6_39 e :=
  matched_iff check_c2f81e80b2e6_39 e
example : tests check_c2f81e80b2e6_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六十二条（节选）　违反本条例规定，市、区人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_184b7bdb6999_62 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，市、区人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_184b7bdb6999_62 (e : Evidence) :
    review check_184b7bdb6999_62 e = .matched ↔ supported check_184b7bdb6999_62 e :=
  matched_iff check_184b7bdb6999_62 e
example : tests check_184b7bdb6999_62 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四十八条（节选）　市或者区绿化管理部门以及其他有关行政管理部门的工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）对绿化违法行为不查处、包庇、纵容的；（二）不依法行使职权，并造成严重后果的；（三）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为行政处分核对
-/
def check_56ed3d6c96c9_48 : Rule := ⟨"市或者区绿化管理部门以及其他有关行政管理部门的工作人员违反本条例规定，", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "对绿化违法行为不查处、包庇、纵容的", ["不依法行使职权，并造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_56ed3d6c96c9_48 (e : Evidence) :
    review check_56ed3d6c96c9_48 e = .matched ↔ supported check_56ed3d6c96c9_48 e :=
  matched_iff check_56ed3d6c96c9_48 e
example : tests check_56ed3d6c96c9_48 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第三十三条（节选）　生态环境、水务、港口、海事等有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门给予处分；构成犯罪的，依法追究刑事责任：（一）发现违法行为或者接到对违法行为的举报后不予查处的；（二）未依照本条例规定履行监督管理职责的；（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_7cffcf441d6c_33 : Rule := ⟨"生态环境、水务、港口、海事等有关行政管理部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "发现违法行为或者接到对违法行为的举报后不予查处的", ["未依照本条例规定履行监督管理职责的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_7cffcf441d6c_33 (e : Evidence) :
    review check_7cffcf441d6c_33 e = .matched ↔ supported check_7cffcf441d6c_33 e :=
  matched_iff check_7cffcf441d6c_33 e
example : tests check_7cffcf441d6c_33 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五十八条（节选）　有关行政管理部门及其工作人员有滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4eb9d9312d05_58 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "有关行政管理部门及其工作人员有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_4eb9d9312d05_58 (e : Evidence) :
    review check_4eb9d9312d05_58 e = .matched ↔ supported check_4eb9d9312d05_58 e :=
  matched_iff check_4eb9d9312d05_58 e
example : tests check_4eb9d9312d05_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
