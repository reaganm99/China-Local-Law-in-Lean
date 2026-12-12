import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十二条（节选）　县级人民政府绿化委员会办公室应当按照属地管理原则，根据义务植树规划制定义务植树年度实施计划，并将义务植树年度实施计划下达到乡镇人民政府、街道办事处（社区），
并列行为核对
-/
def check_2893ef6bba5b_12 : Rule := ⟨"县级人民政府绿化委员会办公室", "按照属地管理原则，根据义务植树规划制定义务植树年度实施计划", .none, "将义务植树年度实施计划下达到乡镇人民政府、街道办事处（社区）"⟩
theorem rule_2893ef6bba5b_12 (e : Evidence) :
    review check_2893ef6bba5b_12 e = .met ↔ fulfilled check_2893ef6bba5b_12 e :=
  met_iff check_2893ef6bba5b_12 e
example : tests check_2893ef6bba5b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十六条（节选）　露天开采煤矿企业应当严格控制采煤活动扰动范围，按照边开采、边恢复原则，及时落实各项生态重建与恢复措施，并定期进行效果评估。
并列时效核对
-/
def check_560d0390d2af_36 : Rule := ⟨"露天开采煤矿企业", "严格控制采煤活动扰动范围，按照边开采、边恢复原则，及时落实各项生态重建与恢复措施", .timing "定期", "进行效果评估"⟩
theorem rule_560d0390d2af_36 (e : Evidence) :
    review check_560d0390d2af_36 e = .met ↔ fulfilled check_560d0390d2af_36 e :=
  met_iff check_560d0390d2af_36 e
example : tests check_560d0390d2af_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十六条（节选）　乡、民族乡、镇人民代表大会代表应当同选民保持密切联系，定期走访选民，听取群众呼声，并通过代表联络站（室）、网站等，
并列行为核对
-/
def check_4e7888ee4e7a_26 : Rule := ⟨"乡、民族乡、镇人民代表大会代表", "同选民保持密切联系，定期走访选民，听取群众呼声", .none, "通过代表联络站（室）、网站等"⟩
theorem rule_4e7888ee4e7a_26 (e : Evidence) :
    review check_4e7888ee4e7a_26 e = .met ↔ fulfilled check_4e7888ee4e7a_26 e :=
  met_iff check_4e7888ee4e7a_26 e
example : tests check_4e7888ee4e7a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十二条（节选）　建设单位负责交通建设工程项目的环境影响评价文件和水土保持措施审批的申报，应当将施工过程中对环境保护和水土保持的具体要求列入招标文件和合同条款，并督促施工单位具体落实。
并列行为核对
-/
def check_847767d81c15_12 : Rule := ⟨"建设单位负责交通建设工程项目的环境影响评价文件和水土保持措施审批的申报，", "将施工过程中对环境保护和水土保持的具体要求列入招标文件和合同条款", .none, "督促施工单位具体落实"⟩
theorem rule_847767d81c15_12 (e : Evidence) :
    review check_847767d81c15_12 e = .met ↔ fulfilled check_847767d81c15_12 e :=
  met_iff check_847767d81c15_12 e
example : tests check_847767d81c15_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十一条（节选）　交通建设项目有多个勘察、设计单位的，应当由一个单位负责整个项目勘察、设计的总体协调及资料汇总工作，并对勘察、设计的质量负总责，
并列行为核对
-/
def check_847767d81c15_21 : Rule := ⟨"交通建设项目有多个勘察、设计单位的，", "由一个单位负责整个项目勘察、设计的总体协调及资料汇总工作", .none, "对勘察、设计的质量负总责"⟩
theorem rule_847767d81c15_21 (e : Evidence) :
    review check_847767d81c15_21 e = .met ↔ fulfilled check_847767d81c15_21 e :=
  met_iff check_847767d81c15_21 e
example : tests check_847767d81c15_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十九条（节选）　施工单位应当将施工现场的办公区、生活区、作业区分开设置，并保持安全距离，
并列行为核对
-/
def check_847767d81c15_39 : Rule := ⟨"施工单位", "将施工现场的办公区、生活区、作业区分开设置", .none, "保持安全距离"⟩
theorem rule_847767d81c15_39 (e : Evidence) :
    review check_847767d81c15_39 e = .met ↔ fulfilled check_847767d81c15_39 e :=
  met_iff check_847767d81c15_39 e
example : tests check_847767d81c15_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第七条（节选）　交通运输综合行政执法事项实行目录管理制度，目录应当明确事项名称、职权类型、实施依据、实施主体、责任层级等基本要素，并纳入行政执法监督管理事项。
并列行为核对
-/
def check_b9bc408a4d77_7 : Rule := ⟨"交通运输综合行政执法事项实行目录管理制度，目录", "明确事项名称、职权类型、实施依据、实施主体、责任层级等基本要素", .none, "纳入行政执法监督管理事项"⟩
theorem rule_b9bc408a4d77_7 (e : Evidence) :
    review check_b9bc408a4d77_7 e = .met ↔ fulfilled check_b9bc408a4d77_7 e :=
  met_iff check_b9bc408a4d77_7 e
example : tests check_b9bc408a4d77_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第八条（节选）　交通运输综合行政执法事项目录应当根据编制依据的变化及时进行动态调整，并向社会公布。
并列公开核对
-/
def check_b9bc408a4d77_8 : Rule := ⟨"交通运输综合行政执法事项目录", "根据编制依据的变化及时进行动态调整", .audience "向社会", "公布"⟩
theorem rule_b9bc408a4d77_8 (e : Evidence) :
    review check_b9bc408a4d77_8 e = .met ↔ fulfilled check_b9bc408a4d77_8 e :=
  met_iff check_b9bc408a4d77_8 e
example : tests check_b9bc408a4d77_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第三十二条（节选）　对不守诚信、信誉不良的机构和个人，应当提出劝告并通过适当形式予以公布。
并列行为核对
-/
def check_2b19ec6605ac_32 : Rule := ⟨"对不守诚信、信誉不良的机构和个人，", "提出劝告", .none, "通过适当形式予以公布"⟩
theorem rule_2b19ec6605ac_32 (e : Evidence) :
    review check_2b19ec6605ac_32 e = .met ↔ fulfilled check_2b19ec6605ac_32 e :=
  met_iff check_2b19ec6605ac_32 e
example : tests check_2b19ec6605ac_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第九条（节选）　从事人工影响天气的作业单位应当符合省气象主管机构规定的条件，并接受县级以上气象主管机构的监督和管理。
并列行为核对
-/
def check_ee558237ce8d_9 : Rule := ⟨"从事人工影响天气的作业单位", "符合省气象主管机构规定的条件", .none, "接受县级以上气象主管机构的监督和管理"⟩
theorem rule_ee558237ce8d_9 (e : Evidence) :
    review check_ee558237ce8d_9 e = .met ↔ fulfilled check_ee558237ce8d_9 e :=
  met_iff check_ee558237ce8d_9 e
example : tests check_ee558237ce8d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十七条（节选）　省人大选举任免联络委员会应当将代表建议办理工作的综合情况向省人大常委会报告,并将报告印发省人民代表大会会议。
并列行为核对
-/
def check_50fde4d989b9_47 : Rule := ⟨"省人大选举任免联络委员会", "将代表建议办理工作的综合情况向省人大常委会报告,", .none, "将报告印发省人民代表大会会议"⟩
theorem rule_50fde4d989b9_47 (e : Evidence) :
    review check_50fde4d989b9_47 e = .met ↔ fulfilled check_50fde4d989b9_47 e :=
  met_iff check_50fde4d989b9_47 e
example : tests check_50fde4d989b9_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第九条（节选）　常务委员会举行会议，应当在会议举行的7日以前，将开会日期及建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员，并将会议的主要文件同时送达。
并列行为核对
-/
def check_8e9648ee3ad4_9 : Rule := ⟨"常务委员会举行会议，", "在会议举行的7日以前，将开会日期及建议会议讨论的主要事项，通知常务委员会组成人员和列席会议的人员", .none, "将会议的主要文件同时送达"⟩
theorem rule_8e9648ee3ad4_9 (e : Evidence) :
    review check_8e9648ee3ad4_9 e = .met ↔ fulfilled check_8e9648ee3ad4_9 e :=
  met_iff check_8e9648ee3ad4_9 e
example : tests check_8e9648ee3ad4_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第三十八条（节选）　在每届省人民代表大会第一次会议上提出的工作报告，应当对上届工作进行总结，并对下届工作提出建议。
并列行为核对
-/
def check_98c09cfc92aa_38 : Rule := ⟨"在每届省人民代表大会第一次会议上提出的工作报告，", "对上届工作进行总结", .none, "对下届工作提出建议"⟩
theorem rule_98c09cfc92aa_38 (e : Evidence) :
    review check_98c09cfc92aa_38 e = .met ↔ fulfilled check_98c09cfc92aa_38 e :=
  met_iff check_98c09cfc92aa_38 e
example : tests check_98c09cfc92aa_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第十六条（节选）　供销合作社应当依法接受有关部门的审计监督，并实行内部审计监督制度。
并列行为核对
-/
def check_8cb4a4378733_16 : Rule := ⟨"供销合作社", "依法接受有关部门的审计监督", .none, "实行内部审计监督制度"⟩
theorem rule_8cb4a4378733_16 (e : Evidence) :
    review check_8cb4a4378733_16 e = .met ↔ fulfilled check_8cb4a4378733_16 e :=
  met_iff check_8cb4a4378733_16 e
example : tests check_8cb4a4378733_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十六条（节选）　向社会提供公共服务的单位，应当将服务承诺、收费标准、办事程序等信息通过网站及其他方式及时向社会公开，并逐步采用信息化手段开展业务办理工作。
并列行为核对
-/
def check_ad01ba2e01b0_16 : Rule := ⟨"向社会提供公共服务的单位，", "将服务承诺、收费标准、办事程序等信息通过网站及其他方式及时向社会公开", .none, "逐步采用信息化手段开展业务办理工作"⟩
theorem rule_ad01ba2e01b0_16 (e : Evidence) :
    review check_ad01ba2e01b0_16 e = .met ↔ fulfilled check_ad01ba2e01b0_16 e :=
  met_iff check_ad01ba2e01b0_16 e
example : tests check_ad01ba2e01b0_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十三条（节选）　鉴定机构和鉴定人应当制作书面鉴定结论，并在鉴定书上盖章、签名。
并列行为核对
-/
def check_a9b8c7ab3dbf_23 : Rule := ⟨"鉴定机构和鉴定人", "制作书面鉴定结论", .none, "在鉴定书上盖章、签名"⟩
theorem rule_a9b8c7ab3dbf_23 (e : Evidence) :
    review check_a9b8c7ab3dbf_23 e = .met ↔ fulfilled check_a9b8c7ab3dbf_23 e :=
  met_iff check_a9b8c7ab3dbf_23 e
example : tests check_a9b8c7ab3dbf_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十一条（节选）　公路建设的项目建议、可行性研究、勘察、设计、施工、竣（交）工验收和后评价等，应当按照国家和省有关规定进行，并符合公路工程技术标准。
并列行为核对
-/
def check_fe13ece2359a_11 : Rule := ⟨"公路建设的项目建议、可行性研究、勘察、设计、施工、竣（交）工验收和后评价等，", "按照国家和省有关规定进行", .none, "符合公路工程技术标准"⟩
theorem rule_fe13ece2359a_11 (e : Evidence) :
    review check_fe13ece2359a_11 e = .met ↔ fulfilled check_fe13ece2359a_11 e :=
  met_iff check_fe13ece2359a_11 e
example : tests check_fe13ece2359a_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十七条（节选）　固定超限检测站点应当规范执法，并公布监督电话。
并列行为核对
-/
def check_fe13ece2359a_37 : Rule := ⟨"固定超限检测站点", "规范执法", .none, "公布监督电话"⟩
theorem rule_fe13ece2359a_37 (e : Evidence) :
    review check_fe13ece2359a_37 e = .met ↔ fulfilled check_fe13ece2359a_37 e :=
  met_iff check_fe13ece2359a_37 e
example : tests check_fe13ece2359a_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十八条（节选）　违法超限运输车辆的认定，应当经过依法检定合格的计量检测设备检测，并按照国家有关违法超限运输认定标准执行。
并列行为核对
-/
def check_fe13ece2359a_38 : Rule := ⟨"违法超限运输车辆的认定，", "经过依法检定合格的计量检测设备检测", .none, "按照国家有关违法超限运输认定标准执行"⟩
theorem rule_fe13ece2359a_38 (e : Evidence) :
    review check_fe13ece2359a_38 e = .met ↔ fulfilled check_fe13ece2359a_38 e :=
  met_iff check_fe13ece2359a_38 e
example : tests check_fe13ece2359a_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第二十条（节选）　集体经济组织应当按照规定填报会计统计报表，定期向指定机关报送，并向集体经济组织成员公布。
并列行为核对
-/
def check_32375b969118_20 : Rule := ⟨"集体经济组织", "按照规定填报会计统计报表，定期向指定机关报送", .none, "向集体经济组织成员公布"⟩
theorem rule_32375b969118_20 (e : Evidence) :
    review check_32375b969118_20 e = .met ↔ fulfilled check_32375b969118_20 e :=
  met_iff check_32375b969118_20 e
example : tests check_32375b969118_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十五条（节选）　跨省引进的种用、乳用动物到达输入地后，货主应当按照规定对引进的种用、乳用动物进行隔离观察，并在24小时内向所在地县级人民政府动物卫生监督机构报告。
并列行为核对
-/
def check_77cfc6987009_25 : Rule := ⟨"跨省引进的种用、乳用动物到达输入地后，货主", "按照规定对引进的种用、乳用动物进行隔离观察", .none, "在24小时内向所在地县级人民政府动物卫生监督机构报告"⟩
theorem rule_77cfc6987009_25 (e : Evidence) :
    review check_77cfc6987009_25 e = .met ↔ fulfilled check_77cfc6987009_25 e :=
  met_iff check_77cfc6987009_25 e
example : tests check_77cfc6987009_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十七条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_934a29169caa_47 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_934a29169caa_47 (e : Evidence) :
    review check_934a29169caa_47 e = .met ↔ fulfilled check_934a29169caa_47 e :=
  met_iff check_934a29169caa_47 e
example : tests check_934a29169caa_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十四条（节选）　备案审查工作机构应当将常务委员会组成人员对备案审查工作情况报告的审议意见连同备案审查工作情况报告，一并交由有关制定机关研究处理。
并列行为核对
-/
def check_934a29169caa_54 : Rule := ⟨"备案审查工作机构", "将常务委员会组成人员对备案审查工作情况报告的审议意见连同备案审查工作情况报告，一", .none, "交由有关制定机关研究处理"⟩
theorem rule_934a29169caa_54 (e : Evidence) :
    review check_934a29169caa_54 e = .met ↔ fulfilled check_934a29169caa_54 e :=
  met_iff check_934a29169caa_54 e
example : tests check_934a29169caa_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第八条（节选）　向省人民代表大会提出的法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_3f94a88eb82f_8 : Rule := ⟨"向省人民代表大会提出的法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_3f94a88eb82f_8 (e : Evidence) :
    review check_3f94a88eb82f_8 e = .met ↔ fulfilled check_3f94a88eb82f_8 e :=
  met_iff check_3f94a88eb82f_8 e
example : tests check_3f94a88eb82f_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十七条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_3f94a88eb82f_17 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_3f94a88eb82f_17 (e : Evidence) :
    review check_3f94a88eb82f_17 e = .met ↔ fulfilled check_3f94a88eb82f_17 e :=
  met_iff check_3f94a88eb82f_17 e
example : tests check_3f94a88eb82f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十一条（节选）　主任会议、省人民政府、省人民代表大会各专门委员会提出的法规案，应当分别先经主任会议、省人民政府常务会议、省人民代表大会各专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_3f94a88eb82f_21 : Rule := ⟨"主任会议、省人民政府、省人民代表大会各专门委员会提出的法规案，", "分别先经主任会议、省人民政府常务会议、省人民代表大会各专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_3f94a88eb82f_21 (e : Evidence) :
    review check_3f94a88eb82f_21 e = .met ↔ fulfilled check_3f94a88eb82f_21 e :=
  met_iff check_3f94a88eb82f_21 e
example : tests check_3f94a88eb82f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十二条（节选）　向省人民代表大会常务委员会提出的法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_3f94a88eb82f_22 : Rule := ⟨"向省人民代表大会常务委员会提出的法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_3f94a88eb82f_22 (e : Evidence) :
    review check_3f94a88eb82f_22 e = .met ↔ fulfilled check_3f94a88eb82f_22 e :=
  met_iff check_3f94a88eb82f_22 e
example : tests check_3f94a88eb82f_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十七条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_3f94a88eb82f_37 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_3f94a88eb82f_37 (e : Evidence) :
    review check_3f94a88eb82f_37 e = .met ↔ fulfilled check_3f94a88eb82f_37 e :=
  met_iff check_3f94a88eb82f_37 e
example : tests check_3f94a88eb82f_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第三十七条（节选）　居民委员会成员因罢免、职务自行终止、辞职、补选等原因发生变化的，应当依法按照居务公开制度予以公告，及时办理交接手续，并报街道办事处备案。
并列行为核对
-/
def check_4b702b7d787b_37 : Rule := ⟨"居民委员会成员因罢免、职务自行终止、辞职、补选等原因发生变化的，", "依法按照居务公开制度予以公告，及时办理交接手续", .none, "报街道办事处备案"⟩
theorem rule_4b702b7d787b_37 (e : Evidence) :
    review check_4b702b7d787b_37 e = .met ↔ fulfilled check_4b702b7d787b_37 e :=
  met_iff check_4b702b7d787b_37 e
example : tests check_4b702b7d787b_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第二十条（节选）　入湖河流与夜郎湖交汇界面的水质超过规定标准时，夜郎湖所在地的县级以上人民政府应当向超标水源地所属的人民政府通报，并向上级人民政府生态环境主管部门报告，
并列行为核对
-/
def check_af61c35e1ea6_20 : Rule := ⟨"入湖河流与夜郎湖交汇界面的水质超过规定标准时，夜郎湖所在地的县级以上人民政府", "向超标水源地所属的人民政府通报", .none, "向上级人民政府生态环境主管部门报告"⟩
theorem rule_af61c35e1ea6_20 (e : Evidence) :
    review check_af61c35e1ea6_20 e = .met ↔ fulfilled check_af61c35e1ea6_20 e :=
  met_iff check_af61c35e1ea6_20 e
example : tests check_af61c35e1ea6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十三条（节选）　项目实施单位应当按照扶贫项目建设管理的有关规定开工建设项目，并在开工建设后10日内建立公示牌，
并列行为核对
-/
def check_fbfe4831ebdb_53 : Rule := ⟨"项目实施单位", "按照扶贫项目建设管理的有关规定开工建设项目", .none, "在开工建设后10日内建立公示牌"⟩
theorem rule_fbfe4831ebdb_53 (e : Evidence) :
    review check_fbfe4831ebdb_53 e = .met ↔ fulfilled check_fbfe4831ebdb_53 e :=
  met_iff check_fbfe4831ebdb_53 e
example : tests check_fbfe4831ebdb_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十四条（节选）　扶贫项目应当实行项目法人责任制、合同管理制、质量和安全保证制、公示公告制、项目档案登记制、竣工验收制、绩效评估制，并依法进行环境影响评价。
并列依据核对
-/
def check_fbfe4831ebdb_54 : Rule := ⟨"扶贫项目", "实行项目法人责任制、合同管理制、质量和安全保证制、公示公告制、项目档案登记制、竣工验收制、绩效评估制", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_fbfe4831ebdb_54 (e : Evidence) :
    review check_fbfe4831ebdb_54 e = .met ↔ fulfilled check_fbfe4831ebdb_54 e :=
  met_iff check_fbfe4831ebdb_54 e
example : tests check_fbfe4831ebdb_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十一条（节选）　政府投资的大数据工程应当进行需求分析，科学确定建设内容和投资规模，严格项目审批程序，并按照有关规定加强项目全过程管理，
并列行为核对
-/
def check_825fbb2010b8_41 : Rule := ⟨"政府投资的大数据工程", "进行需求分析，科学确定建设内容和投资规模，严格项目审批程序", .none, "按照有关规定加强项目全过程管理"⟩
theorem rule_825fbb2010b8_41 (e : Evidence) :
    review check_825fbb2010b8_41 e = .met ↔ fulfilled check_825fbb2010b8_41 e :=
  met_iff check_825fbb2010b8_41 e
example : tests check_825fbb2010b8_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六条（节选）　市、州人民政府应当根据与省人民政府签订的大气污染防治目标责任书，制定本级人民政府的大气污染防治计划，将目标任务分解纳入各县级人民政府及其负责人年度考核评价内容，并向社会公开考核结果。
并列公开核对
-/
def check_af8aece8f9ad_6 : Rule := ⟨"市、州人民政府", "根据与省人民政府签订的大气污染防治目标责任书，制定本级人民政府的大气污染防治计划，将目标任务分解纳入各县级人民政府及其负责人年度考核评价内容", .audience "向社会", "公开考核结果"⟩
theorem rule_af8aece8f9ad_6 (e : Evidence) :
    review check_af8aece8f9ad_6 e = .met ↔ fulfilled check_af8aece8f9ad_6 e :=
  met_iff check_af8aece8f9ad_6 e
example : tests check_af8aece8f9ad_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十一条（节选）　安顺屯堡所在地县级以上人民政府文化(文物)行政部门应当对安顺屯堡文化遗产进行普查登记和评估，设置保护标志，建立档案，并报上级文化(文物)行政部门备案。
并列行为核对
-/
def check_f0a9db752601_11 : Rule := ⟨"安顺屯堡所在地县级以上人民政府文化(文物)行政部门", "对安顺屯堡文化遗产进行普查登记和评估，设置保护标志，建立档案", .none, "报上级文化(文物)行政部门备案"⟩
theorem rule_f0a9db752601_11 (e : Evidence) :
    review check_f0a9db752601_11 e = .met ↔ fulfilled check_f0a9db752601_11 e :=
  met_iff check_f0a9db752601_11 e
example : tests check_f0a9db752601_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十二条（节选）　安顺市人民政府编制安顺屯堡文化遗产保护规划应当确定安顺屯堡文化遗产保护范围，并予以公布；
并列行为核对
-/
def check_f0a9db752601_12 : Rule := ⟨"安顺市人民政府编制安顺屯堡文化遗产保护规划", "确定安顺屯堡文化遗产保护范围", .none, "予以公布"⟩
theorem rule_f0a9db752601_12 (e : Evidence) :
    review check_f0a9db752601_12 e = .met ↔ fulfilled check_f0a9db752601_12 e :=
  met_iff check_f0a9db752601_12 e
example : tests check_f0a9db752601_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十八条（节选）　出境时已终止社会保险关系的，回国定居、恢复工作后，应当重新进行社会保险登记并缴纳社会保险费，
并列行为核对
-/
def check_a0ab15c35129_18 : Rule := ⟨"出境时已终止社会保险关系的，回国定居、恢复工作后，", "重新进行社会保险登记", .none, "缴纳社会保险费"⟩
theorem rule_a0ab15c35129_18 (e : Evidence) :
    review check_a0ab15c35129_18 e = .met ↔ fulfilled check_a0ab15c35129_18 e :=
  met_iff check_a0ab15c35129_18 e
example : tests check_a0ab15c35129_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第六条（节选）　编制水资源规划应当对水资源进行综合科学考察、调查评价和分析，并按照水资源和水环境承载能力，
并列行为核对
-/
def check_76fa98a93921_6 : Rule := ⟨"编制水资源规划", "对水资源进行综合科学考察、调查评价和分析", .none, "按照水资源和水环境承载能力"⟩
theorem rule_76fa98a93921_6 (e : Evidence) :
    review check_76fa98a93921_6 e = .met ↔ fulfilled check_76fa98a93921_6 e :=
  met_iff check_76fa98a93921_6 e
example : tests check_76fa98a93921_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十三条（节选）　取得取水许可证的单位和个人，应当在取水口安装经法定检验机构检定合格的取水计量器具，并保证取水计量器具正常运行。
并列行为核对
-/
def check_76fa98a93921_23 : Rule := ⟨"取得取水许可证的单位和个人，", "在取水口安装经法定检验机构检定合格的取水计量器具", .none, "保证取水计量器具正常运行"⟩
theorem rule_76fa98a93921_23 (e : Evidence) :
    review check_76fa98a93921_23 e = .met ↔ fulfilled check_76fa98a93921_23 e :=
  met_iff check_76fa98a93921_23 e
example : tests check_76fa98a93921_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第二十二条（节选）　委托由双方协商，委托书应当载明委托的具体事项、权限、期限等内容，并向社会公布。
并列公开核对
-/
def check_ed63417f03ac_22 : Rule := ⟨"委托由双方协商，委托书", "载明委托的具体事项、权限、期限等内容", .audience "向社会", "公布"⟩
theorem rule_ed63417f03ac_22 (e : Evidence) :
    review check_ed63417f03ac_22 e = .met ↔ fulfilled check_ed63417f03ac_22 e :=
  met_iff check_ed63417f03ac_22 e
example : tests check_ed63417f03ac_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十四条（节选）　设立广播电视台（站），必须经同级人民政府同意，逐级上报省人民政府广播电视行政管理部门按照有关规定审批，并按照《中华人民共和国无线电管理条例》和有关规定办理证照。
并列行为核对
-/
def check_375899f30040_14 : Rule := ⟨"设立广播电视台（站），", "经同级人民政府同意，逐级上报省人民政府广播电视行政管理部门按照有关规定审批", .none, "按照《中华人民共和国无线电管理条例》和有关规定办理证照"⟩
theorem rule_375899f30040_14 (e : Evidence) :
    review check_375899f30040_14 e = .met ↔ fulfilled check_375899f30040_14 e :=
  met_iff check_375899f30040_14 e
example : tests check_375899f30040_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十七条（节选）　建设单位应当向勘察、设计、施工单位提供施工现场及毗邻区域内供水、排水、供电、供气、供热、通信、广播电视等地下管线资料，地震、气象和水文观测资料，相邻建筑物和构筑物、地下工程的有关资料，并保证资料的真实、准确、完整。
并列行为核对
-/
def check_314e16b7b217_37 : Rule := ⟨"建设单位", "向勘察、设计、施工单位提供施工现场及毗邻区域内供水、排水、供电、供气、供热、通信、广播电视等地下管线资料，地震、气象和水文观测资料，相邻建筑物和构筑物、地下工程的有关资料", .none, "保证资料的真实、准确、完整"⟩
theorem rule_314e16b7b217_37 (e : Evidence) :
    review check_314e16b7b217_37 e = .met ↔ fulfilled check_314e16b7b217_37 e :=
  met_iff check_314e16b7b217_37 e
example : tests check_314e16b7b217_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十三条（节选）　慈善组织开展公开募捐活动，应当依法取得公开募捐资格，并按照国家有关规定备案。
并列行为核对
-/
def check_d6c709412b76_13 : Rule := ⟨"慈善组织开展公开募捐活动，", "依法取得公开募捐资格", .none, "按照国家有关规定备案"⟩
theorem rule_d6c709412b76_13 (e : Evidence) :
    review check_d6c709412b76_13 e = .met ↔ fulfilled check_d6c709412b76_13 e :=
  met_iff check_d6c709412b76_13 e
example : tests check_d6c709412b76_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十五条（节选）　合作开展公开募捐的，具有公开募捐资格的慈善组织应当对合作方进行评估，依法签订包括募捐目的、募得款物用途、募捐成本分担、管理费用、双方权利义务、法律责任等内容的书面协议，在募捐方案中载明合作方的相关信息，并对合作方的相关行为进行指导和监督。
并列行为核对
-/
def check_d6c709412b76_15 : Rule := ⟨"合作开展公开募捐的，具有公开募捐资格的慈善组织", "对合作方进行评估，依法签订包括募捐目的、募得款物用途、募捐成本分担、管理费用、双方权利义务、法律责任等内容的书面协议，在募捐方案中载明合作方的相关信息", .none, "对合作方的相关行为进行指导和监督"⟩
theorem rule_d6c709412b76_15 (e : Evidence) :
    review check_d6c709412b76_15 e = .met ↔ fulfilled check_d6c709412b76_15 e :=
  met_iff check_d6c709412b76_15 e
example : tests check_d6c709412b76_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十六条（节选）　在线政务服务平台应当具备授权代理、亲友代办等功能，并设置便捷通道，
并列行为核对
-/
def check_8c04426c8c57_46 : Rule := ⟨"在线政务服务平台", "具备授权代理、亲友代办等功能", .none, "设置便捷通道"⟩
theorem rule_8c04426c8c57_46 (e : Evidence) :
    review check_8c04426c8c57_46 e = .met ↔ fulfilled check_8c04426c8c57_46 e :=
  met_iff check_8c04426c8c57_46 e
example : tests check_8c04426c8c57_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十八条（节选）　县级以上人民政府应当根据考核评价标准，每年对本级行政机关、下级人民政府数据共享目录和开放目录的维护管理、数据采集与更新、数据共享开放、数据使用、数据开发利用效果等情况进行考核评价，定期通报评价结果并纳入年度目标考核；
并列行为核对
-/
def check_edf5d9e01731_38 : Rule := ⟨"县级以上人民政府", "根据考核评价标准，每年对本级行政机关、下级人民政府数据共享目录和开放目录的维护管理、数据采集与更新、数据共享开放、数据使用、数据开发利用效果等情况进行考核评价，定期通报评价结果", .none, "纳入年度目标考核"⟩
theorem rule_edf5d9e01731_38 (e : Evidence) :
    review check_edf5d9e01731_38 e = .met ↔ fulfilled check_edf5d9e01731_38 e :=
  met_iff check_edf5d9e01731_38 e
example : tests check_edf5d9e01731_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第八条（节选）　各级人民政府及其教育行政部门、有关部门、学校和其他教育机构，应当保障教师依法享有的权利，并采取措施改善教师的工作条件和生活条件。
并列行为核对
-/
def check_94309a0da2f0_8 : Rule := ⟨"各级人民政府及其教育行政部门、有关部门、学校和其他教育机构，", "保障教师依法享有的权利", .none, "采取措施改善教师的工作条件和生活条件"⟩
theorem rule_94309a0da2f0_8 (e : Evidence) :
    review check_94309a0da2f0_8 e = .met ↔ fulfilled check_94309a0da2f0_8 e :=
  met_iff check_94309a0da2f0_8 e
example : tests check_94309a0da2f0_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第二十七条（节选）　各地兴建的安居工程必须优先为教师提供房源，并按照房改政策优先解决无住房和住房困难的教师的住房问题。
并列行为核对
-/
def check_94309a0da2f0_27 : Rule := ⟨"各地兴建的安居工程", "优先为教师提供房源", .none, "按照房改政策优先解决无住房和住房困难的教师的住房问题"⟩
theorem rule_94309a0da2f0_27 (e : Evidence) :
    review check_94309a0da2f0_27 e = .met ↔ fulfilled check_94309a0da2f0_27 e :=
  met_iff check_94309a0da2f0_27 e
example : tests check_94309a0da2f0_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第八条（节选）　符合新型墙体材料发展规划和国家、省产业政策的新型墙体材料生产项目，县级以上人民政府及其有关部门应当在用地、资金等方面给予扶持，并执行国家相关税收优惠政策。
并列行为核对
-/
def check_4a6f1fae5f98_8 : Rule := ⟨"符合新型墙体材料发展规划和国家、省产业政策的新型墙体材料生产项目，县级以上人民政府及其有关部门", "在用地、资金等方面给予扶持", .none, "执行国家相关税收优惠政策"⟩
theorem rule_4a6f1fae5f98_8 (e : Evidence) :
    review check_4a6f1fae5f98_8 e = .met ↔ fulfilled check_4a6f1fae5f98_8 e :=
  met_iff check_4a6f1fae5f98_8 e
example : tests check_4a6f1fae5f98_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十七条（节选）　对可能危及旅游者人身、财产安全的旅游事项，旅游经营者应当事先向旅游者作出真实的说明和明确的警示，并采取安全防护措施。
并列行为核对
-/
def check_c368abf7ef45_57 : Rule := ⟨"对可能危及旅游者人身、财产安全的旅游事项，旅游经营者", "事先向旅游者作出真实的说明和明确的警示", .none, "采取安全防护措施"⟩
theorem rule_c368abf7ef45_57 (e : Evidence) :
    review check_c368abf7ef45_57 e = .met ↔ fulfilled check_c368abf7ef45_57 e :=
  met_iff check_c368abf7ef45_57 e
example : tests check_c368abf7ef45_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第三十七条（节选）　村民委员会成员因罢免、职务自行终止、辞职、补选等原因发生变化的，应当依法按照村务公开制度予以公告，及时办理交接手续，并报乡、民族乡、镇的人民政府备案。
并列行为核对
-/
def check_62ffca8ef43f_37 : Rule := ⟨"村民委员会成员因罢免、职务自行终止、辞职、补选等原因发生变化的，", "依法按照村务公开制度予以公告，及时办理交接手续", .none, "报乡、民族乡、镇的人民政府备案"⟩
theorem rule_62ffca8ef43f_37 (e : Evidence) :
    review check_62ffca8ef43f_37 e = .met ↔ fulfilled check_62ffca8ef43f_37 e :=
  met_iff check_62ffca8ef43f_37 e
example : tests check_62ffca8ef43f_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十三条（节选）　乡（镇）和村（居）所在地等人员活动较为密集的场所应当规划建设卫生公厕等公共服务设施，向公众开放并保持日常清洁。
并列行为核对
-/
def check_11dd5901e280_13 : Rule := ⟨"乡（镇）和村（居）所在地等人员活动较为密集的场所", "规划建设卫生公厕等公共服务设施，向公众开放", .none, "保持日常清洁"⟩
theorem rule_11dd5901e280_13 (e : Evidence) :
    review check_11dd5901e280_13 e = .met ↔ fulfilled check_11dd5901e280_13 e :=
  met_iff check_11dd5901e280_13 e
example : tests check_11dd5901e280_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十三条（节选）　县级人民政府林业主管部门应当委派二名以上工作人员进行用地现场查验，确定实物指标，填写《使用林地现场查验表》，并提出审核意见，
并列行为核对
-/
def check_8c6fef6b2cdb_23 : Rule := ⟨"县级人民政府林业主管部门", "委派二名以上工作人员进行用地现场查验，确定实物指标，填写《使用林地现场查验表》", .none, "提出审核意见"⟩
theorem rule_8c6fef6b2cdb_23 (e : Evidence) :
    review check_8c6fef6b2cdb_23 e = .met ↔ fulfilled check_8c6fef6b2cdb_23 e :=
  met_iff check_8c6fef6b2cdb_23 e
example : tests check_8c6fef6b2cdb_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十六条（节选）　通过政府购买服务方式辅助实现档案工作基本任务的单位，应当严格限定社会化服务范围，严格审核档案服务企业的信息安全保障能力和业务资质，并接受档案主管部门监督、指导和检查。
并列行为核对
-/
def check_97a7792f7b11_26 : Rule := ⟨"通过政府购买服务方式辅助实现档案工作基本任务的单位，", "严格限定社会化服务范围，严格审核档案服务企业的信息安全保障能力和业务资质", .none, "接受档案主管部门监督、指导和检查"⟩
theorem rule_97a7792f7b11_26 (e : Evidence) :
    review check_97a7792f7b11_26 e = .met ↔ fulfilled check_97a7792f7b11_26 e :=
  met_iff check_97a7792f7b11_26 e
example : tests check_97a7792f7b11_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第二十一条（节选）　评估机构应当按照国家和省有关森林资源资产评估的技术规程和办法进行评估，出具评估报告书，并对评估报告书的真实性负责。
并列行为核对
-/
def check_99079c04de67_21 : Rule := ⟨"评估机构", "按照国家和省有关森林资源资产评估的技术规程和办法进行评估，出具评估报告书", .none, "对评估报告书的真实性负责"⟩
theorem rule_99079c04de67_21 (e : Evidence) :
    review check_99079c04de67_21 e = .met ↔ fulfilled check_99079c04de67_21 e :=
  met_iff check_99079c04de67_21 e
example : tests check_99079c04de67_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十七条（节选）　森林高火险期内，进入森林高火险区的，应当经县级以上人民政府批准，严格按照批准的时间、地点、范围活动，并接受县级以上人民政府林业主管部门的监督管理。
并列行为核对
-/
def check_ac5a545a3520_17 : Rule := ⟨"森林高火险期内，进入森林高火险区的，", "经县级以上人民政府批准，严格按照批准的时间、地点、范围活动", .none, "接受县级以上人民政府林业主管部门的监督管理"⟩
theorem rule_ac5a545a3520_17 (e : Evidence) :
    review check_ac5a545a3520_17 e = .met ↔ fulfilled check_ac5a545a3520_17 e :=
  met_iff check_ac5a545a3520_17 e
example : tests check_ac5a545a3520_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第十六条（节选）　医疗保健机构和家庭接生员，对孕产妇死亡、婴儿死亡以及新生儿出生缺陷情况应当按照规定统计报告，并做好分析工作。
并列行为核对
-/
def check_2cdefc8ea881_16 : Rule := ⟨"医疗保健机构和家庭接生员，对孕产妇死亡、婴儿死亡以及新生儿出生缺陷情况", "按照规定统计报告", .none, "做好分析工作"⟩
theorem rule_2cdefc8ea881_16 (e : Evidence) :
    review check_2cdefc8ea881_16 e = .met ↔ fulfilled check_2cdefc8ea881_16 e :=
  met_iff check_2cdefc8ea881_16 e
example : tests check_2cdefc8ea881_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第二十二条（节选）　县级以上人民政府应当引导电子商务服务企业为民族乡农村电子商务发展提供专业化服务，并给予相关优惠政策；
并列行为核对
-/
def check_ed8ac5f24ffd_22 : Rule := ⟨"县级以上人民政府", "引导电子商务服务企业为民族乡农村电子商务发展提供专业化服务", .none, "给予相关优惠政策"⟩
theorem rule_ed8ac5f24ffd_22 (e : Evidence) :
    review check_ed8ac5f24ffd_22 e = .met ↔ fulfilled check_ed8ac5f24ffd_22 e :=
  met_iff check_ed8ac5f24ffd_22 e
example : tests check_ed8ac5f24ffd_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十六条（节选）　机场运营主体应当对机场净空保护区域内的鸟类活动进行监测，制订防范鸟击危害的预案，并采取有效措施防范。
并列行为核对
-/
def check_c16980c9bd82_46 : Rule := ⟨"机场运营主体", "对机场净空保护区域内的鸟类活动进行监测，制订防范鸟击危害的预案", .none, "采取有效措施防范"⟩
theorem rule_c16980c9bd82_46 (e : Evidence) :
    review check_c16980c9bd82_46 e = .met ↔ fulfilled check_c16980c9bd82_46 e :=
  met_iff check_c16980c9bd82_46 e
example : tests check_c16980c9bd82_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十七条（节选）　应急预案的启动和终止，应当向社会公布，并报告上一级人民政府。
并列行为核对
-/
def check_4b4f544c5e69_17 : Rule := ⟨"应急预案的启动和终止，", "向社会公布", .none, "报告上一级人民政府"⟩
theorem rule_4b4f544c5e69_17 (e : Evidence) :
    review check_4b4f544c5e69_17 e = .met ↔ fulfilled check_4b4f544c5e69_17 e :=
  met_iff check_4b4f544c5e69_17 e
example : tests check_4b4f544c5e69_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第十六条（节选）　水库、水电站、水闸、堤防、泵站、渠道等水利工程所有者、管理者，应当将县级以上人民政府批准的水利工程管理范围和保护范围予以公告，并在边界设置界桩、界碑等标识。
并列行为核对
-/
def check_7a1225cc6167_16 : Rule := ⟨"水库、水电站、水闸、堤防、泵站、渠道等水利工程所有者、管理者，", "将县级以上人民政府批准的水利工程管理范围和保护范围予以公告", .none, "在边界设置界桩、界碑等标识"⟩
theorem rule_7a1225cc6167_16 (e : Evidence) :
    review check_7a1225cc6167_16 e = .met ↔ fulfilled check_7a1225cc6167_16 e :=
  met_iff check_7a1225cc6167_16 e
example : tests check_7a1225cc6167_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第二十条（节选）　确需废弃的，应当堆放在水土保持方案确定的专门存放地，并采取拦挡、护坡、土地整治、排水、植被恢复、防渗漏等措施，
并列行为核对
-/
def check_3fbbf88a4ed3_20 : Rule := ⟨"确需废弃的，", "堆放在水土保持方案确定的专门存放地", .none, "采取拦挡、护坡、土地整治、排水、植被恢复、防渗漏等措施"⟩
theorem rule_3fbbf88a4ed3_20 (e : Evidence) :
    review check_3fbbf88a4ed3_20 e = .met ↔ fulfilled check_3fbbf88a4ed3_20 e :=
  met_iff check_3fbbf88a4ed3_20 e
example : tests check_3fbbf88a4ed3_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十八条（节选）　从事港口经营业务，应当依法办理营业执照，并取得港口经营许可。
并列行为核对
-/
def check_0b4121f8d584_28 : Rule := ⟨"从事港口经营业务，", "依法办理营业执照", .none, "取得港口经营许可"⟩
theorem rule_0b4121f8d584_28 (e : Evidence) :
    review check_0b4121f8d584_28 e = .met ↔ fulfilled check_0b4121f8d584_28 e :=
  met_iff check_0b4121f8d584_28 e
example : tests check_0b4121f8d584_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十三条（节选）　桥梁和栈桥等建筑物的梁底应当高于防洪规划确定的设计洪水位，并按照防洪和航运的要求留有一定的安全高度。
并列行为核对
-/
def check_e26f067e61cc_13 : Rule := ⟨"桥梁和栈桥等建筑物的梁底", "高于防洪规划确定的设计洪水位", .none, "按照防洪和航运的要求留有一定的安全高度"⟩
theorem rule_e26f067e61cc_13 (e : Evidence) :
    review check_e26f067e61cc_13 e = .met ↔ fulfilled check_e26f067e61cc_13 e :=
  met_iff check_e26f067e61cc_13 e
example : tests check_e26f067e61cc_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十九条（节选）　测绘人员使用永久性测量标志，应当持有测绘作业证件，并接受县级以上人民政府自然资源主管部门的监督和负责保管测量标志的单位和人员的查询，
并列行为核对
-/
def check_67148e06e594_39 : Rule := ⟨"测绘人员使用永久性测量标志，", "持有测绘作业证件", .none, "接受县级以上人民政府自然资源主管部门的监督和负责保管测量标志的单位和人员的查询"⟩
theorem rule_67148e06e594_39 (e : Evidence) :
    review check_67148e06e594_39 e = .met ↔ fulfilled check_67148e06e594_39 e :=
  met_iff check_67148e06e594_39 e
example : tests check_67148e06e594_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十二条（节选）　委托的消防救援机构应当监督检查受委托组织实施行政处罚，并对其实施行政处罚的后果承担法律责任。
并列行为核对
-/
def check_662daf1c56b6_62 : Rule := ⟨"委托的消防救援机构", "监督检查受委托组织实施行政处罚", .none, "对其实施行政处罚的后果承担法律责任"⟩
theorem rule_662daf1c56b6_62 (e : Evidence) :
    review check_662daf1c56b6_62 e = .met ↔ fulfilled check_662daf1c56b6_62 e :=
  met_iff check_662daf1c56b6_62 e
example : tests check_662daf1c56b6_62 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第十四条（节选）　单位和个人引进新的水产种质资源，应当进行科学论证、评估，并向省人民政府渔业行政主管部门备案。
并列行为核对
-/
def check_b1f26de35566_14 : Rule := ⟨"单位和个人引进新的水产种质资源，", "进行科学论证、评估", .none, "向省人民政府渔业行政主管部门备案"⟩
theorem rule_b1f26de35566_14 (e : Evidence) :
    review check_b1f26de35566_14 e = .met ↔ fulfilled check_b1f26de35566_14 e :=
  met_iff check_b1f26de35566_14 e
example : tests check_b1f26de35566_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十二条（节选）　在湿地范围内从事旅游、种植、畜牧、水产养殖、航运等利用活动，应当避免改变湿地的自然状况，并采取措施减轻对湿地生态功能的不利影响。
并列行为核对
-/
def check_e9596a42e5c3_22 : Rule := ⟨"在湿地范围内从事旅游、种植、畜牧、水产养殖、航运等利用活动，", "避免改变湿地的自然状况", .none, "采取措施减轻对湿地生态功能的不利影响"⟩
theorem rule_e9596a42e5c3_22 (e : Evidence) :
    review check_e9596a42e5c3_22 e = .met ↔ fulfilled check_e9596a42e5c3_22 e :=
  met_iff check_e9596a42e5c3_22 e
example : tests check_e9596a42e5c3_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十三条（节选）　业主对公示内容提出异议的，筹备组应当在会议召开前予以复核，并将复核结果书面告知提出异议者。
并列行为核对
-/
def check_6294190bf7d2_23 : Rule := ⟨"业主对公示内容提出异议的，筹备组", "在会议召开前予以复核", .none, "将复核结果书面告知提出异议者"⟩
theorem rule_6294190bf7d2_23 (e : Evidence) :
    review check_6294190bf7d2_23 e = .met ↔ fulfilled check_6294190bf7d2_23 e :=
  met_iff check_6294190bf7d2_23 e
example : tests check_6294190bf7d2_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十四条（节选）　经营产生的收入应当单独列账管理，并向业主公示。
并列行为核对
-/
def check_6294190bf7d2_64 : Rule := ⟨"经营产生的收入", "单独列账管理", .none, "向业主公示"⟩
theorem rule_6294190bf7d2_64 (e : Evidence) :
    review check_6294190bf7d2_64 e = .met ↔ fulfilled check_6294190bf7d2_64 e :=
  met_iff check_6294190bf7d2_64 e
example : tests check_6294190bf7d2_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第七十四条（节选）　管理维修资金的住房和城乡建设主管部门、业主大会应当依法建立维修项目审查和维修资金使用审核制度，并依法接受监督。
并列依据核对
-/
def check_6294190bf7d2_74 : Rule := ⟨"管理维修资金的住房和城乡建设主管部门、业主大会", "依法建立维修项目审查和维修资金使用审核制度", .legalBasis "依法", "接受监督"⟩
theorem rule_6294190bf7d2_74 (e : Evidence) :
    review check_6294190bf7d2_74 e = .met ↔ fulfilled check_6294190bf7d2_74 e :=
  met_iff check_6294190bf7d2_74 e
example : tests check_6294190bf7d2_74 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第四十三条（节选）　依法实行排污许可管理的企业事业单位和其他生产经营者应当持有排污许可证，并按照排污许可证的要求排放污染物，
并列行为核对
-/
def check_99ecb89ee271_43 : Rule := ⟨"依法实行排污许可管理的企业事业单位和其他生产经营者", "持有排污许可证", .none, "按照排污许可证的要求排放污染物"⟩
theorem rule_99ecb89ee271_43 (e : Evidence) :
    review check_99ecb89ee271_43 e = .met ↔ fulfilled check_99ecb89ee271_43 e :=
  met_iff check_99ecb89ee271_43 e
example : tests check_99ecb89ee271_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第十七条（节选）　接受委托实施改造的，改造单位还应当加贴电梯改造铭牌，注明改造后电梯型号参数、设备编号及改造单位名称，并按照制造要求出具相关技术文件。
并列行为核对
-/
def check_66b9ba44518c_17 : Rule := ⟨"接受委托实施改造的，改造单位还", "加贴电梯改造铭牌，注明改造后电梯型号参数、设备编号及改造单位名称", .none, "按照制造要求出具相关技术文件"⟩
theorem rule_66b9ba44518c_17 (e : Evidence) :
    review check_66b9ba44518c_17 e = .met ↔ fulfilled check_66b9ba44518c_17 e :=
  met_iff check_66b9ba44518c_17 e
example : tests check_66b9ba44518c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十八条（节选）　科协应当加强自律管理，建立并完善科学研究诚信监督机制，
并列行为核对
-/
def check_bd5939e331e1_18 : Rule := ⟨"科协", "加强自律管理，建立", .none, "完善科学研究诚信监督机制"⟩
theorem rule_bd5939e331e1_18 (e : Evidence) :
    review check_bd5939e331e1_18 e = .met ↔ fulfilled check_bd5939e331e1_18 e :=
  met_iff check_bd5939e331e1_18 e
example : tests check_bd5939e331e1_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十八条（节选）　承担经常性统计调查任务的统计调查对象应当建立、落实统计工作责任制，按照统计调查制度要求设置原始记录、统计台账，并保存2年以上。
并列行为核对
-/
def check_5cb2b48239ab_18 : Rule := ⟨"承担经常性统计调查任务的统计调查对象", "建立、落实统计工作责任制，按照统计调查制度要求设置原始记录、统计台账", .none, "保存2年以上"⟩
theorem rule_5cb2b48239ab_18 (e : Evidence) :
    review check_5cb2b48239ab_18 e = .met ↔ fulfilled check_5cb2b48239ab_18 e :=
  met_iff check_5cb2b48239ab_18 e
example : tests check_5cb2b48239ab_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第三十七条（节选）　重点用能单位应当设立能源管理岗位，按照国家规定的条件聘任能源管理负责人，并报节能主管部门和有关部门备案。
并列行为核对
-/
def check_ff441e9bcb99_37 : Rule := ⟨"重点用能单位", "设立能源管理岗位，按照国家规定的条件聘任能源管理负责人", .none, "报节能主管部门和有关部门备案"⟩
theorem rule_ff441e9bcb99_37 (e : Evidence) :
    review check_ff441e9bcb99_37 e = .met ↔ fulfilled check_ff441e9bcb99_37 e :=
  met_iff check_ff441e9bcb99_37 e
example : tests check_ff441e9bcb99_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十七条（节选）　见义勇为基金会（协会）应当依法筹集、使用和管理见义勇为基金，并建立健全基金管理制度。
并列行为核对
-/
def check_fd11b7e61055_37 : Rule := ⟨"见义勇为基金会（协会）", "依法筹集、使用和管理见义勇为基金", .none, "建立健全基金管理制度"⟩
theorem rule_fd11b7e61055_37 (e : Evidence) :
    review check_fd11b7e61055_37 e = .met ↔ fulfilled check_fd11b7e61055_37 e :=
  met_iff check_fd11b7e61055_37 e
example : tests check_fd11b7e61055_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第九条（节选）　参加重点管理计量器具招标的投标单位和个人，其计量器具必须经强制检定合格，并接受市场监督管理部门的监督。
并列行为核对
-/
def check_ecb8dece76b6_9 : Rule := ⟨"参加重点管理计量器具招标的投标单位和个人，其计量器具", "经强制检定合格", .none, "接受市场监督管理部门的监督"⟩
theorem rule_ecb8dece76b6_9 (e : Evidence) :
    review check_ecb8dece76b6_9 e = .met ↔ fulfilled check_ecb8dece76b6_9 e :=
  met_iff check_ecb8dece76b6_9 e
example : tests check_ecb8dece76b6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十五条（节选）　集贸市场、商场等经营场所的主办者应当设置复测计量器具，供消费者无偿使用，并按照规定申请检定，
并列行为核对
-/
def check_ecb8dece76b6_15 : Rule := ⟨"集贸市场、商场等经营场所的主办者", "设置复测计量器具，供消费者无偿使用", .none, "按照规定申请检定"⟩
theorem rule_ecb8dece76b6_15 (e : Evidence) :
    review check_ecb8dece76b6_15 e = .met ↔ fulfilled check_ecb8dece76b6_15 e :=
  met_iff check_ecb8dece76b6_15 e
example : tests check_ecb8dece76b6_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十六条（节选）　编制赤水河流域保护综合规划、产业发展规划应当公开征求意见，并依法进行环境影响评价。
并列依据核对
-/
def check_346715be7abf_16 : Rule := ⟨"编制赤水河流域保护综合规划、产业发展规划", "公开征求意见", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_346715be7abf_16 (e : Evidence) :
    review check_346715be7abf_16 e = .met ↔ fulfilled check_346715be7abf_16 e :=
  met_iff check_346715be7abf_16 e
example : tests check_346715be7abf_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十三条（节选）　道路运输站（场）的设置和建设应当纳入城乡规划、道路运输发展规划，并符合国家标准、地方标准，
并列行为核对
-/
def check_af7c70afe5e8_23 : Rule := ⟨"道路运输站（场）的设置和建设", "纳入城乡规划、道路运输发展规划", .none, "符合国家标准、地方标准"⟩
theorem rule_af7c70afe5e8_23 (e : Evidence) :
    review check_af7c70afe5e8_23 e = .met ↔ fulfilled check_af7c70afe5e8_23 e :=
  met_iff check_af7c70afe5e8_23 e
example : tests check_af7c70afe5e8_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117ec9357d72
原文节选
第十一条（节选）　省人民政府野生动物保护主管部门应当根据国务院公布的国家重点保护野生动物名录，组织开展调查论证，确定在本省分布的国家重点保护野生动物，并依法向社会公布。
并列依据核对
-/
def check_e5c89c2fbe26_11 : Rule := ⟨"省人民政府野生动物保护主管部门", "根据国务院公布的国家重点保护野生动物名录，组织开展调查论证，确定在本省分布的国家重点保护野生动物", .legalBasis "依法", "向社会公布"⟩
theorem rule_e5c89c2fbe26_11 (e : Evidence) :
    review check_e5c89c2fbe26_11 e = .met ↔ fulfilled check_e5c89c2fbe26_11 e :=
  met_iff check_e5c89c2fbe26_11 e
example : tests check_e5c89c2fbe26_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第十四条（节选）　长征遗址遗存中已经认定为文物的，县级以上人民政府长征国家文化公园主管部门应当会同文物主管部门每2年开展1次文物维护保存状况和安全、管理使用情况的排查工作，建立文物排查档案，并报上一级长征国家文化公园主管部门和文物主管部门备案。
并列行为核对
-/
def check_19b0f537fac5_14 : Rule := ⟨"长征遗址遗存中已经认定为文物的，县级以上人民政府长征国家文化公园主管部门", "会同文物主管部门每2年开展1次文物维护保存状况和安全、管理使用情况的排查工作，建立文物排查档案", .none, "报上一级长征国家文化公园主管部门和文物主管部门备案"⟩
theorem rule_19b0f537fac5_14 (e : Evidence) :
    review check_19b0f537fac5_14 e = .met ↔ fulfilled check_19b0f537fac5_14 e :=
  met_iff check_19b0f537fac5_14 e
example : tests check_19b0f537fac5_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十四条（节选）　官方网站应当建立专栏，并做到统一规范、便于查询，
并列行为核对
-/
def check_143ab9313683_44 : Rule := ⟨"官方网站", "建立专栏", .none, "做到统一规范、便于查询"⟩
theorem rule_143ab9313683_44 (e : Evidence) :
    review check_143ab9313683_44 e = .met ↔ fulfilled check_143ab9313683_44 e :=
  met_iff check_143ab9313683_44 e
example : tests check_143ab9313683_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第四十八条（节选）　各类开发区(新区、管理区、工业园区等)应当按照规定编制预算决算草案，进行预算管理活动，并接受授予其预算管理权限的人民政府的同级人民代表大会及其常务委员会的审查监督。
并列行为核对
-/
def check_143ab9313683_48 : Rule := ⟨"各类开发区(新区、管理区、工业园区等)", "按照规定编制预算决算草案，进行预算管理活动", .none, "接受授予其预算管理权限的人民政府的同级人民代表大会及其常务委员会的审查监督"⟩
theorem rule_143ab9313683_48 (e : Evidence) :
    review check_143ab9313683_48 e = .met ↔ fulfilled check_143ab9313683_48 e :=
  met_iff check_143ab9313683_48 e
example : tests check_143ab9313683_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第七十三条（节选）　市场监督管理、卫生健康、农业农村等部门，应当根据本级人民政府制定的食品安全事故应急预案，分别制定本部门的食品安全事故应急预案，并报同级人民政府备案。
并列行为核对
-/
def check_fe71c29d6ed8_73 : Rule := ⟨"市场监督管理、卫生健康、农业农村等部门，", "根据本级人民政府制定的食品安全事故应急预案，分别制定本部门的食品安全事故应急预案", .none, "报同级人民政府备案"⟩
theorem rule_fe71c29d6ed8_73 (e : Evidence) :
    review check_fe71c29d6ed8_73 e = .met ↔ fulfilled check_fe71c29d6ed8_73 e :=
  met_iff check_fe71c29d6ed8_73 e
example : tests check_fe71c29d6ed8_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第十九条（节选）　在高新技术产业开发区内的高新技术企业和实施高新技术产业发展项目的研究开发、生产经营所需土地，应当给予支持，并依法办理。
并列依据核对
-/
def check_bb0aaecca007_19 : Rule := ⟨"在高新技术产业开发区内的高新技术企业和实施高新技术产业发展项目的研究开发、生产经营所需土地，", "给予支持", .legalBasis "依法", "办理"⟩
theorem rule_bb0aaecca007_19 (e : Evidence) :
    review check_bb0aaecca007_19 e = .met ↔ fulfilled check_bb0aaecca007_19 e :=
  met_iff check_bb0aaecca007_19 e
example : tests check_bb0aaecca007_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十九条（节选）　高速公路经营者应当开通足够数量的收费道口，适应车流量的需要，并公布投诉举报电话，
并列行为核对
-/
def check_286b61528f3a_19 : Rule := ⟨"高速公路经营者", "开通足够数量的收费道口，适应车流量的需要", .none, "公布投诉举报电话"⟩
theorem rule_286b61528f3a_19 (e : Evidence) :
    review check_286b61528f3a_19 e = .met ↔ fulfilled check_286b61528f3a_19 e :=
  met_iff check_286b61528f3a_19 e
example : tests check_286b61528f3a_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
