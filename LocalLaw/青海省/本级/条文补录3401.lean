import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第三十八条（节选）　执法人员在履行职务时，滥用职权、玩忽职守、徇私舞弊的，由其所在行政管理部门或者上一级行政管理部门给予处分。
履职行为处分核对
-/
def check_4ca40e61779d_38 : Rule := ⟨"", "由其所在行政管理部门或者上一级行政管理部门给予处分", some "其所在行政管理部门或者上一级行政管理部门", none, .discipline,
    "执法人员在履行职务时，滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_4ca40e61779d_38 (e : Evidence) :
    review check_4ca40e61779d_38 e = .matched ↔ supported check_4ca40e61779d_38 e :=
  matched_iff check_4ca40e61779d_38 e
example : tests check_4ca40e61779d_38 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第五十七条（节选）　各级人民政府及自然资源、农业农村等部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、程序批准或者修改国土空间规划的；（二）违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的；（三）违反法定权限、程序批准占用、征收土地的；（四）在申报审批事项中弄虚作假的；（五）拒绝、阻碍督察机构依法执行职务的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为处分核对
-/
def check_97e01ac587f5_57 : Rule := ⟨"各级人民政府及自然资源、农业农村等部门及其工作人员", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、程序批准或者修改国土空间规划的", ["违反法定权限、程序或者不按照国土空间规划确定的土地用途批准土地使用的", "违反法定权限、程序批准占用、征收土地的", "在申报审批事项中弄虚作假的", "拒绝、阻碍督察机构依法执行职务的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_97e01ac587f5_57 (e : Evidence) :
    review check_97e01ac587f5_57 e = .matched ↔ supported check_97e01ac587f5_57 e :=
  matched_iff check_97e01ac587f5_57 e
example : tests check_97e01ac587f5_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第五十七条（节选）　各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假或者不履行法定职责的，依法给予处分。
履职行为处分核对
-/
def check_938f4dc14bcd_57 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "各级人民政府、县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门及其工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假或者不履行法定职责的", []⟩
theorem rule_938f4dc14bcd_57 (e : Evidence) :
    review check_938f4dc14bcd_57 e = .matched ↔ supported check_938f4dc14bcd_57 e :=
  matched_iff check_938f4dc14bcd_57 e
example : tests check_938f4dc14bcd_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第三十六条（节选）　水行政主管部门或者其他有关行政主管部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法作出行政许可决定或者办理批准文件的;（二）发现违法行为或者接到对违法行为的举报不予查处的;（三）其他弄虚作假、滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_c2d07e3a94ca_36 : Rule := ⟨"水行政主管部门或者其他有关行政主管部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不依法作出行政许可决定或者办理批准文件的", ["发现违法行为或者接到对违法行为的举报不予查处的", "其他弄虚作假、滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_c2d07e3a94ca_36 (e : Evidence) :
    review check_c2d07e3a94ca_36 e = .matched ↔ supported check_c2d07e3a94ca_36 e :=
  matched_iff check_c2d07e3a94ca_36 e
example : tests check_c2d07e3a94ca_36 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第五十三条（节选）　节能主管部门、有关部门以及省节能监察机构的工作人员，在履行节能工作职责中有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合条件的节能评估报告予以审查通过的；（二）对未经节能评估审查或者经审查未通过的项目予以批准、核准或者备案的；（三）违反规定使用节能专项资金的；（四）违反规定权限实施行政处罚的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_c7cf16e358ea_53 : Rule := ⟨"节能主管部门、有关部门以及省节能监察机构的工作人员，在履行节能工作职责中", "对直接负责的主管人员和直接责任人员依法给予处分", none, some "直接负责的主管人员和直接责任人员", .discipline,
    "对不符合条件的节能评估报告予以审查通过的", ["对未经节能评估审查或者经审查未通过的项目予以批准、核准或者备案的", "违反规定使用节能专项资金的", "违反规定权限实施行政处罚的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_c7cf16e358ea_53 (e : Evidence) :
    review check_c7cf16e358ea_53 e = .matched ↔ supported check_c7cf16e358ea_53 e :=
  matched_iff check_c7cf16e358ea_53 e
example : tests check_c7cf16e358ea_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第三十八条（节选）　县级以上人民政府建设行政管理部门和有关行政管理部门工作人员玩忽职守、以权谋私、徇私舞弊、索贿受贿的，由其所在单位或者上级管理部门给予行政处分；
履职行为行政处分核对
-/
def check_37664d9b87a1_38 : Rule := ⟨"", "由其所在单位或者上级管理部门给予行政处分", some "其所在单位或者上级管理部门", none, .administrative,
    "县级以上人民政府建设行政管理部门和有关行政管理部门工作人员玩忽职守、以权谋私、徇私舞弊、索贿受贿的", []⟩
theorem rule_37664d9b87a1_38 (e : Evidence) :
    review check_37664d9b87a1_38 e = .matched ↔ supported check_37664d9b87a1_38 e :=
  matched_iff check_37664d9b87a1_38 e
example : tests check_37664d9b87a1_38 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第五十三条（节选）　国家机关工作人员玩忽职守、滥用职权、徇私舞弊，损害未成年人合法权益的，依法给予处分。
履职行为处分核对
-/
def check_d6fcc620bbf9_53 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员玩忽职守、滥用职权、徇私舞弊，损害未成年人合法权益的", []⟩
theorem rule_d6fcc620bbf9_53 (e : Evidence) :
    review check_d6fcc620bbf9_53 e = .matched ↔ supported check_d6fcc620bbf9_53 e :=
  matched_iff check_d6fcc620bbf9_53 e
example : tests check_d6fcc620bbf9_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第四十一条（节选）　违反本条例规定，各级人民政府及其有关部门在枸杞产业发展工作中不履行或者不正确履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_bc22e5c01edd_41 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反本条例规定，各级人民政府及其有关部门在枸杞产业发展工作中不履行或者不正确履行职责的", []⟩
theorem rule_bc22e5c01edd_41 (e : Evidence) :
    review check_bc22e5c01edd_41 e = .matched ↔ supported check_bc22e5c01edd_41 e :=
  matched_iff check_bc22e5c01edd_41 e
example : tests check_bc22e5c01edd_41 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第四十条（节选）　气象主管机构及其所属气象台站的工作人员违反本条例规定，有下列行为之一的，由气象主管机构按照管理权限给予处分；构成犯罪的，依法追究刑事责任：（一）由于玩忽职守，导致重大漏报错报公众气象预报、灾害性天气警报的；（二）丢失或者毁坏原始气象探测资料、伪造气象资料的；（三）批准建设不符合气象设施和气象探测环境保护标准的建设项目的；（四）因行政不作为导致气象设施和气象探测环境遭受破坏的。
列举行为处分核对
-/
def check_88d50fc3e043_40 : Rule := ⟨"气象主管机构及其所属气象台站的工作人员违反本条例规定，", "由气象主管机构按照管理权限给予处分", some "气象主管机构", none, .discipline,
    "由于玩忽职守，导致重大漏报错报公众气象预报、灾害性天气警报的", ["丢失或者毁坏原始气象探测资料、伪造气象资料的", "批准建设不符合气象设施和气象探测环境保护标准的建设项目的", "因行政不作为导致气象设施和气象探测环境遭受破坏的"]⟩
theorem rule_88d50fc3e043_40 (e : Evidence) :
    review check_88d50fc3e043_40 e = .matched ↔ supported check_88d50fc3e043_40 e :=
  matched_iff check_88d50fc3e043_40 e
example : tests check_88d50fc3e043_40 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四十五条（节选）　各级人民政府、林业草原等有关部门和国家公园、自然保护区、自然公园管理机构的工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5b2da4494e73_45 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、林业草原等有关部门和国家公园、自然保护区、自然公园管理机构的工作人员在湿地保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5b2da4494e73_45 (e : Evidence) :
    review check_5b2da4494e73_45 e = .matched ↔ supported check_5b2da4494e73_45 e :=
  matched_iff check_5b2da4494e73_45 e
example : tests check_5b2da4494e73_45 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第八十条（节选）　房地产行政主管部门、街道办事处、乡（镇）人民政府和其他有关行政主管部门工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定履行监督检查职责的；（二）未按照本条例规定召集或者参加物业管理联席会议的；（三）未按照本条例规定筹备、组织召开业主大会会议的；（四）违法实施行政许可或者行政处罚的；（五）对物业管理活动中的投诉，不及时受理，依法调处的；（六）发现违法行为或者接到举报后不及时查处的；（七）截留、挪用、侵占住宅专项维修资金的；（八）其他玩忽职守、徇私舞弊、滥用职权的行为。
列举行为处分核对
-/
def check_e5747f0801cf_80 : Rule := ⟨"房地产行政主管部门、街道办事处、乡（镇）人民政府和其他有关行政主管部门工作人员", "依法给予处分", none, none, .discipline,
    "未按照本条例规定履行监督检查职责的", ["未按照本条例规定召集或者参加物业管理联席会议的", "未按照本条例规定筹备、组织召开业主大会会议的", "违法实施行政许可或者行政处罚的", "对物业管理活动中的投诉，不及时受理，依法调处的", "发现违法行为或者接到举报后不及时查处的", "截留、挪用、侵占住宅专项维修资金的", "其他玩忽职守、徇私舞弊、滥用职权的行为"]⟩
theorem rule_e5747f0801cf_80 (e : Evidence) :
    review check_e5747f0801cf_80 e = .matched ↔ supported check_e5747f0801cf_80 e :=
  matched_iff check_e5747f0801cf_80 e
example : tests check_e5747f0801cf_80 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第五十一条（节选）　邮政管理部门和其他有关行政管理部门的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）超越或者滥用职权审批快递业务经营许可的；（二）不履行或者不依法履行邮政市场监督管理职责的；（三）泄露监督管理工作中知悉的商业秘密；（四）不依法受理、处理申诉或者举报的；（五）其他滥用职权、徇私舞弊、玩忽职守的行为。
列举行为处分核对
-/
def check_66dc5d6ff3a0_51 : Rule := ⟨"邮政管理部门和其他有关行政管理部门的工作人员", "依法给予处分", none, none, .discipline,
    "超越或者滥用职权审批快递业务经营许可的", ["不履行或者不依法履行邮政市场监督管理职责的", "泄露监督管理工作中知悉的商业秘密", "不依法受理、处理申诉或者举报的", "其他滥用职权、徇私舞弊、玩忽职守的行为"]⟩
theorem rule_66dc5d6ff3a0_51 (e : Evidence) :
    review check_66dc5d6ff3a0_51 e = .matched ↔ supported check_66dc5d6ff3a0_51 e :=
  matched_iff check_66dc5d6ff3a0_51 e
example : tests check_66dc5d6ff3a0_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第五十一条（节选）　县级以上地震工作主管部门以及其他依照本条例规定行使监督管理权的部门，未依法履行防震减灾职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
履职行为处分核对
-/
def check_53400582515a_51 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "县级以上地震工作主管部门以及其他依照本条例规定行使监督管理权的部门，未依法履行防震减灾职责的", []⟩
theorem rule_53400582515a_51 (e : Evidence) :
    review check_53400582515a_51 e = .matched ↔ supported check_53400582515a_51 e :=
  matched_iff check_53400582515a_51 e
example : tests check_53400582515a_51 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第五十五条（节选）　县级以上人民政府文化和旅游主管部门及其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_5c83bb455641_55 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "县级以上人民政府文化和旅游主管部门及其他有关部门的工作人员在非物质文化遗产保护、保存工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_5c83bb455641_55 (e : Evidence) :
    review check_5c83bb455641_55 e = .matched ↔ supported check_5c83bb455641_55 e :=
  matched_iff check_5c83bb455641_55 e
example : tests check_5c83bb455641_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第五十三条（节选）　公职人员在高原美丽城镇建设过程中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_c25e3eea7ada_53 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "公职人员在高原美丽城镇建设过程中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_c25e3eea7ada_53 (e : Evidence) :
    review check_c25e3eea7ada_53 e = .matched ↔ supported check_c25e3eea7ada_53 e :=
  matched_iff check_c25e3eea7ada_53 e
example : tests check_c25e3eea7ada_53 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
