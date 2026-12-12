import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二十八条（节选）　人力资源和社会保障行政部门工作人员在失业保险管理、监督工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_e62550966361_28 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "人力资源和社会保障行政部门工作人员在失业保险管理、监督工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_e62550966361_28 (e : Evidence) :
    review check_e62550966361_28 e = .matched ↔ supported check_e62550966361_28 e :=
  matched_iff check_e62550966361_28 e
example : tests check_e62550966361_28 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第四十六条（节选）　各级水行政主管部门和水工程管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_47bcc89184c6_46 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "各级水行政主管部门和水工程管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_47bcc89184c6_46 (e : Evidence) :
    review check_47bcc89184c6_46 e = .matched ↔ supported check_47bcc89184c6_46 e :=
  matched_iff check_47bcc89184c6_46 e
example : tests check_47bcc89184c6_46 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第三十三条（节选）　国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守以及其他违反征兵工作规定行为的，依法给予处分。
履职行为处分核对
-/
def check_944667664713_33 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在征兵工作中，有贪污贿赂、徇私舞弊、滥用职权、玩忽职守以及其他违反征兵工作规定行为的", []⟩
theorem rule_944667664713_33 (e : Evidence) :
    review check_944667664713_33 e = .matched ↔ supported check_944667664713_33 e :=
  matched_iff check_944667664713_33 e
example : tests check_944667664713_33 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第二十五条（节选）　国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的，对负有责任的领导人员和直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_40bc20663135_25 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员，依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "国家机关工作人员在京津冀一卡通服务管理工作中不履行或者不正确履行职责的", []⟩
theorem rule_40bc20663135_25 (e : Evidence) :
    review check_40bc20663135_25 e = .matched ↔ supported check_40bc20663135_25 e :=
  matched_iff check_40bc20663135_25 e
example : tests check_40bc20663135_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十六条（节选）　违反本条例规定，国家机关、居民委员会、村民委员会、密切接触未成年人行业及其从业人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形，未履行报告义务造成严重后果的，由上级主管部门或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_e3984df81cb9_76 : Rule := ⟨"", "由上级主管部门或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分", some "上级主管部门或者所在单位", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，国家机关、居民委员会、村民委员会、密切接触未成年人行业及其从业人员，在工作中发现未成年人身心健康受到侵害、疑似受到侵害或者面临其他危险情形，未履行报告义务造成严重后果的", []⟩
theorem rule_e3984df81cb9_76 (e : Evidence) :
    review check_e3984df81cb9_76 e = .matched ↔ supported check_e3984df81cb9_76 e :=
  matched_iff check_e3984df81cb9_76 e
example : tests check_e3984df81cb9_76 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第四十五条（节选）　市和区人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_39ebd596ca3b_45 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "市和区人民政府有关部门发现破坏湿地的违法行为或者接到对违法行为的举报，不予查处或者不依法查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_39ebd596ca3b_45 (e : Evidence) :
    review check_39ebd596ca3b_45 e = .matched ↔ supported check_39ebd596ca3b_45 e :=
  matched_iff check_39ebd596ca3b_45 e
example : tests check_39ebd596ca3b_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十八条（节选）　违反本条例规定，特种设备安全监督管理部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法实施行政许可的；（二）发现违法行为未按照规定查处的；（三）接到特种设备事故报告未立即向本级人民政府报告，并按照规定上报的；（四）接到投诉或者举报未按照规定及时处理的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_d171608ee244_58 : Rule := ⟨"违反本条例规定，特种设备安全监督管理部门及其工作人员", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未依法实施行政许可的", ["发现违法行为未按照规定查处的", "接到特种设备事故报告未立即向本级人民政府报告，并按照规定上报的", "接到投诉或者举报未按照规定及时处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_d171608ee244_58 (e : Evidence) :
    review check_d171608ee244_58 e = .matched ↔ supported check_d171608ee244_58 e :=
  matched_iff check_d171608ee244_58 e
example : tests check_d171608ee244_58 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第七十三条（节选）　本市各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门在生态环境保护工作中，有滥用职权、玩忽职守、徇私舞弊行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bff3b40f8659_73 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "本市各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门在生态环境保护工作中，有滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_bff3b40f8659_73 (e : Evidence) :
    review check_bff3b40f8659_73 e = .matched ↔ supported check_bff3b40f8659_73 e :=
  matched_iff check_bff3b40f8659_73 e
example : tests check_bff3b40f8659_73 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第四十条（节选）　地质矿产主管部门工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法批准勘查、开采矿产资源的；（二）违法发放勘查许可证、采矿许可证的；（三）对违法行为应当制止、处罚，而不予以制止、处罚的；（四）玩忽职守造成矿产资源损失和破坏的；（五）其他不依法履行职责的。
列举行为行政处分核对
-/
def check_f9fb3963a707_40 : Rule := ⟨"地质矿产主管部门工作人员", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "违法批准勘查、开采矿产资源的", ["违法发放勘查许可证、采矿许可证的", "对违法行为应当制止、处罚，而不予以制止、处罚的", "玩忽职守造成矿产资源损失和破坏的", "其他不依法履行职责的"]⟩
theorem rule_f9fb3963a707_40 (e : Evidence) :
    review check_f9fb3963a707_40 e = .matched ↔ supported check_f9fb3963a707_40 e :=
  matched_iff check_f9fb3963a707_40 e
example : tests check_f9fb3963a707_40 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第六十七条（节选）　科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；
履职行为处分核对
-/
def check_31d3ab42cd18_67 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "科学技术行政等有关部门及其工作人员，以及其他依法履行公职的人员违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_31d3ab42cd18_67 (e : Evidence) :
    review check_31d3ab42cd18_67 e = .matched ↔ supported check_31d3ab42cd18_67 e :=
  matched_iff check_31d3ab42cd18_67 e
example : tests check_31d3ab42cd18_67 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第七十一条（节选）　违反本条例规定，市和区人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_23a30bbbffe6_71 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "违反本条例规定，市和区人民政府及其有关部门不履行粮食安全保障工作职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_23a30bbbffe6_71 (e : Evidence) :
    review check_23a30bbbffe6_71 e = .matched ↔ supported check_23a30bbbffe6_71 e :=
  matched_iff check_23a30bbbffe6_71 e
example : tests check_23a30bbbffe6_71 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第四十七条（节选）　农业行政主管部门及其土壤肥料管理机构的相关工作人员滥用职权、徇私舞弊、玩忽职守的，由其主管部门给予处分；
履职行为处分核对
-/
def check_f226822ee1b4_47 : Rule := ⟨"", "由其主管部门给予处分", some "其主管部门", none, .discipline,
    "农业行政主管部门及其土壤肥料管理机构的相关工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_f226822ee1b4_47 (e : Evidence) :
    review check_f226822ee1b4_47 e = .matched ↔ supported check_f226822ee1b4_47 e :=
  matched_iff check_f226822ee1b4_47 e
example : tests check_f226822ee1b4_47 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第四十六条（节选）　文化主管部门、其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定组织评审非物质文化遗产代表性项目、认定代表性传承人的；（二）挪用、挤占非物质文化遗产保护经费的；（三）未履行非物质文化遗产保护的其他职责，并造成重大损失的。
列举行为处分核对
-/
def check_15cc1f10c5cf_46 : Rule := ⟨"文化主管部门、其他有关部门及其工作人员违反本条例规定，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未按照本条例规定组织评审非物质文化遗产代表性项目、认定代表性传承人的", ["挪用、挤占非物质文化遗产保护经费的", "未履行非物质文化遗产保护的其他职责，并造成重大损失的"]⟩
theorem rule_15cc1f10c5cf_46 (e : Evidence) :
    review check_15cc1f10c5cf_46 e = .matched ↔ supported check_15cc1f10c5cf_46 e :=
  matched_iff check_15cc1f10c5cf_46 e
example : tests check_15cc1f10c5cf_46 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第五十二条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_7748fcb17c58_52 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员在预防未成年人犯罪工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_7748fcb17c58_52 (e : Evidence) :
    review check_7748fcb17c58_52 e = .matched ↔ supported check_7748fcb17c58_52 e :=
  matched_iff check_7748fcb17c58_52 e
example : tests check_7748fcb17c58_52 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
