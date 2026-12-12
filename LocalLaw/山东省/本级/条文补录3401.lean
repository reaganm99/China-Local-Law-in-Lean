import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十八条（节选）　县级以上人民政府人力资源社会保障部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定的；（二）在办理行政许可、实施监督检查工作中，索取或者收受他人财物或者谋取其他利益的；（三）不依法履行监督职责或者监督不力，造成严重后果的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f5bceec54f28_48 : Rule := ⟨"县级以上人民政府人力资源社会保障部门和其他有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定的", ["在办理行政许可、实施监督检查工作中，索取或者收受他人财物或者谋取其他利益的", "不依法履行监督职责或者监督不力，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f5bceec54f28_48 (e : Evidence) :
    review check_f5bceec54f28_48 e = .matched ↔ supported check_f5bceec54f28_48 e :=
  matched_iff check_f5bceec54f28_48 e
example : tests check_f5bceec54f28_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定制定并发布企业技术改造投资指南和重点项目导向目录的；（二）未按照规定对企业技术改造项目进行核准、备案的；（三）未依法作出行政许可决定的；（四）未履行监督检查职责或者发现违法行为未予查处的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_c5d6378a7c8d_35 : Rule := ⟨"县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定制定并发布企业技术改造投资指南和重点项目导向目录的", ["未按照规定对企业技术改造项目进行核准、备案的", "未依法作出行政许可决定的", "未履行监督检查职责或者发现违法行为未予查处的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_c5d6378a7c8d_35 (e : Evidence) :
    review check_c5d6378a7c8d_35 e = .matched ↔ supported check_c5d6378a7c8d_35 e :=
  matched_iff check_c5d6378a7c8d_35 e
example : tests check_c5d6378a7c8d_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第四十条（节选）　各级人民政府及其有关部门有下列行为之一的，由其上级主管机关、监察机关或者所在单位对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）推广的农业机械新产品、新技术，未经试验证明具有先进性和适用性的；（二）强制或者变相强制农业机械生产、销售单位和个人对其生产、销售的农业机械产品进行鉴定的；（三）强迫或者变相强迫农民和农业生产经营组织购买其指定农业机械产品的；（四）截留、挪用农业机械购置补贴、燃油补贴资金的；（五）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_5717aae8232a_40 : Rule := ⟨"各级人民政府及其有关部门", "由其上级主管机关、监察机关或者所在单位对直接负责的主管人员和其他直接责任人员给予处分", some "其上级主管机关、监察机关或者所在单位", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "推广的农业机械新产品、新技术，未经试验证明具有先进性和适用性的", ["强制或者变相强制农业机械生产、销售单位和个人对其生产、销售的农业机械产品进行鉴定的", "强迫或者变相强迫农民和农业生产经营组织购买其指定农业机械产品的", "截留、挪用农业机械购置补贴、燃油补贴资金的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_5717aae8232a_40 (e : Evidence) :
    review check_5717aae8232a_40 e = .matched ↔ supported check_5717aae8232a_40 e :=
  matched_iff check_5717aae8232a_40 e
example : tests check_5717aae8232a_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第五十二条（节选）　违反本条例规定，县级以上人民政府和负有历史文化名城、名镇、名村保护管理职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未组织编制或者未按照法定程序组织编制保护规划的；（二）擅自修改保护规划的；（三）未按照保护规划的要求或者未按照法定程序履行审批职责的；（四）未依法履行保护和监督管理职责，导致历史文化名城、名镇、名村和历史文化街区被濒危警示、撤销称号的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_0e7762a63ea7_52 : Rule := ⟨"违反本条例规定，县级以上人民政府和负有历史文化名城、名镇、名村保护管理职责的部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未组织编制或者未按照法定程序组织编制保护规划的", ["擅自修改保护规划的", "未按照保护规划的要求或者未按照法定程序履行审批职责的", "未依法履行保护和监督管理职责，导致历史文化名城、名镇、名村和历史文化街区被濒危警示、撤销称号的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_0e7762a63ea7_52 (e : Evidence) :
    review check_0e7762a63ea7_52 e = .matched ↔ supported check_0e7762a63ea7_52 e :=
  matched_iff check_0e7762a63ea7_52 e
example : tests check_0e7762a63ea7_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四十九条（节选）　商品房销售管理部门及其工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合商品房预售条件的房地产开发企业不予颁发预售许可证明或者对不符合商品房预售条件的房地产开发企业颁发预售许可证明的；（二）发现商品房销售违法行为不予查处的；（三）未在规定期限内办理有关许可、备案手续的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_7ee3cbba4920_49 : Rule := ⟨"商品房销售管理部门及其工作人员", "依法给予处分", none, none, .discipline,
    "对符合商品房预售条件的房地产开发企业不予颁发预售许可证明或者对不符合商品房预售条件的房地产开发企业颁发预售许可证明的", ["发现商品房销售违法行为不予查处的", "未在规定期限内办理有关许可、备案手续的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_7ee3cbba4920_49 (e : Evidence) :
    review check_7ee3cbba4920_49 e = .matched ↔ supported check_7ee3cbba4920_49 e :=
  matched_iff check_7ee3cbba4920_49 e
example : tests check_7ee3cbba4920_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第二十五条（节选）　违反本条例，国家安全机关及其工作人员在国家安全技术保卫工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_68e7e3060abe_25 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例，国家安全机关及其工作人员在国家安全技术保卫工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_68e7e3060abe_25 (e : Evidence) :
    review check_68e7e3060abe_25 e = .matched ↔ supported check_68e7e3060abe_25 e :=
  matched_iff check_68e7e3060abe_25 e
example : tests check_68e7e3060abe_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十四条（节选）　县级以上人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制、修改土地整治规划和计划的；（二）未按照规定进行土地整治项目竣工验收或者在验收过程中弄虚作假的；（三）未按照规定拨付、使用土地整治资金的；（四）未按照规定履行监督、检查职责的；（五）未按照规定使用、交易或者骗取有关土地指标的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_e93f5c3223c4_44 : Rule := ⟨"县级以上人民政府、有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定编制、修改土地整治规划和计划的", ["未按照规定进行土地整治项目竣工验收或者在验收过程中弄虚作假的", "未按照规定拨付、使用土地整治资金的", "未按照规定履行监督、检查职责的", "未按照规定使用、交易或者骗取有关土地指标的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_e93f5c3223c4_44 (e : Evidence) :
    review check_e93f5c3223c4_44 e = .matched ↔ supported check_e93f5c3223c4_44 e :=
  matched_iff check_e93f5c3223c4_44 e
example : tests check_e93f5c3223c4_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七十二条（节选）　各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，在土壤污染防治工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_3bab600ae07f_72 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，在土壤污染防治工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3bab600ae07f_72 (e : Evidence) :
    review check_3bab600ae07f_72 e = .matched ↔ supported check_3bab600ae07f_72 e :=
  matched_iff check_3bab600ae07f_72 e
example : tests check_3bab600ae07f_72 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第五十六条（节选）　违反本条例规定，县级以上人民政府及其有关部门、地方金融监管机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的申请人准予许可或者超越法定职权作出准予许可决定的；（二）对符合法定条件的申请人不予许可的；（三）未按照规定采取金融监管措施情节严重的；（四）对违法行为不依法进行查处的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_071ecaa0feff_56 : Rule := ⟨"违反本条例规定，县级以上人民政府及其有关部门、地方金融监管机构", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对不符合法定条件的申请人准予许可或者超越法定职权作出准予许可决定的", ["对符合法定条件的申请人不予许可的", "未按照规定采取金融监管措施情节严重的", "对违法行为不依法进行查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_071ecaa0feff_56 (e : Evidence) :
    review check_071ecaa0feff_56 e = .matched ↔ supported check_071ecaa0feff_56 e :=
  matched_iff check_071ecaa0feff_56 e
example : tests check_071ecaa0feff_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七十条（节选）　城乡规划主管部门的工作人员违反本条例规定，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定程序对城乡规划确定的建设用地范围之外的建设项目作出规划许可的；（二）未依法将规划许可有关内容进行公告的；（三）违反法定程序办理规划许可变更手续的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_7633544400d9_70 : Rule := ⟨"城乡规划主管部门的工作人员违反本条例规定，", "依法给予处分", none, none, .discipline,
    "违反法定程序对城乡规划确定的建设用地范围之外的建设项目作出规划许可的", ["未依法将规划许可有关内容进行公告的", "违反法定程序办理规划许可变更手续的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_7633544400d9_70 (e : Evidence) :
    review check_7633544400d9_70 e = .matched ↔ supported check_7633544400d9_70 e :=
  matched_iff check_7633544400d9_70 e
example : tests check_7633544400d9_70 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第五十条（节选）　违反本条例规定，有关单位有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定收集、汇聚、治理、共享、开放公共数据的；（二）未经审核，开发、购买政务信息系统的；（三）未经审核，利用财政资金购买非公共数据的；（四）未依法履行数据安全相关职责的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_039a7bf182e0_50 : Rule := ⟨"违反本条例规定，有关单位", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定收集、汇聚、治理、共享、开放公共数据的", ["未经审核，开发、购买政务信息系统的", "未经审核，利用财政资金购买非公共数据的", "未依法履行数据安全相关职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_039a7bf182e0_50 (e : Evidence) :
    review check_039a7bf182e0_50 e = .matched ↔ supported check_039a7bf182e0_50 e :=
  matched_iff check_039a7bf182e0_50 e
example : tests check_039a7bf182e0_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十六条（节选）　各级人民政府、负有生态环境保护监督管理职责的部门、机构在大气污染防治工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_3a96df763123_46 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、负有生态环境保护监督管理职责的部门、机构在大气污染防治工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_3a96df763123_46 (e : Evidence) :
    review check_3a96df763123_46 e = .matched ↔ supported check_3a96df763123_46 e :=
  matched_iff check_3a96df763123_46 e
example : tests check_3a96df763123_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十三条（节选）　各级人民政府工作人员和其他国家机关工作人员有下列情形之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）包庇、放纵产品生产、销售中违反本办法规定行为的；（二）向从事违反本办法规定的生产、销售活动的当事人通风报信，帮助其逃避查处的；（三）阻挠、干预产品质量技术监督部门或者工商行政管理部门依法对产品生产、销售中违反本办法规定的行为进行查处，造成严重后果的。
列举行为行政处分核对
-/
def check_cc2341f87d88_33 : Rule := ⟨"各级人民政府工作人员和其他国家机关工作人员", "依法给予行政处分", none, none, .administrative,
    "包庇、放纵产品生产、销售中违反本办法规定行为的", ["向从事违反本办法规定的生产、销售活动的当事人通风报信，帮助其逃避查处的", "阻挠、干预产品质量技术监督部门或者工商行政管理部门依法对产品生产、销售中违反本办法规定的行为进行查处，造成严重后果的"]⟩
theorem rule_cc2341f87d88_33 (e : Evidence) :
    review check_cc2341f87d88_33 e = .matched ↔ supported check_cc2341f87d88_33 e :=
  matched_iff check_cc2341f87d88_33 e
example : tests check_cc2341f87d88_33 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第四十一条（节选）　渔业行政主管部门和其所属的渔政监督管理机构及其工作人员违反本办法规定，有下列行为之一的，由有关行政机关依法对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）滥用职权、徇私舞弊、玩忽职守、不履行法定义务的；（二）违法分配捕捞限额指标的；（三）违法核发捕捞许可证的；（四）违法从事渔业生产经营活动的；（五）刁难当事人或者收受贿赂的。
列举行为行政处分核对
-/
def check_18009cbf8e22_41 : Rule := ⟨"渔业行政主管部门和其所属的渔政监督管理机构及其工作人员违反本办法规定，", "由有关行政机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", some "有关行政机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "滥用职权、徇私舞弊、玩忽职守、不履行法定义务的", ["违法分配捕捞限额指标的", "违法核发捕捞许可证的", "违法从事渔业生产经营活动的", "刁难当事人或者收受贿赂的"]⟩
theorem rule_18009cbf8e22_41 (e : Evidence) :
    review check_18009cbf8e22_41 e = .matched ↔ supported check_18009cbf8e22_41 e :=
  matched_iff check_18009cbf8e22_41 e
example : tests check_18009cbf8e22_41 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门、无线电管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法作出行政许可决定的；（二）未履行监督检查职责或者发现违法行为未予查处的；（三）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_64bbfdf49564_54 : Rule := ⟨"县级以上人民政府及其有关部门、无线电管理机构", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法作出行政许可决定的", ["未履行监督检查职责或者发现违法行为未予查处的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_64bbfdf49564_54 (e : Evidence) :
    review check_64bbfdf49564_54 e = .matched ↔ supported check_64bbfdf49564_54 e :=
  matched_iff check_64bbfdf49564_54 e
example : tests check_64bbfdf49564_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第五十九条（节选）　违反本条例规定，住房城乡建设主管部门和有关部门有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、挪用建筑节能资金和公共建筑超标准耗能加价费的；（二）对违反建筑节能法律、法规的行为不依法进行查处的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_0962f592862f_59 : Rule := ⟨"违反本条例规定，住房城乡建设主管部门和有关部门", "对负有责任的主管人员和其他直接责任人员依法给予处分", none, some "负有责任的主管人员和其他直接责任人员", .discipline,
    "截留、挪用建筑节能资金和公共建筑超标准耗能加价费的", ["对违反建筑节能法律、法规的行为不依法进行查处的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_0962f592862f_59 (e : Evidence) :
    review check_0962f592862f_59 e = .matched ↔ supported check_0962f592862f_59 e :=
  matched_iff check_0962f592862f_59 e
example : tests check_0962f592862f_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第三十四条（节选）　各级人民政府、气象主管机构和其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照气象灾害防御方案或者气象灾害应急预案的要求采取必要措施、履行有关职责的；（二）不及时提供防御气象灾害所需的气象和水情、旱情、灾情等信息，造成严重后果的；（三）因玩忽职守导致重大漏报、错报气象灾害信息的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_be091daf549b_34 : Rule := ⟨"各级人民政府、气象主管机构和其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照气象灾害防御方案或者气象灾害应急预案的要求采取必要措施、履行有关职责的", ["不及时提供防御气象灾害所需的气象和水情、旱情、灾情等信息，造成严重后果的", "因玩忽职守导致重大漏报、错报气象灾害信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_be091daf549b_34 (e : Evidence) :
    review check_be091daf549b_34 e = .matched ↔ supported check_be091daf549b_34 e :=
  matched_iff check_be091daf549b_34 e
example : tests check_be091daf549b_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）不按照规定履行水土保持监测职责的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_30cb59a90895_56 : Rule := ⟨"县级以上人民政府及其有关部门", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "不按照规定履行水土保持监测职责的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_30cb59a90895_56 (e : Evidence) :
    review check_30cb59a90895_56 e = .matched ↔ supported check_30cb59a90895_56 e :=
  matched_iff check_30cb59a90895_56 e
example : tests check_30cb59a90895_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第五十五条（节选）　违反本条例规定，县级以上人民政府自然资源主管部门或者其他有关部门、单位及其工作人员有下列情形之一的，对直接负责的主管人员和其他责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实施行政许可的；（二）发现违法行为或者接到对违法行为的举报后，未按照规定处理的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_c01ec17fe3ce_55 : Rule := ⟨"违反本条例规定，县级以上人民政府自然资源主管部门或者其他有关部门、单位及其工作人员", "对直接负责的主管人员和其他责任人员，依法给予处分", none, some "直接负责的主管人员和其他责任人员", .discipline,
    "未依法实施行政许可的", ["发现违法行为或者接到对违法行为的举报后，未按照规定处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_c01ec17fe3ce_55 (e : Evidence) :
    review check_c01ec17fe3ce_55 e = .matched ↔ supported check_c01ec17fe3ce_55 e :=
  matched_iff check_c01ec17fe3ce_55 e
example : tests check_c01ec17fe3ce_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四十一条（节选）　县级以上人民政府及其海洋行政主管部门或者其他有关部门，在海域使用监督管理工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自改变海洋功能区划确定的海域功能的；（二）对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的；（三）违反本条例规定颁发海域使用权证书的；（四）发现违法行为不予查处的；（五）不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_26f07fd0c6c7_41 : Rule := ⟨"县级以上人民政府及其海洋行政主管部门或者其他有关部门，在海域使用监督管理工作中，", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "擅自改变海洋功能区划确定的海域功能的", ["对符合法定条件的海域使用申请不予受理或者对不予批准的海域使用申请未依法说明理由的", "违反本条例规定颁发海域使用权证书的", "发现违法行为不予查处的", "不按照国家和省的规定收取和减免海域使用金以及截留、挪用、私分或者变相私分海域使用金的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_26f07fd0c6c7_41 (e : Evidence) :
    review check_26f07fd0c6c7_41 e = .matched ↔ supported check_26f07fd0c6c7_41 e :=
  matched_iff check_26f07fd0c6c7_41 e
example : tests check_26f07fd0c6c7_41 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第八十一条（节选）　县级以上人民政府、有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）应当受理消费者投诉未依法受理的；（二）受理消费者投诉后，未在法定期限内办理的；（三）处理消费者投诉过程中发现违法行为未依法处理的；（四）在调解消费争议时，向消费者或者经营者收取或者变相收取费用的；（五）未履行法定抽查检验职责的；（六）发现并认定商品或者服务存在缺陷，可能危害消费者人身、财产安全，未及时责令经营者采取停止销售等措施的；（七）包庇经营者侵害消费者合法权益行为的；（八）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_4ff885f9e29d_81 : Rule := ⟨"县级以上人民政府、有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "应当受理消费者投诉未依法受理的", ["受理消费者投诉后，未在法定期限内办理的", "处理消费者投诉过程中发现违法行为未依法处理的", "在调解消费争议时，向消费者或者经营者收取或者变相收取费用的", "未履行法定抽查检验职责的", "发现并认定商品或者服务存在缺陷，可能危害消费者人身、财产安全，未及时责令经营者采取停止销售等措施的", "包庇经营者侵害消费者合法权益行为的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_4ff885f9e29d_81 (e : Evidence) :
    review check_4ff885f9e29d_81 e = .matched ↔ supported check_4ff885f9e29d_81 e :=
  matched_iff check_4ff885f9e29d_81 e
example : tests check_4ff885f9e29d_81 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第三十三条（节选）　爱国卫生执法人员滥用职权、徇私舞弊的，由县级以上卫生行政部门给予行政处分；
履职行为行政处分核对
-/
def check_ed99be269c28_33 : Rule := ⟨"", "由县级以上卫生行政部门给予行政处分", some "县级以上卫生行政部门", none, .administrative,
    "爱国卫生执法人员滥用职权、徇私舞弊的", []⟩
theorem rule_ed99be269c28_33 (e : Evidence) :
    review check_ed99be269c28_33 e = .matched ↔ supported check_ed99be269c28_33 e :=
  matched_iff check_ed99be269c28_33 e
example : tests check_ed99be269c28_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八十二条（节选）　物业主管部门、街道办事处、乡镇人民政府和其他有关部门的工作人员在物业管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定筹备、组织召开业主大会会议的；（二）未按照本条例规定召集或者参加物业管理联席会议的；（三）发现违法行为或者接到违法行为报告、投诉不及时作出处理的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_4a45af942e52_82 : Rule := ⟨"物业主管部门、街道办事处、乡镇人民政府和其他有关部门的工作人员在物业管理工作中，", "依法给予处分", none, none, .discipline,
    "未按照本条例规定筹备、组织召开业主大会会议的", ["未按照本条例规定召集或者参加物业管理联席会议的", "发现违法行为或者接到违法行为报告、投诉不及时作出处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_4a45af942e52_82 (e : Evidence) :
    review check_4a45af942e52_82 e = .matched ↔ supported check_4a45af942e52_82 e :=
  matched_iff check_4a45af942e52_82 e
example : tests check_4a45af942e52_82 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第五十五条（节选）　电力管理部门和其他有关部门的工作人员在电力设施和电能保护监督管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定的条件和程序实施行政许可的；（二）对于受理的举报、投诉案件，未按照规定及时处理的；（三）泄露检查中知悉的商业秘密或者举报人情况的；（四）将收缴、罚没的财物据为己有的；（五）发现违法行为不予查处的；（六）利用职权侵害他人合法权益的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_eb386d22c9e8_55 : Rule := ⟨"电力管理部门和其他有关部门的工作人员在电力设施和电能保护监督管理工作中，", "依法给予处分", none, none, .discipline,
    "违反规定的条件和程序实施行政许可的", ["对于受理的举报、投诉案件，未按照规定及时处理的", "泄露检查中知悉的商业秘密或者举报人情况的", "将收缴、罚没的财物据为己有的", "发现违法行为不予查处的", "利用职权侵害他人合法权益的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_eb386d22c9e8_55 (e : Evidence) :
    review check_eb386d22c9e8_55 e = .matched ↔ supported check_eb386d22c9e8_55 e :=
  matched_iff check_eb386d22c9e8_55 e
example : tests check_eb386d22c9e8_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四十六条（节选）　违反本条例规定，县级以上人民政府有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实施行政许可的；（二）发现违法行为未按照规定查处的；（三）对应当组织排除的管道外部安全隐患不及时组织排除的；（四）接到报告或者举报未按照规定及时处理的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f8adb0b432aa_46 : Rule := ⟨"违反本条例规定，县级以上人民政府有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法实施行政许可的", ["发现违法行为未按照规定查处的", "对应当组织排除的管道外部安全隐患不及时组织排除的", "接到报告或者举报未按照规定及时处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f8adb0b432aa_46 (e : Evidence) :
    review check_f8adb0b432aa_46 e = .matched ↔ supported check_f8adb0b432aa_46 e :=
  matched_iff check_f8adb0b432aa_46 e
example : tests check_f8adb0b432aa_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第五十九条（节选）　违反本条例规定，公共信用信息机构、公共信用信息提供单位或者县级以上人民政府其他有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）虚构、篡改、违规删除公共信用信息的；（二）泄露涉及国家秘密、商业秘密、个人隐私的公共信用信息的；（三）未经信用主体授权擅自将非公开的公共信用信息提供给第三方使用的；（四）未按照规定撤销、变更失信信息或者处理异议申请的；（五）失信信息披露期限届满，未将该信息从相关网站删除且继续对外公示或者提供查询的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f9a29fdd18d4_59 : Rule := ⟨"违反本条例规定，公共信用信息机构、公共信用信息提供单位或者县级以上人民政府其他有关部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "虚构、篡改、违规删除公共信用信息的", ["泄露涉及国家秘密、商业秘密、个人隐私的公共信用信息的", "未经信用主体授权擅自将非公开的公共信用信息提供给第三方使用的", "未按照规定撤销、变更失信信息或者处理异议申请的", "失信信息披露期限届满，未将该信息从相关网站删除且继续对外公示或者提供查询的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f9a29fdd18d4_59 (e : Evidence) :
    review check_f9a29fdd18d4_59 e = .matched ↔ supported check_f9a29fdd18d4_59 e :=
  matched_iff check_f9a29fdd18d4_59 e
example : tests check_f9a29fdd18d4_59 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十九条（节选）　违反本条例规定，各级人民政府和有关部门的工作人员以及科学技术协会工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）阻挠、妨碍科学技术协会依法开展活动的；（二）贪污、侵占、挪用或者非法调拨科学技术协会及其所属学会、协会、研究会和其他有关单位的经费和财产的；（三）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_cdb8732df41e_29 : Rule := ⟨"违反本条例规定，各级人民政府和有关部门的工作人员以及科学技术协会工作人员，", "依法给予处分", none, none, .discipline,
    "阻挠、妨碍科学技术协会依法开展活动的", ["贪污、侵占、挪用或者非法调拨科学技术协会及其所属学会、协会、研究会和其他有关单位的经费和财产的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_cdb8732df41e_29 (e : Evidence) :
    review check_cdb8732df41e_29 e = .matched ↔ supported check_cdb8732df41e_29 e :=
  matched_iff check_cdb8732df41e_29 e
example : tests check_cdb8732df41e_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门的工作人员在节约用水工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_227739402b9a_46 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府及其有关部门的工作人员在节约用水工作中，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_227739402b9a_46 (e : Evidence) :
    review check_227739402b9a_46 e = .matched ↔ supported check_227739402b9a_46 e :=
  matched_iff check_227739402b9a_46 e
example : tests check_227739402b9a_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第四十一条（节选）　市场监督管理部门及其工作人员有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按规定的条件、程序办理考核、批准事项的；（二）对举报的计量违法行为不按规定及时处理的；（三）在监督检查中超过规定数量抽取样品或者不按规定退还样品的；（四）对经检验合格的同一企业的同一产品进行重复检查的；（五）不按照国家或者省有关规定收取费用的；（六）未依法履行其他职责并造成严重后果的。
列举行为处分核对
-/
def check_aa7b921a7565_41 : Rule := ⟨"市场监督管理部门及其工作人员", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "不按规定的条件、程序办理考核、批准事项的", ["对举报的计量违法行为不按规定及时处理的", "在监督检查中超过规定数量抽取样品或者不按规定退还样品的", "对经检验合格的同一企业的同一产品进行重复检查的", "不按照国家或者省有关规定收取费用的", "未依法履行其他职责并造成严重后果的"]⟩
theorem rule_aa7b921a7565_41 (e : Evidence) :
    review check_aa7b921a7565_41 e = .matched ↔ supported check_aa7b921a7565_41 e :=
  matched_iff check_aa7b921a7565_41 e
example : tests check_aa7b921a7565_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第六十六条（节选）　县级以上人民政府交通运输主管部门和其他有关部门工作人员在道路运输监督管理中有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依照本条例规定的条件、程序和期限实施行政许可的；（二）参与或者变相参与道路运输经营以及道路运输相关业务的；（三）发现违法行为不及时查处的；（四）违反规定拦截、检查正常行驶的道路运输车辆的；（五）违法扣留运输车辆、车辆营运证的；（六）索取、收受他人财物，或者谋取其他利益的；（七）没有法定的行政处罚、收费依据或者违反法定标准进行罚款、收费的；（八）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9086c9792e3b_66 : Rule := ⟨"县级以上人民政府交通运输主管部门和其他有关部门工作人员在道路运输监督管理中", "依法给予处分", none, none, .discipline,
    "不依照本条例规定的条件、程序和期限实施行政许可的", ["参与或者变相参与道路运输经营以及道路运输相关业务的", "发现违法行为不及时查处的", "违反规定拦截、检查正常行驶的道路运输车辆的", "违法扣留运输车辆、车辆营运证的", "索取、收受他人财物，或者谋取其他利益的", "没有法定的行政处罚、收费依据或者违反法定标准进行罚款、收费的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9086c9792e3b_66 (e : Evidence) :
    review check_9086c9792e3b_66 e = .matched ↔ supported check_9086c9792e3b_66 e :=
  matched_iff check_9086c9792e3b_66 e
example : tests check_9086c9792e3b_66 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第五十一条（节选）　违反本条例规定，县级以上人民政府和负有风景名胜区管理职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反风景名胜区规划在风景名胜区内设立各类开发区的；（二）风景名胜区自设立之日起未在二年内完成风景名胜区总体规划编制的；（三）选择不具有相应资质等级的单位编制风景名胜区规划的；（四）风景名胜区规划批准前或者未经风景名胜区管理机构审核，批准在风景名胜区内进行建设活动的；（五）擅自修改风景名胜区规划的；（六）未依法履行监督管理职责，导致风景名胜区被撤销的；（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_9e65b85b63f3_51 : Rule := ⟨"违反本条例规定，县级以上人民政府和负有风景名胜区管理职责的部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反风景名胜区规划在风景名胜区内设立各类开发区的", ["风景名胜区自设立之日起未在二年内完成风景名胜区总体规划编制的", "选择不具有相应资质等级的单位编制风景名胜区规划的", "风景名胜区规划批准前或者未经风景名胜区管理机构审核，批准在风景名胜区内进行建设活动的", "擅自修改风景名胜区规划的", "未依法履行监督管理职责，导致风景名胜区被撤销的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_9e65b85b63f3_51 (e : Evidence) :
    review check_9e65b85b63f3_51 e = .matched ↔ supported check_9e65b85b63f3_51 e :=
  matched_iff check_9e65b85b63f3_51 e
example : tests check_9e65b85b63f3_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第五十二条（节选）　违反本条例规定，风景名胜区管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）超过最大承载量接纳游客的；（二）未设置风景名胜区标志和路标、安全警示等标牌的；（三）将风景名胜区门票交由企业、其他组织或者个人出售的；（四）从事以营利为目的的经营活动的；（五）将规划、管理和监督等行政管理职能委托给企业或者个人行使的；（六）允许风景名胜区管理机构的工作人员在风景名胜区内从事经营活动或者在企业兼职的；（七）审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的；（八）发现违法行为不予查处的；（九）其他未依法履行风景名胜区保护、管理职责的行为。
列举行为处分核对
-/
def check_9e65b85b63f3_52 : Rule := ⟨"违反本条例规定，风景名胜区管理机构", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "超过最大承载量接纳游客的", ["未设置风景名胜区标志和路标、安全警示等标牌的", "将风景名胜区门票交由企业、其他组织或者个人出售的", "从事以营利为目的的经营活动的", "将规划、管理和监督等行政管理职能委托给企业或者个人行使的", "允许风景名胜区管理机构的工作人员在风景名胜区内从事经营活动或者在企业兼职的", "审核同意在风景名胜区内进行不符合风景名胜区规划的建设活动的", "发现违法行为不予查处的", "其他未依法履行风景名胜区保护、管理职责的行为"]⟩
theorem rule_9e65b85b63f3_52 (e : Evidence) :
    review check_9e65b85b63f3_52 e = .matched ↔ supported check_9e65b85b63f3_52 e :=
  matched_iff check_9e65b85b63f3_52 e
example : tests check_9e65b85b63f3_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
