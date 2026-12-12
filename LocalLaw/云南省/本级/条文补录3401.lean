import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第三十三条（节选）　国家机关及其工作人员违反本条例擅自改变或者不执行丽江古城保护规划的，对有关负责人和直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_94c6a4fb732b_33 : Rule := ⟨"", "对有关负责人和直接责任人员给予行政处分", none, some "有关负责人和直接责任人员", .administrative,
    "国家机关及其工作人员违反本条例擅自改变或者不执行丽江古城保护规划的", []⟩
theorem rule_94c6a4fb732b_33 (e : Evidence) :
    review check_94c6a4fb732b_33 e = .matched ↔ supported check_94c6a4fb732b_33 e :=
  matched_iff check_94c6a4fb732b_33 e
example : tests check_94c6a4fb732b_33 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十五条（节选）　国家机关及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、程序，擅自批准或者修改国土空间规划；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用；（三）违反法定权限、程序批准占用、征收土地；（四）违法减免耕地开垦费，以及侵占、挪用征收土地补偿费用和其他有关费用；（五）未依法全面履行土地监督检查职责；（六）拒绝、阻碍督查机构依法执行职务；（七）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_05f6355fd45e_65 : Rule := ⟨"国家机关及其工作人员", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序，擅自批准或者修改国土空间规划", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用", "违反法定权限、程序批准占用、征收土地", "违法减免耕地开垦费，以及侵占、挪用征收土地补偿费用和其他有关费用", "未依法全面履行土地监督检查职责", "拒绝、阻碍督查机构依法执行职务", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_05f6355fd45e_65 (e : Evidence) :
    review check_05f6355fd45e_65 e = .matched ↔ supported check_05f6355fd45e_65 e :=
  matched_iff check_05f6355fd45e_65 e
example : tests check_05f6355fd45e_65 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十二条（节选）　国家机关及其工作人员在学校安全工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_97b28c9ae061_52 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在学校安全工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_97b28c9ae061_52 (e : Evidence) :
    review check_97b28c9ae061_52 e = .matched ↔ supported check_97b28c9ae061_52 e :=
  matched_iff check_97b28c9ae061_52 e
example : tests check_97b28c9ae061_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十六条（节选）　各级人民政府、负有安全生产监督管理职责的部门及其工作人员，违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行行政许可职责，造成严重后果的；（二）未依法履行监督管理职责导致发生生产安全事故的；（三）未依法履行生产安全事故应急救援职责，造成严重后果的；（四）对生产安全事故迟报、谎报、瞒报的；（五）阻挠、干涉生产安全事故调查处理或者责任追究的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_2f23ad7f1a9c_56 : Rule := ⟨"各级人民政府、负有安全生产监督管理职责的部门及其工作人员，违反本条例规定，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法履行行政许可职责，造成严重后果的", ["未依法履行监督管理职责导致发生生产安全事故的", "未依法履行生产安全事故应急救援职责，造成严重后果的", "对生产安全事故迟报、谎报、瞒报的", "阻挠、干涉生产安全事故调查处理或者责任追究的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_2f23ad7f1a9c_56 (e : Evidence) :
    review check_2f23ad7f1a9c_56 e = .matched ↔ supported check_2f23ad7f1a9c_56 e :=
  matched_iff check_2f23ad7f1a9c_56 e
example : tests check_2f23ad7f1a9c_56 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第五十二条（节选）　国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的，由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分。
履职行为行政处分核对
-/
def check_8db231baf677_52 : Rule := ⟨"", "由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予行政处分", some "其所在单位或者上级机关", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "国家机关及其工作人员未依法履行职责，对侵害妇女权益的行为未及时制止或者未给予受害妇女必要帮助，造成严重后果的", []⟩
theorem rule_8db231baf677_52 (e : Evidence) :
    review check_8db231baf677_52 e = .matched ↔ supported check_8db231baf677_52 e :=
  matched_iff check_8db231baf677_52 e
example : tests check_8db231baf677_52 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第二十九条（节选）　国家工作人员在保护区管理中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_073a43434952_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在保护区管理中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_073a43434952_29 (e : Evidence) :
    review check_073a43434952_29 e = .matched ↔ supported check_073a43434952_29 e :=
  matched_iff check_073a43434952_29 e
example : tests check_073a43434952_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第四十一条（节选）　国家工作人员在林地保护、管理、开发和利用工作中有下列行为之一的，由其所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自变更林地保护和利用规划的；（二）违法进行林地权属登记、核发林权证的；（三）擅自或者越权审核、审批林地的；（四）有其他玩忽职守、滥用职权、徇私舞弊等行为的。
列举行为处分核对
-/
def check_728fa0ad8392_41 : Rule := ⟨"国家工作人员在林地保护、管理、开发和利用工作中", "由其所在单位或者上级主管部门依法给予处分", some "其所在单位或者上级主管部门", none, .discipline,
    "擅自变更林地保护和利用规划的", ["违法进行林地权属登记、核发林权证的", "擅自或者越权审核、审批林地的", "有其他玩忽职守、滥用职权、徇私舞弊等行为的"]⟩
theorem rule_728fa0ad8392_41 (e : Evidence) :
    review check_728fa0ad8392_41 e = .matched ↔ supported check_728fa0ad8392_41 e :=
  matched_iff check_728fa0ad8392_41 e
example : tests check_728fa0ad8392_41 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第三十三条（节选）　气象主管机构和其他部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在气候资源监测、分析、评估、区划及编制气候资源保护和开发利用规划中弄虚作假的；（二）对应当开展而未开展气候可行性论证的项目予以审批、核准或者备案的；（三）因玩忽职守导致气候资源区划、评估报告、气候公报等出现重大错误的；（四）对违法行为不查处或者查处不力，造成严重后果的；（五）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为处分核对
-/
def check_4ee527aa9bcb_33 : Rule := ⟨"气象主管机构和其他部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在气候资源监测、分析、评估、区划及编制气候资源保护和开发利用规划中弄虚作假的", ["对应当开展而未开展气候可行性论证的项目予以审批、核准或者备案的", "因玩忽职守导致气候资源区划、评估报告、气候公报等出现重大错误的", "对违法行为不查处或者查处不力，造成严重后果的", "其他玩忽职守、滥用职权、徇私舞弊的"]⟩
theorem rule_4ee527aa9bcb_33 (e : Evidence) :
    review check_4ee527aa9bcb_33 e = .matched ↔ supported check_4ee527aa9bcb_33 e :=
  matched_iff check_4ee527aa9bcb_33 e
example : tests check_4ee527aa9bcb_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第三十四条（节选）　气象工作人员和其他有关国家工作人员玩忽职守，导致重大漏报、错报或者贻误公众气象预报、灾害性天气警报等事故，或者丢失、毁坏原始气象探测资料、伪造气象资料的，依法给予行政处分；
履职行为行政处分核对
-/
def check_c062fce615cc_34 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "气象工作人员和其他有关国家工作人员玩忽职守，导致重大漏报、错报或者贻误公众气象预报、灾害性天气警报等事故，或者丢失、毁坏原始气象探测资料、伪造气象资料的", []⟩
theorem rule_c062fce615cc_34 (e : Evidence) :
    review check_c062fce615cc_34 e = .matched ↔ supported check_c062fce615cc_34 e :=
  matched_iff check_c062fce615cc_34 e
example : tests check_c062fce615cc_34 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十九条（节选）　县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bef07a7c59a9_39 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_bef07a7c59a9_39 (e : Evidence) :
    review check_bef07a7c59a9_39 e = .matched ↔ supported check_bef07a7c59a9_39 e :=
  matched_iff check_bef07a7c59a9_39 e
example : tests check_bef07a7c59a9_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第二十三条（节选）　国家机关和其他有关部门工作人员在纳西族东巴文化保护工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位、监察机关或者上级主管部门依法给予处分。
履职行为处分核对
-/
def check_74fbb3b67dc7_23 : Rule := ⟨"", "由其所在单位、监察机关或者上级主管部门依法给予处分", some "其所在单位、监察机关或者上级主管部门", none, .discipline,
    "国家机关和其他有关部门工作人员在纳西族东巴文化保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_74fbb3b67dc7_23 (e : Evidence) :
    review check_74fbb3b67dc7_23 e = .matched ↔ supported check_74fbb3b67dc7_23 e :=
  matched_iff check_74fbb3b67dc7_23 e
example : tests check_74fbb3b67dc7_23 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第三十八条（节选）　国家工作人员在花卉产业管理工作中有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任:（一）不履行保护花卉品种权及其相关权利人合法权益职责的；（二）非法干预花卉生产经营活动自主权的；（三）其他徇私舞弊、滥用职权、玩忽职守的。
列举行为处分核对
-/
def check_a9c82b6ba4c4_38 : Rule := ⟨"国家工作人员在花卉产业管理工作中", "依法给予处分", none, none, .discipline,
    "不履行保护花卉品种权及其相关权利人合法权益职责的", ["非法干预花卉生产经营活动自主权的", "其他徇私舞弊、滥用职权、玩忽职守的"]⟩
theorem rule_a9c82b6ba4c4_38 (e : Evidence) :
    review check_a9c82b6ba4c4_38 e = .matched ↔ supported check_a9c82b6ba4c4_38 e :=
  matched_iff check_a9c82b6ba4c4_38 e
example : tests check_a9c82b6ba4c4_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第九十四条（节选）　各级人民政府及其工作人员有下列情形之一的，由其主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按规定落实道路交通安全责任制的；（二）对应当听证、公示的事项未听证公示的；（三）对有重大伤亡或者有重大影响的交通事故，不按规定实施紧急处置，导致事故后果扩大的。
列举行为处分核对
-/
def check_3448b42a8954_94 : Rule := ⟨"各级人民政府及其工作人员", "由其主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分", some "其主管部门", some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "不按规定落实道路交通安全责任制的", ["对应当听证、公示的事项未听证公示的", "对有重大伤亡或者有重大影响的交通事故，不按规定实施紧急处置，导致事故后果扩大的"]⟩
theorem rule_3448b42a8954_94 (e : Evidence) :
    review check_3448b42a8954_94 e = .matched ↔ supported check_3448b42a8954_94 e :=
  matched_iff check_3448b42a8954_94 e
example : tests check_3448b42a8954_94 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第五十五条（节选）　违反本条例规定，规划主管部门在对地震观测环境保护范围内的建设工程项目办理核发选址意见书或者规划许可证前，未征求地震工作主管部门意见的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_d4cbab675a47_55 : Rule := ⟨"", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，规划主管部门在对地震观测环境保护范围内的建设工程项目办理核发选址意见书或者规划许可证前，未征求地震工作主管部门意见的", []⟩
theorem rule_d4cbab675a47_55 (e : Evidence) :
    review check_d4cbab675a47_55 e = .matched ↔ supported check_d4cbab675a47_55 e :=
  matched_iff check_d4cbab675a47_55 e
example : tests check_d4cbab675a47_55 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第五十条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_ad2cf94bfbcd_50 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_ad2cf94bfbcd_50 (e : Evidence) :
    review check_ad2cf94bfbcd_50 e = .matched ↔ supported check_ad2cf94bfbcd_50 e :=
  matched_iff check_ad2cf94bfbcd_50 e
example : tests check_ad2cf94bfbcd_50 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十九条（节选）　县级以上人民政府、有关主管部门及风景名胜区管理机构违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法制定、执行风景名胜区规划的；（二）未按照规定对重大经营项目备案的；（三）未采用招标、拍卖、挂牌等方式依法确定风景名胜区内服务项目的经营者的；（四）未按照规划建设无障碍设施的；（五）未按照风景名胜区规划及相关规定对风景名胜区内的建设项目进行监督管理的；（六）未采取有效措施保护风景名胜资源的；（七）其他滥用职权、徇私舞弊或者不依法履行监督管理职责的行为。
列举行为处分核对
-/
def check_4527826d65d0_39 : Rule := ⟨"县级以上人民政府、有关主管部门及风景名胜区管理机构违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法制定、执行风景名胜区规划的", ["未按照规定对重大经营项目备案的", "未采用招标、拍卖、挂牌等方式依法确定风景名胜区内服务项目的经营者的", "未按照规划建设无障碍设施的", "未按照风景名胜区规划及相关规定对风景名胜区内的建设项目进行监督管理的", "未采取有效措施保护风景名胜资源的", "其他滥用职权、徇私舞弊或者不依法履行监督管理职责的行为"]⟩
theorem rule_4527826d65d0_39 (e : Evidence) :
    review check_4527826d65d0_39 e = .matched ↔ supported check_4527826d65d0_39 e :=
  matched_iff check_4527826d65d0_39 e
example : tests check_4527826d65d0_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
