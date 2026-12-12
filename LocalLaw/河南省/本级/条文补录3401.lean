import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第三十二条（节选）　违反本条例规定，县级以上人民政府及其有关部门有下列行为之一的，由其上级政府或主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反景区规划设立各类开发区、工矿企业的；（二）擅自修改景区规划的；（三）违反景区规划，擅自批准建设、开采活动的；（四）不依法履行监督管理职责的其他行为。
列举行为行政处分核对
-/
def check_9d14d090eaf7_32 : Rule := ⟨"违反本条例规定，县级以上人民政府及其有关部门", "由其上级政府或主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", some "其上级政府或主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "违反景区规划设立各类开发区、工矿企业的", ["擅自修改景区规划的", "违反景区规划，擅自批准建设、开采活动的", "不依法履行监督管理职责的其他行为"]⟩
theorem rule_9d14d090eaf7_32 (e : Evidence) :
    review check_9d14d090eaf7_32 e = .matched ↔ supported check_9d14d090eaf7_32 e :=
  matched_iff check_9d14d090eaf7_32 e
example : tests check_9d14d090eaf7_32 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十六条（节选）　劳动行政部门或有关部门工作人员在协调处理集体合同争议或审查集体合同过程中，滥用职权、玩忽职守的，由劳动行政部门或有关部门给予行政处分。
履职行为行政处分核对
-/
def check_7badb2e6bccf_36 : Rule := ⟨"", "由劳动行政部门或有关部门给予行政处分", some "劳动行政部门或有关部门", none, .administrative,
    "劳动行政部门或有关部门工作人员在协调处理集体合同争议或审查集体合同过程中，滥用职权、玩忽职守的", []⟩
theorem rule_7badb2e6bccf_36 (e : Evidence) :
    review check_7badb2e6bccf_36 e = .matched ↔ supported check_7badb2e6bccf_36 e :=
  matched_iff check_7badb2e6bccf_36 e
example : tests check_7badb2e6bccf_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第四十五条（节选）　供销合作社工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；
履职行为处分核对
-/
def check_c61d383ebe2d_45 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "供销合作社工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c61d383ebe2d_45 (e : Evidence) :
    review check_c61d383ebe2d_45 e = .matched ↔ supported check_c61d383ebe2d_45 e :=
  matched_iff check_c61d383ebe2d_45 e
example : tests check_c61d383ebe2d_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十八条（节选）　国家机关工作人员在科技成果转化工作中有下列情形之一的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任:（一）不履行法定职责，阻碍科技成果转化活动，造成严重后果的；（二）泄露科技成果转化涉及的国家秘密或者他人的商业秘密的；（三）截留、挪用、贪污科技成果转化财政性资金的；（四）包庇他人骗取科技成果转化奖励资金的；（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_42ea0b1b1720_48 : Rule := ⟨"国家机关工作人员在科技成果转化工作中", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "不履行法定职责，阻碍科技成果转化活动，造成严重后果的", ["泄露科技成果转化涉及的国家秘密或者他人的商业秘密的", "截留、挪用、贪污科技成果转化财政性资金的", "包庇他人骗取科技成果转化奖励资金的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_42ea0b1b1720_48 (e : Evidence) :
    review check_42ea0b1b1720_48 e = .matched ↔ supported check_42ea0b1b1720_48 e :=
  matched_iff check_42ea0b1b1720_48 e
example : tests check_42ea0b1b1720_48 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十八条（节选）　国家工作人员违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按规定条件、标准或者程序认定高新技术产业发展项目或者高新技术企业资格的；（二）违反规定审批专项资金或者其他扶持资金的；（三）违反规定实施检查的；（四）利用职权徇私舞弊，谋取非法利益的；（五）其他违法行使职权的行为。
列举行为行政处分核对
-/
def check_5e5278600723_58 : Rule := ⟨"国家工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未按规定条件、标准或者程序认定高新技术产业发展项目或者高新技术企业资格的", ["违反规定审批专项资金或者其他扶持资金的", "违反规定实施检查的", "利用职权徇私舞弊，谋取非法利益的", "其他违法行使职权的行为"]⟩
theorem rule_5e5278600723_58 (e : Evidence) :
    review check_5e5278600723_58 e = .matched ↔ supported check_5e5278600723_58 e :=
  matched_iff check_5e5278600723_58 e
example : tests check_5e5278600723_58 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第八十条（节选）　县级以上人民政府有关主管部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可、行政处罚、行政强制；（二）不依法履行监督管理职责，造成不良后果或者影响；（三）索取、收受他人财物，或者谋取其他利益；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_35f68b6191dd_80 : Rule := ⟨"县级以上人民政府有关主管部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违法实施行政许可、行政处罚、行政强制", ["不依法履行监督管理职责，造成不良后果或者影响", "索取、收受他人财物，或者谋取其他利益", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_35f68b6191dd_80 (e : Evidence) :
    review check_35f68b6191dd_80 e = .matched ↔ supported check_35f68b6191dd_80 e :=
  matched_iff check_35f68b6191dd_80 e
example : tests check_35f68b6191dd_80 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第四十一条（节选）　县级以上人民政府自然资源主管部门及其他有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合规定的审批事项予以批准的；（二）不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处的；（三）对已经发现的重大地质灾害隐患未及时报告的；（四）对已经发现应当保护的地质遗迹没有采取必要保护措施的；（五）侵占、挪用矿区生态修复费用的；（六）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_c9dd69faef50_41 : Rule := ⟨"县级以上人民政府自然资源主管部门及其他有关部门违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对不符合规定的审批事项予以批准的", ["不履行地质环境保护监督管理职责，发现破坏地质环境的违法行为不予查处的", "对已经发现的重大地质灾害隐患未及时报告的", "对已经发现应当保护的地质遗迹没有采取必要保护措施的", "侵占、挪用矿区生态修复费用的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_c9dd69faef50_41 (e : Evidence) :
    review check_c9dd69faef50_41 e = .matched ↔ supported check_c9dd69faef50_41 e :=
  matched_iff check_c9dd69faef50_41 e
example : tests check_c9dd69faef50_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第四十二条（节选）　住房城乡建设主管部门及有关部门工作人员有下列行为之一的，给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按规定评定房地产开发企业资质等级、核发资质证书的；（二）向不具备商品房预售条件的房地产开发企业发放预售许可证的；（三）在实施房地产开发经营监督管理中谋取私利的；（四）未按规定时限履行职责，给房地产开发企业造成严重损失的；（五）违反规划、土地、园林、消防等法律、法规规定擅自批准建设的；（六）滥用职权，随意处罚当事人的；（七）其他未按本条例规定履行监督管理职责的行为。
列举行为行政处分核对
-/
def check_05959a896a9e_42 : Rule := ⟨"住房城乡建设主管部门及有关部门工作人员", "给予行政处分", none, none, .administrative,
    "未按规定评定房地产开发企业资质等级、核发资质证书的", ["向不具备商品房预售条件的房地产开发企业发放预售许可证的", "在实施房地产开发经营监督管理中谋取私利的", "未按规定时限履行职责，给房地产开发企业造成严重损失的", "违反规划、土地、园林、消防等法律、法规规定擅自批准建设的", "滥用职权，随意处罚当事人的", "其他未按本条例规定履行监督管理职责的行为"]⟩
theorem rule_05959a896a9e_42 (e : Evidence) :
    review check_05959a896a9e_42 e = .matched ↔ supported check_05959a896a9e_42 e :=
  matched_iff check_05959a896a9e_42 e
example : tests check_05959a896a9e_42 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十九条（节选）　违反本条例规定，县级以上人民政府及其城镇排水与污水处理主管部门和其他有关部门及其工作人员，有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可或者办理批准文件的；（二）发现违法行为或者接到对违法行为的举报不予查处的；（三）核发排水许可证后不实施监督检查的；（四）其他未依照本条例履行职责的行为。
列举行为处分核对
-/
def check_3cca5c803ff5_49 : Rule := ⟨"违反本条例规定，县级以上人民政府及其城镇排水与污水处理主管部门和其他有关部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "核发排水许可证后不实施监督检查的", "其他未依照本条例履行职责的行为"]⟩
theorem rule_3cca5c803ff5_49 (e : Evidence) :
    review check_3cca5c803ff5_49 e = .matched ↔ supported check_3cca5c803ff5_49 e :=
  matched_iff check_3cca5c803ff5_49 e
example : tests check_3cca5c803ff5_49 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第三十六条（节选）　从事安阳殷墟保护和监督管理的工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未履行保护职责，造成安阳殷墟文物被盗或者损坏的；（二）未采取保护措施，导致安阳殷墟环境遭受破坏或者历史风貌严重受损的；（三）有其他玩忽职守、徇私舞弊、滥用职权行为的。
列举行为处分核对
-/
def check_76fb7f13717f_36 : Rule := ⟨"从事安阳殷墟保护和监督管理的工作人员", "依法给予处分", none, none, .discipline,
    "未履行保护职责，造成安阳殷墟文物被盗或者损坏的", ["未采取保护措施，导致安阳殷墟环境遭受破坏或者历史风貌严重受损的", "有其他玩忽职守、徇私舞弊、滥用职权行为的"]⟩
theorem rule_76fb7f13717f_36 (e : Evidence) :
    review check_76fb7f13717f_36 e = .matched ↔ supported check_76fb7f13717f_36 e :=
  matched_iff check_76fb7f13717f_36 e
example : tests check_76fb7f13717f_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七十条（节选）　县级以上人民政府自然资源主管部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、程序擅自批准或者修改国土空间规划的；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准使用土地的；（三）违反法定权限、程序进行土地征收的，或者在土地征收工作中故意提供虚假材料或者故意隐瞒真实情况的；（四）在土地开垦、复垦验收中弄虚作假的；（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_c587b7d92cc5_70 : Rule := ⟨"县级以上人民政府自然资源主管部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序擅自批准或者修改国土空间规划的", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准使用土地的", "违反法定权限、程序进行土地征收的，或者在土地征收工作中故意提供虚假材料或者故意隐瞒真实情况的", "在土地开垦、复垦验收中弄虚作假的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_c587b7d92cc5_70 (e : Evidence) :
    review check_c587b7d92cc5_70 e = .matched ↔ supported check_c587b7d92cc5_70 e :=
  matched_iff check_c587b7d92cc5_70 e
example : tests check_c587b7d92cc5_70 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十八条（节选）　文物行政部门及其工作人员有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法实施行政许可或者行政处罚的；（二）发现文物违法行为不予查处的；（三）接到危及文物安全险情的报告不按规定时限赶到现场或者不及时采取措施，造成损失的；（四）非法借用、侵占国有文物的；（五）贪污、挪用文物保护经费的；（六）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_25ba3f7da0ea_58 : Rule := ⟨"文物行政部门及其工作人员", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "违法实施行政许可或者行政处罚的", ["发现文物违法行为不予查处的", "接到危及文物安全险情的报告不按规定时限赶到现场或者不及时采取措施，造成损失的", "非法借用、侵占国有文物的", "贪污、挪用文物保护经费的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_25ba3f7da0ea_58 (e : Evidence) :
    review check_25ba3f7da0ea_58 e = .matched ↔ supported check_25ba3f7da0ea_58 e :=
  matched_iff check_25ba3f7da0ea_58 e
example : tests check_25ba3f7da0ea_58 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十三条（节选）　社会保险行政部门工作人员有下列情形之一，依法给予处分；构成犯罪的，依法追究刑事责任：（一）无正当理由不受理工伤认定申请，或者弄虚作假将不符合工伤条件的人员认定为工伤职工的；（二）未妥善保管申请工伤认定的证据材料，致使有关证据灭失的；（三）收受当事人财物的；（四）向工伤认定申请当事人收取工伤认定费用的；（五）拒不纠正错误或者不正当的工伤认定决定的；（六）拒不受理上级指定管辖的工伤认定案件的；（七）无正当理由，未在规定时限内作出工伤认定决定的。
列举行为处分核对
-/
def check_8c347c7af640_53 : Rule := ⟨"社会保险行政部门工作人员", "依法给予处分", none, none, .discipline,
    "无正当理由不受理工伤认定申请，或者弄虚作假将不符合工伤条件的人员认定为工伤职工的", ["未妥善保管申请工伤认定的证据材料，致使有关证据灭失的", "收受当事人财物的", "向工伤认定申请当事人收取工伤认定费用的", "拒不纠正错误或者不正当的工伤认定决定的", "拒不受理上级指定管辖的工伤认定案件的", "无正当理由，未在规定时限内作出工伤认定决定的"]⟩
theorem rule_8c347c7af640_53 (e : Evidence) :
    review check_8c347c7af640_53 e = .matched ↔ supported check_8c347c7af640_53 e :=
  matched_iff check_8c347c7af640_53 e
example : tests check_8c347c7af640_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十九条（节选）　国家工作人员和其他依照法律从事公务的人员在扶贫开发工作中有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）在扶贫开发工作中滥用职权、玩忽职守、徇私舞弊或者有其他不作为、乱作为的；（二）滞留、截留、挤占、挪用、冒领或者贪污扶贫资金的；（三）干扰、阻碍扶贫开发工作的监督检查或者弄虚作假、隐瞒事实真相的；（四）其他不履行或者不正确履行扶贫开发工作职责，对扶贫开发工作造成不良影响的。
列举行为行政处分核对
-/
def check_67d22869f36d_69 : Rule := ⟨"国家工作人员和其他依照法律从事公务的人员在扶贫开发工作中", "依法给予行政处分", none, none, .administrative,
    "在扶贫开发工作中滥用职权、玩忽职守、徇私舞弊或者有其他不作为、乱作为的", ["滞留、截留、挤占、挪用、冒领或者贪污扶贫资金的", "干扰、阻碍扶贫开发工作的监督检查或者弄虚作假、隐瞒事实真相的", "其他不履行或者不正确履行扶贫开发工作职责，对扶贫开发工作造成不良影响的"]⟩
theorem rule_67d22869f36d_69 (e : Evidence) :
    review check_67d22869f36d_69 e = .matched ↔ supported check_67d22869f36d_69 e :=
  matched_iff check_67d22869f36d_69 e
example : tests check_67d22869f36d_69 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十八条（节选）　机关事务管理部门及其他部门工作人员在机关运行保障工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实行政府采购或者招标投标的；（二）挪用、截留、克扣机关后勤服务保障经费的；（三）利用职权谋取私利、贪污受贿的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_adac27b83a11_38 : Rule := ⟨"机关事务管理部门及其他部门工作人员在机关运行保障工作中", "依法给予处分", none, none, .discipline,
    "未依法实行政府采购或者招标投标的", ["挪用、截留、克扣机关后勤服务保障经费的", "利用职权谋取私利、贪污受贿的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_adac27b83a11_38 (e : Evidence) :
    review check_adac27b83a11_38 e = .matched ↔ supported check_adac27b83a11_38 e :=
  matched_iff check_adac27b83a11_38 e
example : tests check_adac27b83a11_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第四十条（节选）　县级以上气象主管机构和有关部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）在气候资源探测、调查、评估、区划及编制气候资源保护规划中弄虚作假的；（二）因玩忽职守导致气候资源信息公报、评估报告、区划成果等出现重大错误的；（三）在气候资源保护范围内批准破坏气候资源建设项目的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_aa763e748043_40 : Rule := ⟨"县级以上气象主管机构和有关部门及其工作人员违反本条例规定，", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "在气候资源探测、调查、评估、区划及编制气候资源保护规划中弄虚作假的", ["因玩忽职守导致气候资源信息公报、评估报告、区划成果等出现重大错误的", "在气候资源保护范围内批准破坏气候资源建设项目的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_aa763e748043_40 (e : Evidence) :
    review check_aa763e748043_40 e = .matched ↔ supported check_aa763e748043_40 e :=
  matched_iff check_aa763e748043_40 e
example : tests check_aa763e748043_40 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第二十五条（节选）　各级人民政府、有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）传播气象预报预警时擅自更改内容和结论，引起社会不良反应或者造成一定影响的；（二）接到气象灾害预警信号后，应当按照各自职责传播而未传播的；（三）接到气象灾害预警信号后，未按照规定采取应对防范措施的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_f6cfb5b52b2d_25 : Rule := ⟨"各级人民政府、有关部门", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "传播气象预报预警时擅自更改内容和结论，引起社会不良反应或者造成一定影响的", ["接到气象灾害预警信号后，应当按照各自职责传播而未传播的", "接到气象灾害预警信号后，未按照规定采取应对防范措施的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_f6cfb5b52b2d_25 (e : Evidence) :
    review check_f6cfb5b52b2d_25 e = .matched ↔ supported check_f6cfb5b52b2d_25 e :=
  matched_iff check_f6cfb5b52b2d_25 e
example : tests check_f6cfb5b52b2d_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第三十条（节选）　水行政主管部门和水文机构的工作人员违反本条例规定，有下列情形之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）漏报、迟报、错报、瞒报重要水情信息；（二）擅自提供未经审定的水文资料；（三）丢失、毁坏或者伪造原始水文监测资料；（四）利用职务上便利收取他人财物、牟取私利；（五）其他滥用职权、玩忽职守行为。
列举行为行政处分核对
-/
def check_458597ad7836_30 : Rule := ⟨"水行政主管部门和水文机构的工作人员违反本条例规定，", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "漏报、迟报、错报、瞒报重要水情信息", ["擅自提供未经审定的水文资料", "丢失、毁坏或者伪造原始水文监测资料", "利用职务上便利收取他人财物、牟取私利", "其他滥用职权、玩忽职守行为"]⟩
theorem rule_458597ad7836_30 (e : Evidence) :
    review check_458597ad7836_30 e = .matched ↔ supported check_458597ad7836_30 e :=
  matched_iff check_458597ad7836_30 e
example : tests check_458597ad7836_30 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第八十四条（节选）　违反本条例第七十二条规定，跨设区的市、县（市）界河流的上下游人民政府及其生态环境、水行政等主管部门对跨行政区域的水污染事故，没有互通情况、采取措施的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_59572cad7cb7_84 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例第七十二条规定，跨设区的市、县（市）界河流的上下游人民政府及其生态环境、水行政等主管部门对跨行政区域的水污染事故，没有互通情况、采取措施的", []⟩
theorem rule_59572cad7cb7_84 (e : Evidence) :
    review check_59572cad7cb7_84 e = .matched ↔ supported check_59572cad7cb7_84 e :=
  matched_iff check_59572cad7cb7_84 e
example : tests check_59572cad7cb7_84 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十八条（节选）　县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职务上的便利收受他人财物、其他好处；（二）玩忽职守、滥用职权、徇私舞弊，对不符合法定条件的单位核发测绘资质证书，对符合法定条件的单位不核发测绘资质证书；（三）不依法履行监督管理职责；（四）发现违法行为不予查处。
列举行为处分核对
-/
def check_8d56befcd458_58 : Rule := ⟨"县级以上人民政府测绘地理信息主管部门或者其他有关部门工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "利用职务上的便利收受他人财物、其他好处", ["玩忽职守、滥用职权、徇私舞弊，对不符合法定条件的单位核发测绘资质证书，对符合法定条件的单位不核发测绘资质证书", "不依法履行监督管理职责", "发现违法行为不予查处"]⟩
theorem rule_8d56befcd458_58 (e : Evidence) :
    review check_8d56befcd458_58 e = .matched ↔ supported check_8d56befcd458_58 e :=
  matched_iff check_8d56befcd458_58 e
example : tests check_8d56befcd458_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第四十二条（节选）　违反本条例规定，县级以上人民政府及有关部门、湿地管理机构有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）在湿地保护范围内违法审批建设项目的；（二）未依法采取湿地保护措施的；（三）发现违反湿地保护规定的行为不依法查处的；（四）对违法造成湿地严重污染制止不力的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_759913f3cad4_42 : Rule := ⟨"违反本条例规定，县级以上人民政府及有关部门、湿地管理机构", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在湿地保护范围内违法审批建设项目的", ["未依法采取湿地保护措施的", "发现违反湿地保护规定的行为不依法查处的", "对违法造成湿地严重污染制止不力的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_759913f3cad4_42 (e : Evidence) :
    review check_759913f3cad4_42 e = .matched ↔ supported check_759913f3cad4_42 e :=
  matched_iff check_759913f3cad4_42 e
example : tests check_759913f3cad4_42 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十八条（节选）　县级以上人民政府煤炭管理部门和其他有关部门的工作人员，有下列情形之一的，由其所在单位、上级主管部门或者监察机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定批准开办煤矿企业的；（二）未依法履行安全生产监管职责的；（三）对煤炭生产、经营活动中的违法行为不依法制止、纠正、处罚的；（四）其他玩忽职守、徇私舞弊、滥用职权的。
列举行为行政处分核对
-/
def check_8ea8d7d183af_38 : Rule := ⟨"县级以上人民政府煤炭管理部门和其他有关部门的工作人员，", "由其所在单位、上级主管部门或者监察机关给予行政处分", some "其所在单位、上级主管部门或者监察机关", none, .administrative,
    "违反规定批准开办煤矿企业的", ["未依法履行安全生产监管职责的", "对煤炭生产、经营活动中的违法行为不依法制止、纠正、处罚的", "其他玩忽职守、徇私舞弊、滥用职权的"]⟩
theorem rule_8ea8d7d183af_38 (e : Evidence) :
    review check_8ea8d7d183af_38 e = .matched ↔ supported check_8ea8d7d183af_38 e :=
  matched_iff check_8ea8d7d183af_38 e
example : tests check_8ea8d7d183af_38 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第五十一条（节选）　各级人民政府及其有关部门未依法履行禁毒工作职责的，对直接负责的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_cfdbd5f9f651_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府及其有关部门未依法履行禁毒工作职责的", []⟩
theorem rule_cfdbd5f9f651_51 (e : Evidence) :
    review check_cfdbd5f9f651_51 e = .matched ↔ supported check_cfdbd5f9f651_51 e :=
  matched_iff check_cfdbd5f9f651_51 e
example : tests check_cfdbd5f9f651_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第六十条（节选）　县级以上人民政府违反本条例规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按时完成政府粮食储备计划；（二）未落实国家和本省粮食收购政策；（三）挤占、截留、挪用粮食风险基金；（四）未按照规定启动粮食应急预案、采取处置措施或者处置不当，造成严重后果。
列举行为处分核对
-/
def check_0ff8642d12ef_60 : Rule := ⟨"县级以上人民政府违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按时完成政府粮食储备计划", ["未落实国家和本省粮食收购政策", "挤占、截留、挪用粮食风险基金", "未按照规定启动粮食应急预案、采取处置措施或者处置不当，造成严重后果"]⟩
theorem rule_0ff8642d12ef_60 (e : Evidence) :
    review check_0ff8642d12ef_60 e = .matched ↔ supported check_0ff8642d12ef_60 e :=
  matched_iff check_0ff8642d12ef_60 e
example : tests check_0ff8642d12ef_60 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第六十一条（节选）　县级以上人民政府粮食和储备主管部门或者其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定履行监督检查职责，对违法行为不及时制止和处理；（二）未按照规定及时下达地方政府粮食储备收购、销售计划，造成政府粮食储备计划未落实；（三）未经批准擅自动用各级政府粮食储备；（四）在粮食应急预案启动后未按照规定及时采取有效措施，造成严重后果；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_0ff8642d12ef_61 : Rule := ⟨"县级以上人民政府粮食和储备主管部门或者其他有关部门及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定履行监督检查职责，对违法行为不及时制止和处理", ["未按照规定及时下达地方政府粮食储备收购、销售计划，造成政府粮食储备计划未落实", "未经批准擅自动用各级政府粮食储备", "在粮食应急预案启动后未按照规定及时采取有效措施，造成严重后果", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_0ff8642d12ef_61 (e : Evidence) :
    review check_0ff8642d12ef_61 e = .matched ↔ supported check_0ff8642d12ef_61 e :=
  matched_iff check_0ff8642d12ef_61 e
example : tests check_0ff8642d12ef_61 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第四十三条（节选）　违反本条例第三十二条规定，县级以上人民政府统计机构或者有关部门提供、泄露在统计调查中获得的能够识别或者推断单个统计调查对象身份的资料的，对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分。
履职行为处分核对
-/
def check_13b32714f667_43 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分", none, some "负有责任的领导人员和直接责任人员由任免机关或者监察机关", .discipline,
    "违反本条例第三十二条规定，县级以上人民政府统计机构或者有关部门提供、泄露在统计调查中获得的能够识别或者推断单个统计调查对象身份的资料的", []⟩
theorem rule_13b32714f667_43 (e : Evidence) :
    review check_13b32714f667_43 e = .matched ↔ supported check_13b32714f667_43 e :=
  matched_iff check_13b32714f667_43 e
example : tests check_13b32714f667_43 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十八条（节选）　水行政主管部门或者其他有关部门及其工作人员，有下列行为之一的，对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定核定、下达用水计划指标的；（二）未按照本条例规定履行节约用水监督管理职责，造成严重后果的；（三）指定用户购买、使用特定节水型器具的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_4e4c26197269_48 : Rule := ⟨"水行政主管部门或者其他有关部门及其工作人员，", "对负有直接责任的主管人员和其他直接责任人员依法给予处分", none, some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "未按照本条例规定核定、下达用水计划指标的", ["未按照本条例规定履行节约用水监督管理职责，造成严重后果的", "指定用户购买、使用特定节水型器具的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_4e4c26197269_48 (e : Evidence) :
    review check_4e4c26197269_48 e = .matched ↔ supported check_4e4c26197269_48 e :=
  matched_iff check_4e4c26197269_48 e
example : tests check_4e4c26197269_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十七条（节选）　发展改革部门、节能监察机构或者其他有关部门及其工作人员，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合强制性节能标准的固定资产投资项目批准建设的；（二）未依法履行节能监督检查职责或者对应当责令改正和查处的违法行为不制止、不查处，造成严重后果的；（三）违反规定收费、罚款的；（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举行为处分核对
-/
def check_2c3736ee30c7_47 : Rule := ⟨"发展改革部门、节能监察机构或者其他有关部门及其工作人员，", "依法给予处分", none, none, .discipline,
    "对不符合强制性节能标准的固定资产投资项目批准建设的", ["未依法履行节能监督检查职责或者对应当责令改正和查处的违法行为不制止、不查处，造成严重后果的", "违反规定收费、罚款的", "有其他玩忽职守、滥用职权、徇私舞弊行为的"]⟩
theorem rule_2c3736ee30c7_47 (e : Evidence) :
    review check_2c3736ee30c7_47 e = .matched ↔ supported check_2c3736ee30c7_47 e :=
  matched_iff check_2c3736ee30c7_47 e
example : tests check_2c3736ee30c7_47 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三十九条（节选）　县级以上人民政府文化和旅游主管部门和其他有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、挪用和挤占豫剧保护传承发展相关经费；（二）非法占有、损毁豫剧相关实物、场所；（三）其他滥用职权、玩忽职守和徇私舞弊的行为。
列举行为处分核对
-/
def check_53b46cfad359_39 : Rule := ⟨"县级以上人民政府文化和旅游主管部门和其他有关部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "截留、挪用和挤占豫剧保护传承发展相关经费", ["非法占有、损毁豫剧相关实物、场所", "其他滥用职权、玩忽职守和徇私舞弊的行为"]⟩
theorem rule_53b46cfad359_39 (e : Evidence) :
    review check_53b46cfad359_39 e = .matched ↔ supported check_53b46cfad359_39 e :=
  matched_iff check_53b46cfad359_39 e
example : tests check_53b46cfad359_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十四条（节选）　行政机关及其工作人员违反本条例，有下列行为之一的，对负有直接责任的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）向务工人员或者用人单位非法收取费用的；（二）不履行法定职责致使务工人员合法权益受到损害的；（三）侵害务工人员人身和财产权利的。
列举行为处分核对
-/
def check_22cf6d0080c0_44 : Rule := ⟨"行政机关及其工作人员违反本条例，", "对负有直接责任的主管人员和直接责任人员依法给予处分", none, some "负有直接责任的主管人员和直接责任人员", .discipline,
    "向务工人员或者用人单位非法收取费用的", ["不履行法定职责致使务工人员合法权益受到损害的", "侵害务工人员人身和财产权利的"]⟩
theorem rule_22cf6d0080c0_44 (e : Evidence) :
    review check_22cf6d0080c0_44 e = .matched ↔ supported check_22cf6d0080c0_44 e :=
  matched_iff check_22cf6d0080c0_44 e
example : tests check_22cf6d0080c0_44 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第六十七条（节选）　违反本条例规定，县级以上人民政府有关主管部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法履行行政许可职责；（二）参与或者变相参与道路运输经营以及道路运输相关业务；（三）违反规定拦截、检查正常行驶的道路运输车辆；（四）违法扣押道路运输车辆；（五）索取、收受他人财物，或者谋取其他利益；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_aaf8dcfed04b_67 : Rule := ⟨"违反本条例规定，县级以上人民政府有关主管部门及其工作人员", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "不依法履行行政许可职责", ["参与或者变相参与道路运输经营以及道路运输相关业务", "违反规定拦截、检查正常行驶的道路运输车辆", "违法扣押道路运输车辆", "索取、收受他人财物，或者谋取其他利益", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_aaf8dcfed04b_67 (e : Evidence) :
    review check_aaf8dcfed04b_67 e = .matched ↔ supported check_aaf8dcfed04b_67 e :=
  matched_iff check_aaf8dcfed04b_67 e
example : tests check_aaf8dcfed04b_67 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第五十五条（节选）　邮政管理部门或者其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定履行监督检查职责，对违法行为不依法、不及时查处的；（二）未按照规定实施行政许可的；（三）泄露在监督管理工作中知悉的国家秘密、商业秘密、个人隐私的；（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_4bce119aadf3_55 : Rule := ⟨"邮政管理部门或者其他有关部门及其工作人员违反本条例规定，", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "未按照规定履行监督检查职责，对违法行为不依法、不及时查处的", ["未按照规定实施行政许可的", "泄露在监督管理工作中知悉的国家秘密、商业秘密、个人隐私的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_4bce119aadf3_55 (e : Evidence) :
    review check_4bce119aadf3_55 e = .matched ↔ supported check_4bce119aadf3_55 e :=
  matched_iff check_4bce119aadf3_55 e
example : tests check_4bce119aadf3_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第二十五条（节选）　野生植物主管部门工作人员有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）不按规定核发采集证的；（二）不按规定办理野生植物出售、收购批准手续的；（三）不依法履行管理、监督职责，造成野生植物严重破坏的；（四）其他滥用职权、玩忽职守、徇私舞弊的。
列举行为行政处分核对
-/
def check_172c9066cf00_25 : Rule := ⟨"野生植物主管部门工作人员", "依法给予行政处分", none, none, .administrative,
    "不按规定核发采集证的", ["不按规定办理野生植物出售、收购批准手续的", "不依法履行管理、监督职责，造成野生植物严重破坏的", "其他滥用职权、玩忽职守、徇私舞弊的"]⟩
theorem rule_172c9066cf00_25 (e : Evidence) :
    review check_172c9066cf00_25 e = .matched ↔ supported check_172c9066cf00_25 e :=
  matched_iff check_172c9066cf00_25 e
example : tests check_172c9066cf00_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第三十一条（节选）　县级以上人民政府自然资源主管部门和其他有关部门及其工作人员，在露天矿山综合治理和生态修复监督管理工作中，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制规划；（二）未按照规定审批、颁发采矿许可证；（三）发现违法行为未依法查处；（四）其他滥用职权、玩忽职守、徇私舞弊行为。
列举行为处分核对
-/
def check_b8bf1e4c36dc_31 : Rule := ⟨"县级以上人民政府自然资源主管部门和其他有关部门及其工作人员，在露天矿山综合治理和生态修复监督管理工作中，违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照规定编制规划", ["未按照规定审批、颁发采矿许可证", "发现违法行为未依法查处", "其他滥用职权、玩忽职守、徇私舞弊行为"]⟩
theorem rule_b8bf1e4c36dc_31 (e : Evidence) :
    review check_b8bf1e4c36dc_31 e = .matched ↔ supported check_b8bf1e4c36dc_31 e :=
  matched_iff check_b8bf1e4c36dc_31 e
example : tests check_b8bf1e4c36dc_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十四条（节选）　交通运输主管部门、交通运输综合行政执法机构及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定在高速公路上拦截检查行驶车辆的；（二）收缴的罚款不按照规定上缴国库的；（三）违法扣留车辆及其他有效证件的；（四）非法收取他人财物的；（五）违反规定强制指定救援机构进行车辆清障救援的；（六）其他滥用职权、玩忽职守、失职渎职的。
列举行为处分核对
-/
def check_36a9e4726305_54 : Rule := ⟨"交通运输主管部门、交通运输综合行政执法机构及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反规定在高速公路上拦截检查行驶车辆的", ["收缴的罚款不按照规定上缴国库的", "违法扣留车辆及其他有效证件的", "非法收取他人财物的", "违反规定强制指定救援机构进行车辆清障救援的", "其他滥用职权、玩忽职守、失职渎职的"]⟩
theorem rule_36a9e4726305_54 (e : Evidence) :
    review check_36a9e4726305_54 e = .matched ↔ supported check_36a9e4726305_54 e :=
  matched_iff check_36a9e4726305_54 e
example : tests check_36a9e4726305_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十七条（节选）　各级人民政府、黄河河道主管机关或者其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_af5bc69ebd3e_57 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、黄河河道主管机关或者其他有关部门及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_af5bc69ebd3e_57 (e : Evidence) :
    review check_af5bc69ebd3e_57 e = .matched ↔ supported check_af5bc69ebd3e_57 e :=
  matched_iff check_af5bc69ebd3e_57 e
example : tests check_af5bc69ebd3e_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
