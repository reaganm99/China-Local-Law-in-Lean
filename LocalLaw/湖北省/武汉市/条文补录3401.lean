import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十四条（节选）　国家机关及其工作人员不履行或者不正确履行职责，损害企业和企业经营者的合法权益，造成严重后果的，对直接负责的主管人员和其他直接责任人员依法依规给予处分；
履职行为处分核对
-/
def check_eea03cf3f952_34 : Rule := ⟨"", "对直接负责的主管人员和其他直接责任人员依法依规给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "国家机关及其工作人员不履行或者不正确履行职责，损害企业和企业经营者的合法权益，造成严重后果的", []⟩
theorem rule_eea03cf3f952_34 (e : Evidence) :
    review check_eea03cf3f952_34 e = .matched ↔ supported check_eea03cf3f952_34 e :=
  matched_iff check_eea03cf3f952_34 e
example : tests check_eea03cf3f952_34 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第八十条（节选）　国家机关及其工作人员有下列行为之一的，由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、条件和程序实施行政管理的；（二）未依法履行监督管理职责，致使老年人合法权益受到损害的；（三）其他涉嫌滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_44df46b30abd_80 : Rule := ⟨"国家机关及其工作人员", "由其主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "其主管机关或者监察机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "违反法定权限、条件和程序实施行政管理的", ["未依法履行监督管理职责，致使老年人合法权益受到损害的", "其他涉嫌滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_44df46b30abd_80 (e : Evidence) :
    review check_44df46b30abd_80 e = .matched ↔ supported check_44df46b30abd_80 e :=
  matched_iff check_44df46b30abd_80 e
example : tests check_44df46b30abd_80 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十七条（节选）　城市综合管理各部门、单位及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的；（二）截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的；（三）包庇、纵容违法行为人的；（四）利用职务上的便利，索要、收受当事人财物的；（五）要求当事人承担超出法律法规规定义务的；（六）欺骗、引诱当事人实施违法行为的；（七）其他违反法律、法规规定的情形。
列举行为处分核对
-/
def check_3af3303b7a9b_77 : Rule := ⟨"城市综合管理各部门、单位及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "无法定依据或者违反法定程序执法，损害公民、法人或者其他组织合法权益的", ["截留、私分或者变相私分没收的违法所得、非法财物，查封、扣押的财物或者罚款的", "包庇、纵容违法行为人的", "利用职务上的便利，索要、收受当事人财物的", "要求当事人承担超出法律法规规定义务的", "欺骗、引诱当事人实施违法行为的", "其他违反法律、法规规定的情形"]⟩
theorem rule_3af3303b7a9b_77 (e : Evidence) :
    review check_3af3303b7a9b_77 e = .matched ↔ supported check_3af3303b7a9b_77 e :=
  matched_iff check_3af3303b7a9b_77 e
example : tests check_3af3303b7a9b_77 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第五十七条（节选）　绿化主管部门、城市管理执法部门以及其他有关部门的工作人员在城市绿化管理工作中违反本条例的规定，不依法履行职责的，依法给予处分；
履职行为处分核对
-/
def check_141d63126827_57 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "绿化主管部门、城市管理执法部门以及其他有关部门的工作人员在城市绿化管理工作中违反本条例的规定，不依法履行职责的", []⟩
theorem rule_141d63126827_57 (e : Evidence) :
    review check_141d63126827_57 e = .matched ↔ supported check_141d63126827_57 e :=
  matched_iff check_141d63126827_57 e
example : tests check_141d63126827_57 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第六十三条（节选）　交通运输主管部门和相关管理部门的工作人员，违反本条例规定，有下列情形之一的，由所在单位或者上级主管部门依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定的条件、程序和期限实施行政许可的；（二）参与或者变相参与客运出租汽车经营的；（三）发现违法行为不及时查处的；（四）索取、收受他人财物，为他人谋取利益的；（五）其他滥用职权、玩忽职守、徇私舞弊的情形。
列举行为处分核对
-/
def check_4def67cc9945_63 : Rule := ⟨"交通运输主管部门和相关管理部门的工作人员，违反本条例规定，", "由所在单位或者上级主管部门依法给予处分", some "所在单位或者上级主管部门", none, .discipline,
    "未按照规定的条件、程序和期限实施行政许可的", ["参与或者变相参与客运出租汽车经营的", "发现违法行为不及时查处的", "索取、收受他人财物，为他人谋取利益的", "其他滥用职权、玩忽职守、徇私舞弊的情形"]⟩
theorem rule_4def67cc9945_63 (e : Evidence) :
    review check_4def67cc9945_63 e = .matched ↔ supported check_4def67cc9945_63 e :=
  matched_iff check_4def67cc9945_63 e
example : tests check_4def67cc9945_63 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第二十五条（节选）　审计机关工作人员在进行政府投资项目审计时，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）知道或者应当知道与被审计单位或者审计事项有利害关系，可能影响公正执行职务，而不主动申请回避的；（二）泄露国家秘密或者被审计单位商业秘密的；（三）索贿、受贿或者接受可能影响公正执行职务的不当利益的；（四）隐瞒被审计单位财经方面违法违纪问题的；（五）徇私舞弊、玩忽职守、弄虚作假、出具虚假审计报告的；（六）违反法律、法规规定的其他行为。
列举行为行政处分核对
-/
def check_d6ecd238b10b_25 : Rule := ⟨"审计机关工作人员在进行政府投资项目审计时，", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "知道或者应当知道与被审计单位或者审计事项有利害关系，可能影响公正执行职务，而不主动申请回避的", ["泄露国家秘密或者被审计单位商业秘密的", "索贿、受贿或者接受可能影响公正执行职务的不当利益的", "隐瞒被审计单位财经方面违法违纪问题的", "徇私舞弊、玩忽职守、弄虚作假、出具虚假审计报告的", "违反法律、法规规定的其他行为"]⟩
theorem rule_d6ecd238b10b_25 (e : Evidence) :
    review check_d6ecd238b10b_25 e = .matched ↔ supported check_d6ecd238b10b_25 e :=
  matched_iff check_d6ecd238b10b_25 e
example : tests check_d6ecd238b10b_25 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十六条（节选）　有关单位及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者行政监察部门给予处分；
履职行为处分核对
-/
def check_5d0326d43d71_46 : Rule := ⟨"", "由其所在单位或者行政监察部门给予处分", some "其所在单位或者行政监察部门", none, .discipline,
    "有关单位及其工作人员在文明行为促进工作中滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_5d0326d43d71_46 (e : Evidence) :
    review check_5d0326d43d71_46 e = .matched ↔ supported check_5d0326d43d71_46 e :=
  matched_iff check_5d0326d43d71_46 e
example : tests check_5d0326d43d71_46 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第二十三条（节选）　文物行政主管部门和其他相关行政主管部门及其工作人员玩忽职守，滥用职权，徇私舞弊，造成文物损毁或者流失的，对负有责任的主管人员和其他直接责任人员依法给予行政处分；
履职行为行政处分核对
-/
def check_11341d9b6433_23 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "文物行政主管部门和其他相关行政主管部门及其工作人员玩忽职守，滥用职权，徇私舞弊，造成文物损毁或者流失的", []⟩
theorem rule_11341d9b6433_23 (e : Evidence) :
    review check_11341d9b6433_23 e = .matched ↔ supported check_11341d9b6433_23 e :=
  matched_iff check_11341d9b6433_23 e
example : tests check_11341d9b6433_23 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五十九条（节选）　旅游主管部门以及其他有关部门的工作人员有下列情形之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未履行旅游安全监督管理职责的；（二）未及时向旅游经营者和旅游者发布旅游警示信息的；（三）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_8ae7d6606ffe_59 : Rule := ⟨"旅游主管部门以及其他有关部门的工作人员", "由其所在单位或者上级主管部门依法给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "未履行旅游安全监督管理职责的", ["未及时向旅游经营者和旅游者发布旅游警示信息的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_8ae7d6606ffe_59 (e : Evidence) :
    review check_8ae7d6606ffe_59 e = .matched ↔ supported check_8ae7d6606ffe_59 e :=
  matched_iff check_8ae7d6606ffe_59 e
example : tests check_8ae7d6606ffe_59 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十八条（节选）　水行政、生态环境、规划、自然资源、建设等有关部门和税务机关及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位和个人核发取水许可证、签署审查同意意见的；（二）违反规定下达取水计划的；（三）擅自减免水资源税的；（四）不履行职责，或者发现违法行为不及时查处，造成严重后果的。
列举行为处分核对
-/
def check_41e768e84e07_48 : Rule := ⟨"水行政、生态环境、规划、自然资源、建设等有关部门和税务机关及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "对不符合法定条件的单位和个人核发取水许可证、签署审查同意意见的", ["违反规定下达取水计划的", "擅自减免水资源税的", "不履行职责，或者发现违法行为不及时查处，造成严重后果的"]⟩
theorem rule_41e768e84e07_48 (e : Evidence) :
    review check_41e768e84e07_48 e = .matched ↔ supported check_41e768e84e07_48 e :=
  matched_iff check_41e768e84e07_48 e
example : tests check_41e768e84e07_48 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十六条（节选）　司法行政部门工作人员在法律援助的监督管理工作中，有滥用职权、玩忽职守行为的，依法给予行政处分；
履职行为行政处分核对
-/
def check_f08b8d734dc0_36 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "司法行政部门工作人员在法律援助的监督管理工作中，有滥用职权、玩忽职守行为的", []⟩
theorem rule_f08b8d734dc0_36 (e : Evidence) :
    review check_f08b8d734dc0_36 e = .matched ↔ supported check_f08b8d734dc0_36 e :=
  matched_iff check_f08b8d734dc0_36 e
example : tests check_f08b8d734dc0_36 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十七条（节选）　市、区人民政府和有关主管部门及其工作人员违反本条例规定，有下列行为之一的，对有关责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不按照湖泊保护规划在湖泊周边违法批准开发建设的；（二）不履行行政首长负责制，造成辖区湖泊水质恶化或者生态破坏严重的；（三）对填占、污染湖泊等涉湖违法行为未依法予以查处的；（四）对违法向湖泊排污行为未依法予以查处的；（五）对湖泊规划控制范围内的违法建设未依法予以查处的；（六）未依法对湖泊水域进行勘界，划定湖泊水域线，设立保护标志的；（七）未依法组织编制湖泊保护规划、湖泊整治方案、湖泊保护生态补偿制度的；（八）违反规定的条件和程序实施行政许可的；（九）有其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为处分核对
-/
def check_5f86a9b1f830_37 : Rule := ⟨"市、区人民政府和有关主管部门及其工作人员违反本条例规定，", "对有关责任人员给予处分", none, some "有关责任人员", .discipline,
    "不按照湖泊保护规划在湖泊周边违法批准开发建设的", ["不履行行政首长负责制，造成辖区湖泊水质恶化或者生态破坏严重的", "对填占、污染湖泊等涉湖违法行为未依法予以查处的", "对违法向湖泊排污行为未依法予以查处的", "对湖泊规划控制范围内的违法建设未依法予以查处的", "未依法对湖泊水域进行勘界，划定湖泊水域线，设立保护标志的", "未依法组织编制湖泊保护规划、湖泊整治方案、湖泊保护生态补偿制度的", "违反规定的条件和程序实施行政许可的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_5f86a9b1f830_37 (e : Evidence) :
    review check_5f86a9b1f830_37 e = .matched ↔ supported check_5f86a9b1f830_37 e :=
  matched_iff check_5f86a9b1f830_37 e
example : tests check_5f86a9b1f830_37 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五十五条（节选）　燃气主管部门、相关职能部门以及市燃气管理机构的工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合本条例规定条件的事项未按照规定的程序和时限予以批准的；（二）对不符合本条例规定条件的事项予以批准的；（三）不依法查处违反燃气管理规定的行为，或者不依法处理举报、投诉的；（四）发现不再具备本条例规定的批准条件而不撤销原批准的；（五）违反第四十八条第二、三项规定，情节严重或者造成严重后果的。
列举行为处分核对
-/
def check_6d4f35d209c5_55 : Rule := ⟨"燃气主管部门、相关职能部门以及市燃气管理机构的工作人员，", "对直接负责的主管人员和其他直接责任人员，依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "对符合本条例规定条件的事项未按照规定的程序和时限予以批准的", ["对不符合本条例规定条件的事项予以批准的", "不依法查处违反燃气管理规定的行为，或者不依法处理举报、投诉的", "发现不再具备本条例规定的批准条件而不撤销原批准的", "违反第四十八条第二、三项规定，情节严重或者造成严重后果的"]⟩
theorem rule_6d4f35d209c5_55 (e : Evidence) :
    review check_6d4f35d209c5_55 e = .matched ↔ supported check_6d4f35d209c5_55 e :=
  matched_iff check_6d4f35d209c5_55 e
example : tests check_6d4f35d209c5_55 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第八十二条（节选）　规划主管部门、房屋主管部门、街道办事处、乡镇人民政府以及其他有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对物业服务用房设计不符合本条例规定标准的建设项目，核发建设工程规划许可证或者房屋销售许可证的；（二）未依照本条例规定筹备、组织召开业主大会会议或者组织召开业主大会会议进行业主委员会换届选举的；（三）截留、挪用或者侵占住宅专项维修资金的；（四）发现违法行为或者接到违法行为举报不及时处理的；（五）滥用职权、玩忽职守、徇私舞弊及其他不依法履行职责的情形。
列举行为处分核对
-/
def check_e20e554c4e88_82 : Rule := ⟨"规划主管部门、房屋主管部门、街道办事处、乡镇人民政府以及其他有关部门及其工作人员", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "对物业服务用房设计不符合本条例规定标准的建设项目，核发建设工程规划许可证或者房屋销售许可证的", ["未依照本条例规定筹备、组织召开业主大会会议或者组织召开业主大会会议进行业主委员会换届选举的", "截留、挪用或者侵占住宅专项维修资金的", "发现违法行为或者接到违法行为举报不及时处理的", "滥用职权、玩忽职守、徇私舞弊及其他不依法履行职责的情形"]⟩
theorem rule_e20e554c4e88_82 (e : Evidence) :
    review check_e20e554c4e88_82 e = .matched ↔ supported check_e20e554c4e88_82 e :=
  matched_iff check_e20e554c4e88_82 e
example : tests check_e20e554c4e88_82 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第四十条（节选）　文化主管部门以及其他相关部门的工作人员，在非物质文化遗产保护管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者行政监察部门给予行政处分；
履职行为行政处分核对
-/
def check_4d444733aee1_40 : Rule := ⟨"", "由其所在单位或者行政监察部门给予行政处分", some "其所在单位或者行政监察部门", none, .administrative,
    "文化主管部门以及其他相关部门的工作人员，在非物质文化遗产保护管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_4d444733aee1_40 (e : Evidence) :
    review check_4d444733aee1_40 e = .matched ↔ supported check_4d444733aee1_40 e :=
  matched_iff check_4d444733aee1_40 e
example : tests check_4d444733aee1_40 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
