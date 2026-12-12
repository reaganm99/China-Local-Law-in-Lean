import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十八条（节选）　进入保护区从事科学研究、教学实习、拍摄影视、文艺创作、采集标本、旅游观光等活动，必须按规定办理批准手续，并接受保护局的指导和监督。
并列行为核对
-/
def check_a52e78b2d8da_18 : Rule := ⟨"进入保护区从事科学研究、教学实习、拍摄影视、文艺创作、采集标本、旅游观光等活动，", "按规定办理批准手续", .none, "接受保护局的指导和监督"⟩
theorem rule_a52e78b2d8da_18 (e : Evidence) :
    review check_a52e78b2d8da_18 e = .met ↔ fulfilled check_a52e78b2d8da_18 e :=
  met_iff check_a52e78b2d8da_18 e
example : tests check_a52e78b2d8da_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十五条（节选）　经营性人力资源服务机构应当在服务场所、网站主页明示营业执照、服务项目、收费标准、监督机关和监督电话等事项，并接受人力资源社会保障部门和市场监督管理等主管部门的监督检查。
并列行为核对
-/
def check_e3d8dc5376ba_35 : Rule := ⟨"经营性人力资源服务机构", "在服务场所、网站主页明示营业执照、服务项目、收费标准、监督机关和监督电话等事项", .none, "接受人力资源社会保障部门和市场监督管理等主管部门的监督检查"⟩
theorem rule_e3d8dc5376ba_35 (e : Evidence) :
    review check_e3d8dc5376ba_35 e = .met ↔ fulfilled check_e3d8dc5376ba_35 e :=
  met_iff check_e3d8dc5376ba_35 e
example : tests check_e3d8dc5376ba_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第四十条（节选）　已经发布的，应当立即删除，保存有关记录，并向有关部门举报。
并列行为核对
-/
def check_e3d8dc5376ba_40 : Rule := ⟨"已经发布的，", "立即删除，保存有关记录", .none, "向有关部门举报"⟩
theorem rule_e3d8dc5376ba_40 (e : Evidence) :
    review check_e3d8dc5376ba_40 e = .met ↔ fulfilled check_e3d8dc5376ba_40 e :=
  met_iff check_e3d8dc5376ba_40 e
example : tests check_e3d8dc5376ba_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第四十四条（节选）　经营性人力资源服务机构应当在规定期限内，向县级以上人民政府人力资源社会保障部门提交经营情况年度报告，并对年度报告的真实性、完整性负责。
并列行为核对
-/
def check_e3d8dc5376ba_44 : Rule := ⟨"经营性人力资源服务机构", "在规定期限内，向县级以上人民政府人力资源社会保障部门提交经营情况年度报告", .none, "对年度报告的真实性、完整性负责"⟩
theorem rule_e3d8dc5376ba_44 (e : Evidence) :
    review check_e3d8dc5376ba_44 e = .met ↔ fulfilled check_e3d8dc5376ba_44 e :=
  met_iff check_e3d8dc5376ba_44 e
example : tests check_e3d8dc5376ba_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第五条（节选）　有关机关、组织应当加强同代表、人民群众的联系，按照法律规定，认真研究办理代表建议、批评和意见并负责答复。
并列行为核对
-/
def check_94d34cf9a1e6_5 : Rule := ⟨"有关机关、组织", "加强同代表、人民群众的联系，按照法律规定，认真研究办理代表建议、批评和意见", .none, "负责答复"⟩
theorem rule_94d34cf9a1e6_5 (e : Evidence) :
    review check_94d34cf9a1e6_5 e = .met ↔ fulfilled check_94d34cf9a1e6_5 e :=
  met_iff check_94d34cf9a1e6_5 e
example : tests check_94d34cf9a1e6_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十九条（节选）　公园和具有晨练、晚练场地的景点，应当向公众免费开放，并公示开放时间。
并列行为核对
-/
def check_1924b68527be_39 : Rule := ⟨"公园和具有晨练、晚练场地的景点，", "向公众免费开放", .none, "公示开放时间"⟩
theorem rule_1924b68527be_39 (e : Evidence) :
    review check_1924b68527be_39 e = .met ↔ fulfilled check_1924b68527be_39 e :=
  met_iff check_1924b68527be_39 e
example : tests check_1924b68527be_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第十五条（节选）　重要的城市公共文化设施应当设置交通导引标志，并按规定纳入城市道路交通标志导引系统。
并列行为核对
-/
def check_46c110c3a547_15 : Rule := ⟨"重要的城市公共文化设施", "设置交通导引标志", .none, "按规定纳入城市道路交通标志导引系统"⟩
theorem rule_46c110c3a547_15 (e : Evidence) :
    review check_46c110c3a547_15 e = .met ↔ fulfilled check_46c110c3a547_15 e :=
  met_iff check_46c110c3a547_15 e
example : tests check_46c110c3a547_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第七条（节选）　公民参加旁听时，应当佩戴旁听证准时入场，在旁听席就座，并自觉遵守会场纪律，
并列行为核对
-/
def check_e500dd9fbc16_7 : Rule := ⟨"公民参加旁听时，", "佩戴旁听证准时入场，在旁听席就座", .none, "自觉遵守会场纪律"⟩
theorem rule_e500dd9fbc16_7 (e : Evidence) :
    review check_e500dd9fbc16_7 e = .met ↔ fulfilled check_e500dd9fbc16_7 e :=
  met_iff check_e500dd9fbc16_7 e
example : tests check_e500dd9fbc16_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十一条（节选）　公证机构和公证员应当依法接受司法行政部门的监督检查，并如实说明相关情况，
并列方式核对
-/
def check_250f28f7f8c9_21 : Rule := ⟨"公证机构和公证员", "依法接受司法行政部门的监督检查", .form "如实", "说明相关情况"⟩
theorem rule_250f28f7f8c9_21 (e : Evidence) :
    review check_250f28f7f8c9_21 e = .met ↔ fulfilled check_250f28f7f8c9_21 e :=
  met_iff check_250f28f7f8c9_21 e
example : tests check_250f28f7f8c9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十三条（节选）　县级以上人民政府交通运输主管部门，应当统筹规划现有公路的客货运站点、服务区、加油站、标志牌等附属设施的设置，并在危险路段设置警示标志，
并列行为核对
-/
def check_7a7bb120f123_13 : Rule := ⟨"县级以上人民政府交通运输主管部门，", "统筹规划现有公路的客货运站点、服务区、加油站、标志牌等附属设施的设置", .none, "在危险路段设置警示标志"⟩
theorem rule_7a7bb120f123_13 (e : Evidence) :
    review check_7a7bb120f123_13 e = .met ↔ fulfilled check_7a7bb120f123_13 e :=
  met_iff check_7a7bb120f123_13 e
example : tests check_7a7bb120f123_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十九条（节选）　新建公路时，公路和相关行业的地下管线及相关设施，应当同时规划、同时设计，并按照先地下、后地上的施工原则，
并列行为核对
-/
def check_7a7bb120f123_19 : Rule := ⟨"新建公路时，公路和相关行业的地下管线及相关设施，", "同时规划、同时设计", .none, "按照先地下、后地上的施工原则"⟩
theorem rule_7a7bb120f123_19 (e : Evidence) :
    review check_7a7bb120f123_19 e = .met ↔ fulfilled check_7a7bb120f123_19 e :=
  met_iff check_7a7bb120f123_19 e
example : tests check_7a7bb120f123_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第十二条（节选）　在高速公路以及其他实行标准化施工的公路水运工程项目中，建设单位应当将质量和安全生产目标、施工标准化要求及相关费用，列入工程招标文件及合同，制定工作方案，并组织落实。
并列行为核对
-/
def check_67bb7440d11e_12 : Rule := ⟨"在高速公路以及其他实行标准化施工的公路水运工程项目中，建设单位", "将质量和安全生产目标、施工标准化要求及相关费用，列入工程招标文件及合同，制定工作方案", .none, "组织落实"⟩
theorem rule_67bb7440d11e_12 (e : Evidence) :
    review check_67bb7440d11e_12 e = .met ↔ fulfilled check_67bb7440d11e_12 e :=
  met_iff check_67bb7440d11e_12 e
example : tests check_67bb7440d11e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十二条（节选）　公路水运工程项目有多个勘察、设计单位的，应当由一个单位负责整个项目勘察、设计的总体协调及资料汇总工作，并对勘察、设计的质量负总责，
并列行为核对
-/
def check_67bb7440d11e_22 : Rule := ⟨"公路水运工程项目有多个勘察、设计单位的，", "由一个单位负责整个项目勘察、设计的总体协调及资料汇总工作", .none, "对勘察、设计的质量负总责"⟩
theorem rule_67bb7440d11e_22 (e : Evidence) :
    review check_67bb7440d11e_22 e = .met ↔ fulfilled check_67bb7440d11e_22 e :=
  met_iff check_67bb7440d11e_22 e
example : tests check_67bb7440d11e_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第四十一条（节选）　在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务，承担相应的工程返工及维修费用，并对因质量缺陷造成的损失承担赔偿责任。
并列行为核对
-/
def check_67bb7440d11e_41 : Rule := ⟨"在保修范围和保修期限内发生质量问题的，施工单位", "履行保修义务，承担相应的工程返工及维修费用", .none, "对因质量缺陷造成的损失承担赔偿责任"⟩
theorem rule_67bb7440d11e_41 (e : Evidence) :
    review check_67bb7440d11e_41 e = .met ↔ fulfilled check_67bb7440d11e_41 e :=
  met_iff check_67bb7440d11e_41 e
example : tests check_67bb7440d11e_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十五条（节选）　义务兵入伍前承包的土地、山、林，在其服现役期间应当予以保留，并享受国家和省规定的其他优待。
并列行为核对
-/
def check_d11e8bc92dbf_15 : Rule := ⟨"义务兵入伍前承包的土地、山、林，在其服现役期间", "予以保留", .none, "享受国家和省规定的其他优待"⟩
theorem rule_d11e8bc92dbf_15 (e : Evidence) :
    review check_d11e8bc92dbf_15 e = .met ↔ fulfilled check_d11e8bc92dbf_15 e :=
  met_iff check_d11e8bc92dbf_15 e
example : tests check_d11e8bc92dbf_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六十六条（节选）　县级以上人民政府应当加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露，并将信用信息作为享受扶持保障政策的参考依据；
并列行为核对
-/
def check_7b8e5a0b6768_66 : Rule := ⟨"县级以上人民政府", "加快推进养老服务领域社会信用体系建设，加强养老服务信用信息的记录、归集、共享和披露", .none, "将信用信息作为享受扶持保障政策的参考依据"⟩
theorem rule_7b8e5a0b6768_66 (e : Evidence) :
    review check_7b8e5a0b6768_66 e = .met ↔ fulfilled check_7b8e5a0b6768_66 e :=
  met_iff check_7b8e5a0b6768_66 e
example : tests check_7b8e5a0b6768_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第八条（节选）　农业机械销售者应当具备相应的进货检查验收能力和保管养护条件，配备具有农业机械营销职业资格的人员，并负责供应与所售产品型号相一致的零配件。
并列行为核对
-/
def check_5659c0141131_8 : Rule := ⟨"农业机械销售者", "具备相应的进货检查验收能力和保管养护条件，配备具有农业机械营销职业资格的人员", .none, "负责供应与所售产品型号相一致的零配件"⟩
theorem rule_5659c0141131_8 (e : Evidence) :
    review check_5659c0141131_8 e = .met ↔ fulfilled check_5659c0141131_8 e :=
  met_iff check_5659c0141131_8 e
example : tests check_5659c0141131_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十条（节选）　核发、撤销、吊销、注销种子生产经营许可证的有关信息，农业农村主管部门应当依法予以公布，并在政府信息发布平台和中国种业大数据平台及时更新。
并列行为核对
-/
def check_77ac511e913e_30 : Rule := ⟨"核发、撤销、吊销、注销种子生产经营许可证的有关信息，农业农村主管部门", "依法予以公布", .none, "在政府信息发布平台和中国种业大数据平台及时更新"⟩
theorem rule_77ac511e913e_30 (e : Evidence) :
    review check_77ac511e913e_30 e = .met ↔ fulfilled check_77ac511e913e_30 e :=
  met_iff check_77ac511e913e_30 e
example : tests check_77ac511e913e_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第十条（节选）　新建、改建、扩建农村供水工程建设用地，应当按照公用设施用地予以保障，并按照有关规定办理相关手续。
并列行为核对
-/
def check_14a4fb4679e8_10 : Rule := ⟨"新建、改建、扩建农村供水工程建设用地，", "按照公用设施用地予以保障", .none, "按照有关规定办理相关手续"⟩
theorem rule_14a4fb4679e8_10 (e : Evidence) :
    review check_14a4fb4679e8_10 e = .met ↔ fulfilled check_14a4fb4679e8_10 e :=
  met_iff check_14a4fb4679e8_10 e
example : tests check_14a4fb4679e8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十八条（节选）　审计组应当将审计报告连同被审计单位和个人提出的书面意见，一并报送派出审计组的农村审计机构。
并列行为核对
-/
def check_533c0384460f_28 : Rule := ⟨"审计组", "将审计报告连同被审计单位和个人提出的书面意见，一", .none, "报送派出审计组的农村审计机构"⟩
theorem rule_533c0384460f_28 (e : Evidence) :
    review check_533c0384460f_28 e = .met ↔ fulfilled check_533c0384460f_28 e :=
  met_iff check_533c0384460f_28 e
example : tests check_533c0384460f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十九条（节选）　集体经济组织应当按照规定填报会计统计报表，定期向乡农村经济管理机构报送，并向集体经济组织成员公布。
并列行为核对
-/
def check_4837add5bd72_29 : Rule := ⟨"集体经济组织", "按照规定填报会计统计报表，定期向乡农村经济管理机构报送", .none, "向集体经济组织成员公布"⟩
theorem rule_4837add5bd72_29 (e : Evidence) :
    review check_4837add5bd72_29 e = .met ↔ fulfilled check_4837add5bd72_29 e :=
  met_iff check_4837add5bd72_29 e
example : tests check_4837add5bd72_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十一条（节选）　博物馆应当依法设立、变更、终止，并依法办理登记和备案。
并列依据核对
-/
def check_c585ace03d55_21 : Rule := ⟨"博物馆", "依法设立、变更、终止", .legalBasis "依法", "办理登记和备案"⟩
theorem rule_c585ace03d55_21 (e : Evidence) :
    review check_c585ace03d55_21 e = .met ↔ fulfilled check_c585ace03d55_21 e :=
  met_iff check_c585ace03d55_21 e
example : tests check_c585ace03d55_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第七条（节选）　应当依法保障妇女代表比例，并逐步提高。
并列行为核对
-/
def check_b609e7393bec_7 : Rule := ⟨"", "依法保障妇女代表比例", .none, "逐步提高"⟩
theorem rule_b609e7393bec_7 (e : Evidence) :
    review check_b609e7393bec_7 e = .met ↔ fulfilled check_b609e7393bec_7 e :=
  met_iff check_b609e7393bec_7 e
example : tests check_b609e7393bec_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十一条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_cb0b626188a9_41 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_cb0b626188a9_41 (e : Evidence) :
    review check_cb0b626188a9_41 e = .met ↔ fulfilled check_cb0b626188a9_41 e :=
  met_iff check_cb0b626188a9_41 e
example : tests check_cb0b626188a9_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十一条（节选）　承担地方志编纂任务的单位，应当在人员、经费和物质条件上给予保障，并按照规定完成地方志编纂任务。
并列行为核对
-/
def check_c89f8631037f_11 : Rule := ⟨"承担地方志编纂任务的单位，", "在人员、经费和物质条件上给予保障", .none, "按照规定完成地方志编纂任务"⟩
theorem rule_c89f8631037f_11 (e : Evidence) :
    review check_c89f8631037f_11 e = .met ↔ fulfilled check_c89f8631037f_11 e :=
  met_iff check_c89f8631037f_11 e
example : tests check_c89f8631037f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第十四条（节选）　承担地方铁路建设项目的勘察设计、施工、监理和实验检测单位，必须具备国家规定的资质，并在资质等级许可的范围内承担业务，
并列行为核对
-/
def check_3e23d8a78fae_14 : Rule := ⟨"承担地方铁路建设项目的勘察设计、施工、监理和实验检测单位，", "具备国家规定的资质", .none, "在资质等级许可的范围内承担业务"⟩
theorem rule_3e23d8a78fae_14 (e : Evidence) :
    review check_3e23d8a78fae_14 e = .met ↔ fulfilled check_3e23d8a78fae_14 e :=
  met_iff check_3e23d8a78fae_14 e
example : tests check_3e23d8a78fae_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十七条（节选）　地质灾害危险性评估单位进行评估时，应当对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出具体的预防治理措施，并对评估结果负责。
并列行为核对
-/
def check_2d8205710ad5_27 : Rule := ⟨"地质灾害危险性评估单位进行评估时，", "对建设工程遭受地质灾害危害的可能性和该工程建设中、建成后引发地质灾害的可能性做出评价，提出具体的预防治理措施", .none, "对评估结果负责"⟩
theorem rule_2d8205710ad5_27 (e : Evidence) :
    review check_2d8205710ad5_27 e = .met ↔ fulfilled check_2d8205710ad5_27 e :=
  met_iff check_2d8205710ad5_27 e
example : tests check_2d8205710ad5_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第五十八条（节选）　组织编制城镇体系规划、城市总体规划、镇总体规划的机关，应当每三至五年组织有关部门和专家对规划实施情况进行评估，并征求公众意见。
并列行为核对
-/
def check_65f2c8c814b3_58 : Rule := ⟨"组织编制城镇体系规划、城市总体规划、镇总体规划的机关，", "每三至五年组织有关部门和专家对规划实施情况进行评估", .none, "征求公众意见"⟩
theorem rule_65f2c8c814b3_58 (e : Evidence) :
    review check_65f2c8c814b3_58 e = .met ↔ fulfilled check_65f2c8c814b3_58 e :=
  met_iff check_65f2c8c814b3_58 e
example : tests check_65f2c8c814b3_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十四条（节选）　市（州）、县（市）人民政府应当制定清除冰雪预案并组织实施，
并列行为核对
-/
def check_fc175734a1ee_34 : Rule := ⟨"市（州）、县（市）人民政府", "制定清除冰雪预案", .none, "组织实施"⟩
theorem rule_fc175734a1ee_34 (e : Evidence) :
    review check_fc175734a1ee_34 e = .met ↔ fulfilled check_fc175734a1ee_34 e :=
  met_iff check_fc175734a1ee_34 e
example : tests check_fc175734a1ee_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十六条（节选）　转租合同必须经原出租人书面同意，并按照本规定第二十四条办理登记备案手续。
并列行为核对
-/
def check_3c433f1e91c9_26 : Rule := ⟨"转租合同", "经原出租人书面同意", .none, "按照本规定第二十四条办理登记备案手续"⟩
theorem rule_3c433f1e91c9_26 (e : Evidence) :
    review check_3c433f1e91c9_26 e = .met ↔ fulfilled check_3c433f1e91c9_26 e :=
  met_iff check_3c433f1e91c9_26 e
example : tests check_3c433f1e91c9_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十条（节选）　县级以上地方各级人民代表大会常务委员会每年应当听取和审议本级人民代表大会或其常务委员会办事机构、人民政府、人民法院和人民检察院关于代表建议、批评和意见办理工作情况的报告，并印发下次人民代表大会会议。
并列行为核对
-/
def check_1ff4c66268bc_20 : Rule := ⟨"县级以上地方各级人民代表大会常务委员会每年", "听取和审议本级人民代表大会或其常务委员会办事机构、人民政府、人民法院和人民检察院关于代表建议、批评和意见办理工作情况的报告", .none, "印发下次人民代表大会会议"⟩
theorem rule_1ff4c66268bc_20 (e : Evidence) :
    review check_1ff4c66268bc_20 e = .met ↔ fulfilled check_1ff4c66268bc_20 e :=
  met_iff check_1ff4c66268bc_20 e
example : tests check_1ff4c66268bc_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第三十二条（节选）　所在地的居民委员会讨论同这些单位有关的问题，需要他们参加会议时，他们应当派代表参加，并且遵守居民委员会的有关决定和居民公约。
并列行为核对
-/
def check_7c539404dc9a_32 : Rule := ⟨"所在地的居民委员会讨论同这些单位有关的问题，需要他们参加会议时，他们", "派代表参加", .none, "遵守居民委员会的有关决定和居民公约"⟩
theorem rule_7c539404dc9a_32 (e : Evidence) :
    review check_7c539404dc9a_32 e = .met ↔ fulfilled check_7c539404dc9a_32 e :=
  met_iff check_7c539404dc9a_32 e
example : tests check_7c539404dc9a_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第十五条（节选）　村民代表应当征求村民的意见和建议，并在村民代表会议上如实反映。
并列行为核对
-/
def check_0b03233960e6_15 : Rule := ⟨"村民代表", "征求村民的意见和建议", .none, "在村民代表会议上如实反映"⟩
theorem rule_0b03233960e6_15 (e : Evidence) :
    review check_0b03233960e6_15 e = .met ↔ fulfilled check_0b03233960e6_15 e :=
  met_iff check_0b03233960e6_15 e
example : tests check_0b03233960e6_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十七条（节选）　直接取用地下水，必须实施分层开采，并采取有效措施，
并列行为核对
-/
def check_417957edae3a_17 : Rule := ⟨"直接取用地下水，", "实施分层开采", .none, "采取有效措施"⟩
theorem rule_417957edae3a_17 (e : Evidence) :
    review check_417957edae3a_17 e = .met ↔ fulfilled check_417957edae3a_17 e :=
  met_iff check_417957edae3a_17 e
example : tests check_417957edae3a_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十一条（节选）　矿山企业和个体采矿者应当对新职工进行岗前培训，并对职工进行经常性安全教育和培训，
并列行为核对
-/
def check_6661b50fcd3a_21 : Rule := ⟨"矿山企业和个体采矿者", "对新职工进行岗前培训", .none, "对职工进行经常性安全教育和培训"⟩
theorem rule_6661b50fcd3a_21 (e : Evidence) :
    review check_6661b50fcd3a_21 e = .met ↔ fulfilled check_6661b50fcd3a_21 e :=
  met_iff check_6661b50fcd3a_21 e
example : tests check_6661b50fcd3a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十七条（节选）　志愿服务组织接受的捐赠、资助等，应当符合志愿服务的宗旨和范围，并按照与捐赠人、资助人约定的合法方式管理和使用。
并列行为核对
-/
def check_00447b73b3b8_27 : Rule := ⟨"志愿服务组织接受的捐赠、资助等，", "符合志愿服务的宗旨和范围", .none, "按照与捐赠人、资助人约定的合法方式管理和使用"⟩
theorem rule_00447b73b3b8_27 (e : Evidence) :
    review check_00447b73b3b8_27 e = .met ↔ fulfilled check_00447b73b3b8_27 e :=
  met_iff check_00447b73b3b8_27 e
example : tests check_00447b73b3b8_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十四条（节选）　民政部门应当即时办理，对备案材料齐全的，予以备案并向社会公开；
并列公开核对
-/
def check_5fa4f7e55716_14 : Rule := ⟨"民政部门", "即时办理，对备案材料齐全的，予以备案", .audience "向社会", "公开"⟩
theorem rule_5fa4f7e55716_14 (e : Evidence) :
    review check_5fa4f7e55716_14 e = .met ↔ fulfilled check_5fa4f7e55716_14 e :=
  met_iff check_5fa4f7e55716_14 e
example : tests check_5fa4f7e55716_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十七条（节选）　具有公开募捐资格的慈善组织应当对合作方进行评估，依法签订书面协议，在募捐方案中载明合作方的相关信息，并对合作方的相关行为进行指导和监督。
并列行为核对
-/
def check_5fa4f7e55716_17 : Rule := ⟨"具有公开募捐资格的慈善组织", "对合作方进行评估，依法签订书面协议，在募捐方案中载明合作方的相关信息", .none, "对合作方的相关行为进行指导和监督"⟩
theorem rule_5fa4f7e55716_17 (e : Evidence) :
    review check_5fa4f7e55716_17 e = .met ↔ fulfilled check_5fa4f7e55716_17 e :=
  met_iff check_5fa4f7e55716_17 e
example : tests check_5fa4f7e55716_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第十九条（节选）　慈善组织开展定向募捐，应当在发起人、理事会成员和会员等特定对象的范围内进行，并向募捐对象说明募捐目的、募得款物用途等事项。
并列行为核对
-/
def check_5fa4f7e55716_19 : Rule := ⟨"慈善组织开展定向募捐，", "在发起人、理事会成员和会员等特定对象的范围内进行", .none, "向募捐对象说明募捐目的、募得款物用途等事项"⟩
theorem rule_5fa4f7e55716_19 (e : Evidence) :
    review check_5fa4f7e55716_19 e = .met ↔ fulfilled check_5fa4f7e55716_19 e :=
  met_iff check_5fa4f7e55716_19 e
example : tests check_5fa4f7e55716_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十四条（节选）　技术交易的让与方应当是所提供技术的合法拥有者，并保证其所提供技术的真实性；
并列行为核对
-/
def check_aa89eb196cb2_14 : Rule := ⟨"技术交易的让与方", "是所提供技术的合法拥有者", .none, "保证其所提供技术的真实性"⟩
theorem rule_aa89eb196cb2_14 (e : Evidence) :
    review check_aa89eb196cb2_14 e = .met ↔ fulfilled check_aa89eb196cb2_14 e :=
  met_iff check_aa89eb196cb2_14 e
example : tests check_aa89eb196cb2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十八条（节选）　旅行社申请经营边境旅游业务，必须按照国家规定的条件和程序报请审批，并在批准的旅游经营范围内进行旅游活动。
并列行为核对
-/
def check_919056f00d1e_58 : Rule := ⟨"旅行社申请经营边境旅游业务，", "按照国家规定的条件和程序报请审批", .none, "在批准的旅游经营范围内进行旅游活动"⟩
theorem rule_919056f00d1e_58 (e : Evidence) :
    review check_919056f00d1e_58 e = .met ↔ fulfilled check_919056f00d1e_58 e :=
  met_iff check_919056f00d1e_58 e
example : tests check_919056f00d1e_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十一条（节选）　旅行社组织边境旅游，应当以团队的形式从国家指定的口岸整团出入境，并在与接壤国商定的区域和期限内进行旅游活动。
并列行为核对
-/
def check_919056f00d1e_61 : Rule := ⟨"旅行社组织边境旅游，", "以团队的形式从国家指定的口岸整团出入境", .none, "在与接壤国商定的区域和期限内进行旅游活动"⟩
theorem rule_919056f00d1e_61 (e : Evidence) :
    review check_919056f00d1e_61 e = .met ↔ fulfilled check_919056f00d1e_61 e :=
  met_iff check_919056f00d1e_61 e
example : tests check_919056f00d1e_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十条（节选）　对依法设置、使用的无线电台（站），无线电管理机构应当保护其使用的频率免受有害干扰，并对专用的无线电导航、遇险救助和安全通信等涉及国家安全、公共安全的无线电频率给予重点保护。
并列行为核对
-/
def check_f7d5f7ad694b_30 : Rule := ⟨"对依法设置、使用的无线电台（站），无线电管理机构", "保护其使用的频率免受有害干扰", .none, "对专用的无线电导航、遇险救助和安全通信等涉及国家安全、公共安全的无线电频率给予重点保护"⟩
theorem rule_f7d5f7ad694b_30 (e : Evidence) :
    review check_f7d5f7ad694b_30 e = .met ↔ fulfilled check_f7d5f7ad694b_30 e :=
  met_iff check_f7d5f7ad694b_30 e
example : tests check_f7d5f7ad694b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第四十一条（节选）　无线电管理机构应当建立健全投诉、举报制度并向社会公布投诉、举报方式。
并列公开核对
-/
def check_f7d5f7ad694b_41 : Rule := ⟨"无线电管理机构", "建立健全投诉、举报制度", .audience "向社会", "公布投诉、举报方式"⟩
theorem rule_f7d5f7ad694b_41 (e : Evidence) :
    review check_f7d5f7ad694b_41 e = .met ↔ fulfilled check_f7d5f7ad694b_41 e :=
  met_iff check_f7d5f7ad694b_41 e
example : tests check_f7d5f7ad694b_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十七条（节选）　从事动物诊疗活动的机构，应当取得动物诊疗许可证，并在规定的诊疗活动范围内开展动物诊疗活动。
并列行为核对
-/
def check_788e56ce49a4_47 : Rule := ⟨"从事动物诊疗活动的机构，", "取得动物诊疗许可证", .none, "在规定的诊疗活动范围内开展动物诊疗活动"⟩
theorem rule_788e56ce49a4_47 (e : Evidence) :
    review check_788e56ce49a4_47 e = .met ↔ fulfilled check_788e56ce49a4_47 e :=
  met_iff check_788e56ce49a4_47 e
example : tests check_788e56ce49a4_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十五条（节选）　选举结束时，村民选举委员会应当封存选票，建立包括封存的选票、登记参加选举的村民名单和选举结果报告单在内的选举档案，交村民委员会保存至下一届村民委员会选举产生时止，并将选举结果报告单报乡、民族乡、镇的人民政府备案。
并列行为核对
-/
def check_7844bf58a150_35 : Rule := ⟨"选举结束时，村民选举委员会", "封存选票，建立包括封存的选票、登记参加选举的村民名单和选举结果报告单在内的选举档案，交村民委员会保存至下一届村民委员会选举产生时止", .none, "将选举结果报告单报乡、民族乡、镇的人民政府备案"⟩
theorem rule_7844bf58a150_35 (e : Evidence) :
    review check_7844bf58a150_35 e = .met ↔ fulfilled check_7844bf58a150_35 e :=
  met_iff check_7844bf58a150_35 e
example : tests check_7844bf58a150_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十七条（节选）　起草地方标准应当对相关事项进行预先研究、调查分析、试验验证，并征求有关部门、企业事业组织、社会团体、消费者组织、教育机构、科研机构和社会公众等意见。
并列行为核对
-/
def check_ba6f621dd53e_17 : Rule := ⟨"起草地方标准", "对相关事项进行预先研究、调查分析、试验验证", .none, "征求有关部门、企业事业组织、社会团体、消费者组织、教育机构、科研机构和社会公众等意见"⟩
theorem rule_ba6f621dd53e_17 (e : Evidence) :
    review check_ba6f621dd53e_17 e = .met ↔ fulfilled check_ba6f621dd53e_17 e :=
  met_iff check_ba6f621dd53e_17 e
example : tests check_ba6f621dd53e_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十九条（节选）　地方标准、团体标准、企业标准应当按照国务院标准化主管部门制定并公布的编号规则进行编号。
并列行为核对
-/
def check_ba6f621dd53e_29 : Rule := ⟨"地方标准、团体标准、企业标准", "按照国务院标准化主管部门制定", .none, "公布的编号规则进行编号"⟩
theorem rule_ba6f621dd53e_29 (e : Evidence) :
    review check_ba6f621dd53e_29 e = .met ↔ fulfilled check_ba6f621dd53e_29 e :=
  met_iff check_ba6f621dd53e_29 e
example : tests check_ba6f621dd53e_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十条（节选）　森林高火险期内，进入森林高火险区的，应当经县级以上人民政府批准，严格按照批准的时间、地点、范围活动，并接受县级以上人民政府林业主管部门的监督管理。
并列行为核对
-/
def check_016e878c4211_30 : Rule := ⟨"森林高火险期内，进入森林高火险区的，", "经县级以上人民政府批准，严格按照批准的时间、地点、范围活动", .none, "接受县级以上人民政府林业主管部门的监督管理"⟩
theorem rule_016e878c4211_30 (e : Evidence) :
    review check_016e878c4211_30 e = .met ↔ fulfilled check_016e878c4211_30 e :=
  met_iff check_016e878c4211_30 e
example : tests check_016e878c4211_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十三条（节选）　电力、电信线路和石油天然气管道的森林防火责任单位，应当在森林火灾危险地段开设防火隔离带，并组织人员进行巡护。
并列行为核对
-/
def check_016e878c4211_33 : Rule := ⟨"电力、电信线路和石油天然气管道的森林防火责任单位，", "在森林火灾危险地段开设防火隔离带", .none, "组织人员进行巡护"⟩
theorem rule_016e878c4211_33 (e : Evidence) :
    review check_016e878c4211_33 e = .met ↔ fulfilled check_016e878c4211_33 e :=
  met_iff check_016e878c4211_33 e
example : tests check_016e878c4211_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十九条（节选）　扑救森林火灾，应当坚持以人为本、科学组织、科学扑救的原则，及时疏散、撤离受火灾威胁的群众，并保障火灾扑救人员的生命安全。
并列行为核对
-/
def check_016e878c4211_39 : Rule := ⟨"扑救森林火灾，", "坚持以人为本、科学组织、科学扑救的原则，及时疏散、撤离受火灾威胁的群众", .none, "保障火灾扑救人员的生命安全"⟩
theorem rule_016e878c4211_39 (e : Evidence) :
    review check_016e878c4211_39 e = .met ↔ fulfilled check_016e878c4211_39 e :=
  met_iff check_016e878c4211_39 e
example : tests check_016e878c4211_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十条（节选）　各级气象主管机构所属的气象台站应当加强对可能影响当地生产生活的灾害性天气的监测和预报，及时将重大灾害性天气情报和预报向本级人民政府报告，并通报有关部门，
并列行为核对
-/
def check_9f629c603d43_20 : Rule := ⟨"各级气象主管机构所属的气象台站", "加强对可能影响当地生产生活的灾害性天气的监测和预报，及时将重大灾害性天气情报和预报向本级人民政府报告", .none, "通报有关部门"⟩
theorem rule_9f629c603d43_20 (e : Evidence) :
    review check_9f629c603d43_20 e = .met ↔ fulfilled check_9f629c603d43_20 e :=
  met_iff check_9f629c603d43_20 e
example : tests check_9f629c603d43_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十五条（节选）　省人民政府水行政主管部门应当每五年组织一次全省水土流失调查并公告调查结果，
并列行为核对
-/
def check_090c60e210c8_15 : Rule := ⟨"省人民政府水行政主管部门", "每五年组织一次全省水土流失调查", .none, "公告调查结果"⟩
theorem rule_090c60e210c8_15 (e : Evidence) :
    review check_090c60e210c8_15 e = .met ↔ fulfilled check_090c60e210c8_15 e :=
  met_iff check_090c60e210c8_15 e
example : tests check_090c60e210c8_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十五条（节选）　对采伐区和集材道应当采取防止水土流失的措施，并在采伐后及时进行更新造林。
并列行为核对
-/
def check_090c60e210c8_25 : Rule := ⟨"对采伐区和集材道", "采取防止水土流失的措施", .none, "在采伐后及时进行更新造林"⟩
theorem rule_090c60e210c8_25 (e : Evidence) :
    review check_090c60e210c8_25 e = .met ↔ fulfilled check_090c60e210c8_25 e :=
  met_iff check_090c60e210c8_25 e
example : tests check_090c60e210c8_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第三十二条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取措施保证不产生新的危害。
并列行为核对
-/
def check_090c60e210c8_32 : Rule := ⟨"不能综合利用，确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取措施保证不产生新的危害"⟩
theorem rule_090c60e210c8_32 (e : Evidence) :
    review check_090c60e210c8_32 e = .met ↔ fulfilled check_090c60e210c8_32 e :=
  met_iff check_090c60e210c8_32 e
example : tests check_090c60e210c8_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第四十七条（节选）　水土流失危害事实的鉴定，应当由具有水土保持监测资质的机构承担，并对鉴定结论的真实性负责。
并列行为核对
-/
def check_090c60e210c8_47 : Rule := ⟨"水土流失危害事实的鉴定，", "由具有水土保持监测资质的机构承担", .none, "对鉴定结论的真实性负责"⟩
theorem rule_090c60e210c8_47 (e : Evidence) :
    review check_090c60e210c8_47 e = .met ↔ fulfilled check_090c60e210c8_47 e :=
  met_iff check_090c60e210c8_47 e
example : tests check_090c60e210c8_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第九条（节选）　编制水能资源开发利用规划，应当进行科学论证，并征求有关单位和公众的意见。
并列行为核对
-/
def check_a85a2dc4d327_9 : Rule := ⟨"编制水能资源开发利用规划，", "进行科学论证", .none, "征求有关单位和公众的意见"⟩
theorem rule_a85a2dc4d327_9 (e : Evidence) :
    review check_a85a2dc4d327_9 e = .met ↔ fulfilled check_a85a2dc4d327_9 e :=
  met_iff check_a85a2dc4d327_9 e
example : tests check_a85a2dc4d327_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十五条（节选）　从事港口经营活动，应当向当地县级以上人民政府交通运输主管部门申请办理港口经营许可证，并依法办理工商登记。
并列依据核对
-/
def check_b768892dad70_15 : Rule := ⟨"从事港口经营活动，", "向当地县级以上人民政府交通运输主管部门申请办理港口经营许可证", .legalBasis "依法", "办理工商登记"⟩
theorem rule_b768892dad70_15 (e : Evidence) :
    review check_b768892dad70_15 e = .met ↔ fulfilled check_b768892dad70_15 e :=
  met_iff check_b768892dad70_15 e
example : tests check_b768892dad70_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十六条（节选）　各级河湖长应当按照规定的巡查周期和巡查事项，对其责任河湖进行巡查，对河湖管理保护工作进行督促和监督，并如实记载巡查情况。
并列方式核对
-/
def check_9a0e18412545_26 : Rule := ⟨"各级河湖长", "按照规定的巡查周期和巡查事项，对其责任河湖进行巡查，对河湖管理保护工作进行督促和监督", .form "如实", "记载巡查情况"⟩
theorem rule_9a0e18412545_26 (e : Evidence) :
    review check_9a0e18412545_26 e = .met ↔ fulfilled check_9a0e18412545_26 e :=
  met_iff check_9a0e18412545_26 e
example : tests check_9a0e18412545_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第三十五条（节选）　在本省行政区域内建设卫星导航定位基准站的，建设单位应当按照国家有关规定，报省人民政府测绘地理信息主管部门备案，并纳入全省卫星导航定位基准服务系统。
并列行为核对
-/
def check_6d08c8f9923f_35 : Rule := ⟨"在本省行政区域内建设卫星导航定位基准站的，建设单位", "按照国家有关规定，报省人民政府测绘地理信息主管部门备案", .none, "纳入全省卫星导航定位基准服务系统"⟩
theorem rule_6d08c8f9923f_35 (e : Evidence) :
    review check_6d08c8f9923f_35 e = .met ↔ fulfilled check_6d08c8f9923f_35 e :=
  met_iff check_6d08c8f9923f_35 e
example : tests check_6d08c8f9923f_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十五条（节选）　从事惊险娱乐项目的经营者，应当具备保障消费者人身安全的技术条件、服务设备和必要的救护设施，并制定应急预案，
并列行为核对
-/
def check_e9cd50e8c94a_15 : Rule := ⟨"从事惊险娱乐项目的经营者，", "具备保障消费者人身安全的技术条件、服务设备和必要的救护设施", .none, "制定应急预案"⟩
theorem rule_e9cd50e8c94a_15 (e : Evidence) :
    review check_e9cd50e8c94a_15 e = .met ↔ fulfilled check_e9cd50e8c94a_15 e :=
  met_iff check_e9cd50e8c94a_15 e
example : tests check_e9cd50e8c94a_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十八条（节选）　经营者应当保存能够证明进货来源的原始发票等凭证，并建立台账。
并列行为核对
-/
def check_e9cd50e8c94a_18 : Rule := ⟨"经营者", "保存能够证明进货来源的原始发票等凭证", .none, "建立台账"⟩
theorem rule_e9cd50e8c94a_18 (e : Evidence) :
    review check_e9cd50e8c94a_18 e = .met ↔ fulfilled check_e9cd50e8c94a_18 e :=
  met_iff check_e9cd50e8c94a_18 e
example : tests check_e9cd50e8c94a_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省矿产资源开发利用保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aab530989
原文节选
第七条（节选）　法律规定应当编制行业规划的，按照法律规定编制，并纳入省矿产资源总体规划。
并列行为核对
-/
def check_60f8bc77ca1d_7 : Rule := ⟨"法律规定", "编制行业规划的，按照法律规定编制", .none, "纳入省矿产资源总体规划"⟩
theorem rule_60f8bc77ca1d_7 (e : Evidence) :
    review check_60f8bc77ca1d_7 e = .met ↔ fulfilled check_60f8bc77ca1d_7 e :=
  met_iff check_60f8bc77ca1d_7 e
example : tests check_60f8bc77ca1d_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十九条（节选）　科协应当促进所属科学技术团体与企业的协作，并充分发挥企业科协组织的作用，
并列行为核对
-/
def check_574836463789_19 : Rule := ⟨"科协", "促进所属科学技术团体与企业的协作", .none, "充分发挥企业科协组织的作用"⟩
theorem rule_574836463789_19 (e : Evidence) :
    review check_574836463789_19 e = .met ↔ fulfilled check_574836463789_19 e :=
  met_iff check_574836463789_19 e
example : tests check_574836463789_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十一条（节选）　县级人民政府以及乡镇人民政府、街道办事处应当加强本区域内不可移动红色资源建设控制地带的秩序管理，并对周边道路、街区景观进行综合整治，
并列行为核对
-/
def check_72d025b3457e_21 : Rule := ⟨"县级人民政府以及乡镇人民政府、街道办事处", "加强本区域内不可移动红色资源建设控制地带的秩序管理", .none, "对周边道路、街区景观进行综合整治"⟩
theorem rule_72d025b3457e_21 (e : Evidence) :
    review check_72d025b3457e_21 e = .met ↔ fulfilled check_72d025b3457e_21 e :=
  met_iff check_72d025b3457e_21 e
example : tests check_72d025b3457e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十五条（节选）　火车站、公路客运站、机场应当为老年人提供优先购票、检票等优待服务，并设置一定数量具有明显标志的老年人候车（机）座位。
并列行为核对
-/
def check_d20e77ef9e0b_45 : Rule := ⟨"火车站、公路客运站、机场", "为老年人提供优先购票、检票等优待服务", .none, "设置一定数量具有明显标志的老年人候车（机）座位"⟩
theorem rule_d20e77ef9e0b_45 (e : Evidence) :
    review check_d20e77ef9e0b_45 e = .met ↔ fulfilled check_d20e77ef9e0b_45 e :=
  met_iff check_d20e77ef9e0b_45 e
example : tests check_d20e77ef9e0b_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第三十四条（节选）　耕地所有者与使用者应当接受县级以上人民政府有关行政主管部门对耕地质量进行的监督检查，并如实提供有关情况和资料。
并列方式核对
-/
def check_aed8d7f8c4bc_34 : Rule := ⟨"耕地所有者与使用者", "接受县级以上人民政府有关行政主管部门对耕地质量进行的监督检查", .form "如实", "提供有关情况和资料"⟩
theorem rule_aed8d7f8c4bc_34 (e : Evidence) :
    review check_aed8d7f8c4bc_34 e = .met ↔ fulfilled check_aed8d7f8c4bc_34 e :=
  met_iff check_aed8d7f8c4bc_34 e
example : tests check_aed8d7f8c4bc_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第二十九条（节选）　工业企业的供、用水装置应当按照国家有关规范及产品标准要求设计、制造和安装，并定期检测和维护，
并列时效核对
-/
def check_79cf5b887d7a_29 : Rule := ⟨"工业企业的供、用水装置", "按照国家有关规范及产品标准要求设计、制造和安装", .timing "定期", "检测和维护"⟩
theorem rule_79cf5b887d7a_29 (e : Evidence) :
    review check_79cf5b887d7a_29 e = .met ↔ fulfilled check_79cf5b887d7a_29 e :=
  met_iff check_79cf5b887d7a_29 e
example : tests check_79cf5b887d7a_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第二十七条（节选）　对严重沙化、退化、盐碱化的草原和荒漠化的土地，各级人民政府应当划定治理区，鼓励单位和个人认治荒漠化土地，实行草原生态综合治理，并依法保护治理者的合法权益。
并列依据核对
-/
def check_2aea0b61f66b_27 : Rule := ⟨"对严重沙化、退化、盐碱化的草原和荒漠化的土地，各级人民政府", "划定治理区，鼓励单位和个人认治荒漠化土地，实行草原生态综合治理", .legalBasis "依法", "保护治理者的合法权益"⟩
theorem rule_2aea0b61f66b_27 (e : Evidence) :
    review check_2aea0b61f66b_27 e = .met ↔ fulfilled check_2aea0b61f66b_27 e :=
  met_iff check_2aea0b61f66b_27 e
example : tests check_2aea0b61f66b_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第六条（节选）　有关部门应当加强预算执行管理，强化财政专项资金监督，按照规定的条件、范围、标准等管理财政专项资金，并督促资金使用单位规范财务管理、按照规定用途使用。
并列行为核对
-/
def check_1dc403572e10_6 : Rule := ⟨"有关部门", "加强预算执行管理，强化财政专项资金监督，按照规定的条件、范围、标准等管理财政专项资金", .none, "督促资金使用单位规范财务管理、按照规定用途使用"⟩
theorem rule_1dc403572e10_6 (e : Evidence) :
    review check_1dc403572e10_6 e = .met ↔ fulfilled check_1dc403572e10_6 e :=
  met_iff check_1dc403572e10_6 e
example : tests check_1dc403572e10_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第八条（节选）　集贸市场主办者应当设置符合规定标准、供消费者复测商品量的计量器具，并负责保管、维护，
并列行为核对
-/
def check_b7724ec948d2_8 : Rule := ⟨"集贸市场主办者", "设置符合规定标准、供消费者复测商品量的计量器具", .none, "负责保管、维护"⟩
theorem rule_b7724ec948d2_8 (e : Evidence) :
    review check_b7724ec948d2_8 e = .met ↔ fulfilled check_b7724ec948d2_8 e :=
  met_iff check_b7724ec948d2_8 e
example : tests check_b7724ec948d2_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十条（节选）　进入我国边境地区从事探亲、旅游、边民互市贸易以及经过批准从事其他活动的毗邻国家人员，应当在批准的范围内活动，并严格遵守有关规定。
并列行为核对
-/
def check_002ece5ef011_20 : Rule := ⟨"进入我国边境地区从事探亲、旅游、边民互市贸易以及经过批准从事其他活动的毗邻国家人员，", "在批准的范围内活动", .none, "严格遵守有关规定"⟩
theorem rule_002ece5ef011_20 (e : Evidence) :
    review check_002ece5ef011_20 e = .met ↔ fulfilled check_002ece5ef011_20 e :=
  met_iff check_002ece5ef011_20 e
example : tests check_002ece5ef011_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二十七条（节选）　边境地区县级以上人民政府应当在上述范围内组织设置地面警示标志并加强日常巡查。
并列行为核对
-/
def check_002ece5ef011_27 : Rule := ⟨"边境地区县级以上人民政府", "在上述范围内组织设置地面警示标志", .none, "加强日常巡查"⟩
theorem rule_002ece5ef011_27 (e : Evidence) :
    review check_002ece5ef011_27 e = .met ↔ fulfilled check_002ece5ef011_27 e :=
  met_iff check_002ece5ef011_27 e
example : tests check_002ece5ef011_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十三条（节选）　以填埋方式进行垃圾处理的，垃圾填埋场的运营、管理单位，应当采取防渗漏等措施，建设地下水水质监测井进行监测，并对垃圾渗滤液依法进行处置，
并列行为核对
-/
def check_219ff7648ca9_53 : Rule := ⟨"以填埋方式进行垃圾处理的，垃圾填埋场的运营、管理单位，", "采取防渗漏等措施，建设地下水水质监测井进行监测", .none, "对垃圾渗滤液依法进行处置"⟩
theorem rule_219ff7648ca9_53 (e : Evidence) :
    review check_219ff7648ca9_53 e = .met ↔ fulfilled check_219ff7648ca9_53 e :=
  met_iff check_219ff7648ca9_53 e
example : tests check_219ff7648ca9_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十六条（节选）　从事通信设施建设的勘察、设计、施工、监理等单位和人员，应当依法取得相应的资质和资格，并在资质和资格规定的等级范围内从事相关活动。
并列行为核对
-/
def check_f9868d94c22d_16 : Rule := ⟨"从事通信设施建设的勘察、设计、施工、监理等单位和人员，", "依法取得相应的资质和资格", .none, "在资质和资格规定的等级范围内从事相关活动"⟩
theorem rule_f9868d94c22d_16 (e : Evidence) :
    review check_f9868d94c22d_16 e = .met ↔ fulfilled check_f9868d94c22d_16 e :=
  met_iff check_f9868d94c22d_16 e
example : tests check_f9868d94c22d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十一条（节选）　对超过一个月确认无法转交的邮件，应当签注意见并妥善保管，
并列行为核对
-/
def check_efd5e265efff_21 : Rule := ⟨"对超过一个月确认无法转交的邮件，", "签注意见", .none, "妥善保管"⟩
theorem rule_efd5e265efff_21 (e : Evidence) :
    review check_efd5e265efff_21 e = .met ↔ fulfilled check_efd5e265efff_21 e :=
  met_iff check_efd5e265efff_21 e
example : tests check_efd5e265efff_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十九条（节选）　有关责任人员必须坚守岗位，及时掌握汛情，并按照防御洪水方案和汛期调度运用计划进行调度。
并列行为核对
-/
def check_b7f3355d82a7_29 : Rule := ⟨"有关责任人员", "坚守岗位，及时掌握汛情", .none, "按照防御洪水方案和汛期调度运用计划进行调度"⟩
theorem rule_b7f3355d82a7_29 (e : Evidence) :
    review check_b7f3355d82a7_29 e = .met ↔ fulfilled check_b7f3355d82a7_29 e :=
  met_iff check_b7f3355d82a7_29 e
example : tests check_b7f3355d82a7_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十八条（节选）　从事地震安全性评价的单位应当具备承担工作必要的技术人员和技术条件，并对地震安全性评价报告的质量负责。
并列行为核对
-/
def check_2d817a16367d_28 : Rule := ⟨"从事地震安全性评价的单位", "具备承担工作必要的技术人员和技术条件", .none, "对地震安全性评价报告的质量负责"⟩
theorem rule_2d817a16367d_28 (e : Evidence) :
    review check_2d817a16367d_28 e = .met ↔ fulfilled check_2d817a16367d_28 e :=
  met_iff check_2d817a16367d_28 e
example : tests check_2d817a16367d_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十一条（节选）　开采矿泉水的采矿权人，应当对其开采的矿泉水井（泉）进行动态监测并建立监测档案。
并列行为核对
-/
def check_c29aecaf7aab_21 : Rule := ⟨"开采矿泉水的采矿权人，", "对其开采的矿泉水井（泉）进行动态监测", .none, "建立监测档案"⟩
theorem rule_c29aecaf7aab_21 (e : Evidence) :
    review check_c29aecaf7aab_21 e = .met ↔ fulfilled check_c29aecaf7aab_21 e :=
  met_iff check_c29aecaf7aab_21 e
example : tests check_c29aecaf7aab_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第八条（节选）　国有农场应当对其经营管理范围内的黑土地加强保护，充分发挥示范作用，并依法接受监督检查。
并列依据核对
-/
def check_39b7b0810824_8 : Rule := ⟨"国有农场", "对其经营管理范围内的黑土地加强保护，充分发挥示范作用", .legalBasis "依法", "接受监督检查"⟩
theorem rule_39b7b0810824_8 (e : Evidence) :
    review check_39b7b0810824_8 e = .met ↔ fulfilled check_39b7b0810824_8 e :=
  met_iff check_39b7b0810824_8 e
example : tests check_39b7b0810824_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十三条（节选）　编制保护区总体规划应当经过听证、论证等程序，并征求保护区保护工作联席会议成员单位和社会公众的意见。
并列行为核对
-/
def check_9c86af92abd7_13 : Rule := ⟨"编制保护区总体规划", "经过听证、论证等程序", .none, "征求保护区保护工作联席会议成员单位和社会公众的意见"⟩
theorem rule_9c86af92abd7_13 (e : Evidence) :
    review check_9c86af92abd7_13 e = .met ↔ fulfilled check_9c86af92abd7_13 e :=
  met_iff check_9c86af92abd7_13 e
example : tests check_9c86af92abd7_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
