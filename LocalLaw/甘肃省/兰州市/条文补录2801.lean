import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第六条（节选）　学校所在地乡镇人民政府、街道办事处、村（居）民委员会应当配合学校、有关部门共同维护学校及周边地区安全，
配合职责核对
-/
def check_96a78d067c72_6 : Rule := ⟨"学校所在地乡镇人民政府、街道办事处、村（居）民委员会", .assistance, "配合", "学校、有关部门共同维护学校及周边地区安全"⟩
theorem rule_96a78d067c72_6 (e : Evidence) :
    review check_96a78d067c72_6 e = .met ↔ fulfilled check_96a78d067c72_6 e :=
  met_iff check_96a78d067c72_6 e
example : tests check_96a78d067c72_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第七条（节选）　新闻媒体应当加强对涉及学生安全方面的法律、法规和知识的宣传，
加强工作力度核对
-/
def check_96a78d067c72_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对涉及学生安全方面的法律、法规和知识的宣传"⟩
theorem rule_96a78d067c72_7 (e : Evidence) :
    review check_96a78d067c72_7 e = .met ↔ fulfilled check_96a78d067c72_7 e :=
  met_iff check_96a78d067c72_7 e
example : tests check_96a78d067c72_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十条（节选）　重点工程建设需要进行拆迁安置的，房屋拆迁行政主管部门应当会同其他有关部门和单位做好对被拆迁人的宣传动员工作，
会同职责核对
-/
def check_c5bd880177c3_10 : Rule := ⟨"重点工程建设需要进行拆迁安置的，房屋拆迁行政主管部门", .coordination, "会同", "其他有关部门和单位做好对被拆迁人的宣传动员工作"⟩
theorem rule_c5bd880177c3_10 (e : Evidence) :
    review check_c5bd880177c3_10 e = .met ↔ fulfilled check_c5bd880177c3_10 e :=
  met_iff check_c5bd880177c3_10 e
example : tests check_c5bd880177c3_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805195646c1
原文节选
第七条（节选）　广播、电视、网络、报刊等媒体应当加强养犬宣传教育，
加强工作力度核对
-/
def check_f2baaa8d7e87_7 : Rule := ⟨"广播、电视、网络、报刊等媒体", .strengthen, "加强", "养犬宣传教育"⟩
theorem rule_f2baaa8d7e87_7 (e : Evidence) :
    review check_f2baaa8d7e87_7 e = .met ↔ fulfilled check_f2baaa8d7e87_7 e :=
  met_iff check_f2baaa8d7e87_7 e
example : tests check_f2baaa8d7e87_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第十一条（节选）　广播、电视、报刊、网络等媒体应当加强养老服务的公益宣传。
加强工作力度核对
-/
def check_e0f019f0edb5_11 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "养老服务的公益宣传"⟩
theorem rule_e0f019f0edb5_11 (e : Evidence) :
    review check_e0f019f0edb5_11 e = .met ↔ fulfilled check_e0f019f0edb5_11 e :=
  met_iff check_e0f019f0edb5_11 e
example : tests check_e0f019f0edb5_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第二十四条（节选）　市、县（区）民政部门应当统筹建立养老服务综合信息平台，
统筹职责核对
-/
def check_e0f019f0edb5_24 : Rule := ⟨"市、县（区）民政部门", .coordination, "统筹", "建立养老服务综合信息平台"⟩
theorem rule_e0f019f0edb5_24 (e : Evidence) :
    review check_e0f019f0edb5_24 e = .met ↔ fulfilled check_e0f019f0edb5_24 e :=
  met_iff check_e0f019f0edb5_24 e
example : tests check_e0f019f0edb5_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十九条（节选）　立法调研、座谈、论证、听证等活动应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_e40e3e9871ba_19 : Rule := ⟨"立法调研、座谈、论证、听证等活动", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e40e3e9871ba_19 (e : Evidence) :
    review check_e40e3e9871ba_19 e = .met ↔ fulfilled check_e40e3e9871ba_19 e :=
  met_iff check_e40e3e9871ba_19 e
example : tests check_e40e3e9871ba_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十八条（节选）　常务委员会审议法规案应当邀请有关的市人民代表大会的代表列席会议，
邀请职责核对
-/
def check_e40e3e9871ba_38 : Rule := ⟨"常务委员会审议法规案", .procedure, "邀请", "有关的市人民代表大会的代表列席会议"⟩
theorem rule_e40e3e9871ba_38 (e : Evidence) :
    review check_e40e3e9871ba_38 e = .met ↔ fulfilled check_e40e3e9871ba_38 e :=
  met_iff check_e40e3e9871ba_38 e
example : tests check_e40e3e9871ba_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十一条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e40e3e9871ba_41 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e40e3e9871ba_41 (e : Evidence) :
    review check_e40e3e9871ba_41 e = .met ↔ fulfilled check_e40e3e9871ba_41 e :=
  met_iff check_e40e3e9871ba_41 e
example : tests check_e40e3e9871ba_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，有关专门委员会、常务委员会有关工作机构应当听取各方面的意见。
听取职责核对
-/
def check_e40e3e9871ba_46 : Rule := ⟨"列入常务委员会会议议程的法规案，有关专门委员会、常务委员会有关工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_e40e3e9871ba_46 (e : Evidence) :
    review check_e40e3e9871ba_46 e = .met ↔ fulfilled check_e40e3e9871ba_46 e :=
  met_iff check_e40e3e9871ba_46 e
example : tests check_e40e3e9871ba_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十八条（节选）　法律、法规对建设项目在环境保护、地质灾害、铁路、轨道交通、无线电、防洪、文物保护等方面有明确要求的，建设单位在申请办理建设用地规划许可证时，城乡规划主管部门应当征求相关部门的意见。
征求职责核对
-/
def check_63e4f5ba690c_38 : Rule := ⟨"法律、法规对建设项目在环境保护、地质灾害、铁路、轨道交通、无线电、防洪、文物保护等方面有明确要求的，建设单位在申请办理建设用地规划许可证时，城乡规划主管部门", .procedure, "征求", "相关部门的意见"⟩
theorem rule_63e4f5ba690c_38 (e : Evidence) :
    review check_63e4f5ba690c_38 e = .met ↔ fulfilled check_63e4f5ba690c_38 e :=
  met_iff check_63e4f5ba690c_38 e
example : tests check_63e4f5ba690c_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第四十九条（节选）　市、县（区）人民政府应当统筹安排城市安全发展资金，
统筹职责核对
-/
def check_8329ec8dcfcf_49 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "安排城市安全发展资金"⟩
theorem rule_8329ec8dcfcf_49 (e : Evidence) :
    review check_8329ec8dcfcf_49 e = .met ↔ fulfilled check_8329ec8dcfcf_49 e :=
  met_iff check_8329ec8dcfcf_49 e
example : tests check_8329ec8dcfcf_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十六条（节选）　市、县（区）人民政府负有安全监督管理职责的部门应当督促企业事业单位和其他生产经营单位严格履行法定责任和义务，
督促职责核对
-/
def check_8329ec8dcfcf_66 : Rule := ⟨"市、县（区）人民政府负有安全监督管理职责的部门", .procedure, "督促", "企业事业单位和其他生产经营单位严格履行法定责任和义务"⟩
theorem rule_8329ec8dcfcf_66 (e : Evidence) :
    review check_8329ec8dcfcf_66 e = .met ↔ fulfilled check_8329ec8dcfcf_66 e :=
  met_iff check_8329ec8dcfcf_66 e
example : tests check_8329ec8dcfcf_66 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十七条（节选）　收到生态环境保护督察反馈意见后，应当组织编制督察整改方案，
组织职责核对
-/
def check_50618bb65177_27 : Rule := ⟨"收到生态环境保护督察反馈意见后，", .coordination, "组织", "编制督察整改方案"⟩
theorem rule_50618bb65177_27 (e : Evidence) :
    review check_50618bb65177_27 e = .met ↔ fulfilled check_50618bb65177_27 e :=
  met_iff check_50618bb65177_27 e
example : tests check_50618bb65177_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第四十九条（节选）　对服务质量信誉考核结果不合格的经营者，交通运输主管部门应当加强重点监管，
加强工作力度核对
-/
def check_b5f79c8eeb78_49 : Rule := ⟨"对服务质量信誉考核结果不合格的经营者，交通运输主管部门", .strengthen, "加强", "重点监管"⟩
theorem rule_b5f79c8eeb78_49 (e : Evidence) :
    review check_b5f79c8eeb78_49 e = .met ↔ fulfilled check_b5f79c8eeb78_49 e :=
  met_iff check_b5f79c8eeb78_49 e
example : tests check_b5f79c8eeb78_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第八条（节选）　市、县（区）人民政府应当统筹推进海绵城市建设。
统筹推进职责核对
-/
def check_2d08586e9de8_8 : Rule := ⟨"市、县（区）人民政府", .combined, "统筹推进", "海绵城市建设"⟩
theorem rule_2d08586e9de8_8 (e : Evidence) :
    review check_2d08586e9de8_8 e = .met ↔ fulfilled check_2d08586e9de8_8 e :=
  met_iff check_2d08586e9de8_8 e
example : tests check_2d08586e9de8_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第九条（节选）　市、县（区）人民政府应当推进市政设施的智能化改造，
推进职责核对
-/
def check_2d08586e9de8_9 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "市政设施的智能化改造"⟩
theorem rule_2d08586e9de8_9 (e : Evidence) :
    review check_2d08586e9de8_9 e = .met ↔ fulfilled check_2d08586e9de8_9 e :=
  met_iff check_2d08586e9de8_9 e
example : tests check_2d08586e9de8_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十五条（节选）　市、县（区）人民政府及其有关部门应当推进互联网、大数据、云计算、人工智能等信息技术与文明城市建设深度融合，
推进职责核对
-/
def check_24ab4220355f_25 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推进", "互联网、大数据、云计算、人工智能等信息技术与文明城市建设深度融合"⟩
theorem rule_24ab4220355f_25 (e : Evidence) :
    review check_24ab4220355f_25 e = .met ↔ fulfilled check_24ab4220355f_25 e :=
  met_iff check_24ab4220355f_25 e
example : tests check_24ab4220355f_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门应当推进文明乡风建设，
推进职责核对
-/
def check_24ab4220355f_29 : Rule := ⟨"市、县（区）人民政府及其有关部门", .promotion, "推进", "文明乡风建设"⟩
theorem rule_24ab4220355f_29 (e : Evidence) :
    review check_24ab4220355f_29 e = .met ↔ fulfilled check_24ab4220355f_29 e :=
  met_iff check_24ab4220355f_29 e
example : tests check_24ab4220355f_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第五十条（节选）　承担行政执法职责的部门应当加强文明行为促进法律法规的普法宣传教育，
加强工作力度核对
-/
def check_24ab4220355f_50 : Rule := ⟨"承担行政执法职责的部门", .strengthen, "加强", "文明行为促进法律法规的普法宣传教育"⟩
theorem rule_24ab4220355f_50 (e : Evidence) :
    review check_24ab4220355f_50 e = .met ↔ fulfilled check_24ab4220355f_50 e :=
  met_iff check_24ab4220355f_50 e
example : tests check_24ab4220355f_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第五条（节选）　各有关部门、城乡基层组织和单位都应当加强殡葬改革的宣传教育，
加强工作力度核对
-/
def check_1bbf353f357e_5 : Rule := ⟨"各有关部门、城乡基层组织和单位都", .strengthen, "加强", "殡葬改革的宣传教育"⟩
theorem rule_1bbf353f357e_5 (e : Evidence) :
    review check_1bbf353f357e_5 e = .met ↔ fulfilled check_1bbf353f357e_5 e :=
  met_iff check_1bbf353f357e_5 e
example : tests check_1bbf353f357e_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第七条（节选）　村（居）民委员会、企事业单位应当协助乡（镇）人民政府、街道办事处做好气象灾害防御避险知识宣传、灾害隐患排查、预警信息传递、应急演练和灾情报告等工作。
协助职责核对
-/
def check_dd3e8bf2a08b_7 : Rule := ⟨"村（居）民委员会、企事业单位", .assistance, "协助", "乡（镇）人民政府、街道办事处做好气象灾害防御避险知识宣传、灾害隐患排查、预警信息传递、应急演练和灾情报告等工作"⟩
theorem rule_dd3e8bf2a08b_7 (e : Evidence) :
    review check_dd3e8bf2a08b_7 e = .met ↔ fulfilled check_dd3e8bf2a08b_7 e :=
  met_iff check_dd3e8bf2a08b_7 e
example : tests check_dd3e8bf2a08b_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第二十二条（节选）　市、县(区)气象主管机构应当组织对重大灾害性天气和气象灾害的联合监测，
组织职责核对
-/
def check_dd3e8bf2a08b_22 : Rule := ⟨"市、县(区)气象主管机构", .coordination, "组织", "对重大灾害性天气和气象灾害的联合监测"⟩
theorem rule_dd3e8bf2a08b_22 (e : Evidence) :
    review check_dd3e8bf2a08b_22 e = .met ↔ fulfilled check_dd3e8bf2a08b_22 e :=
  met_iff check_dd3e8bf2a08b_22 e
example : tests check_dd3e8bf2a08b_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第八条（节选）　市、县（区）人民政府水行政主管部门应当会同相关部门和单位建立健全会商研判、资源共享、执法联动等长效工作机制，
会同职责核对
-/
def check_f772148ff8c2_8 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .coordination, "会同", "相关部门和单位建立健全会商研判、资源共享、执法联动等长效工作机制"⟩
theorem rule_f772148ff8c2_8 (e : Evidence) :
    review check_f772148ff8c2_8 e = .met ↔ fulfilled check_f772148ff8c2_8 e :=
  met_iff check_f772148ff8c2_8 e
example : tests check_f772148ff8c2_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第八条（节选）　业主、业主大会、业主委员会应当配合物业服务人、社区居民委员会（村民委员会）、街道办事处、乡（镇）人民政府依法落实市、区（县）人民政府的各项应急措施。
配合职责核对
-/
def check_1688784fbd3c_8 : Rule := ⟨"业主、业主大会、业主委员会", .assistance, "配合", "物业服务人、社区居民委员会（村民委员会）、街道办事处、乡（镇）人民政府依法落实市、区（县）人民政府的各项应急措施"⟩
theorem rule_1688784fbd3c_8 (e : Evidence) :
    review check_1688784fbd3c_8 e = .met ↔ fulfilled check_1688784fbd3c_8 e :=
  met_iff check_1688784fbd3c_8 e
example : tests check_1688784fbd3c_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十三条（节选）　街道办事处、社区居民委员会应当协助承接管理的物业服务人督促催缴。
协助职责核对
-/
def check_1688784fbd3c_43 : Rule := ⟨"街道办事处、社区居民委员会", .assistance, "协助", "承接管理的物业服务人督促催缴"⟩
theorem rule_1688784fbd3c_43 (e : Evidence) :
    review check_1688784fbd3c_43 e = .met ↔ fulfilled check_1688784fbd3c_43 e :=
  met_iff check_1688784fbd3c_43 e
example : tests check_1688784fbd3c_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第九条（节选）　市、县（区）应当加强乡镇（街道）、村（社区）、村（居）民小组三级治理层级党的领导和党的建设，
加强工作力度核对
-/
def check_a6cc13ee45bf_9 : Rule := ⟨"市、县（区）", .strengthen, "加强", "乡镇（街道）、村（社区）、村（居）民小组三级治理层级党的领导和党的建设"⟩
theorem rule_a6cc13ee45bf_9 (e : Evidence) :
    review check_a6cc13ee45bf_9 e = .met ↔ fulfilled check_a6cc13ee45bf_9 e :=
  met_iff check_a6cc13ee45bf_9 e
example : tests check_a6cc13ee45bf_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第二十八条（节选）　市、县（区）人民政府、乡镇人民政府（街道办事处）应当引导社会组织参与公共服务，
引导职责核对
-/
def check_a6cc13ee45bf_28 : Rule := ⟨"市、县（区）人民政府、乡镇人民政府（街道办事处）", .promotion, "引导", "社会组织参与公共服务"⟩
theorem rule_a6cc13ee45bf_28 (e : Evidence) :
    review check_a6cc13ee45bf_28 e = .met ↔ fulfilled check_a6cc13ee45bf_28 e :=
  met_iff check_a6cc13ee45bf_28 e
example : tests check_a6cc13ee45bf_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第三十二条（节选）　市、县（区）人民政府民政等有关部门、乡镇人民政府（街道办事处）应当加强对村（社区）低保对象、特困人员、残疾人、留守儿童等特殊人群和困难群体的关爱照护，
加强工作力度核对
-/
def check_a6cc13ee45bf_32 : Rule := ⟨"市、县（区）人民政府民政等有关部门、乡镇人民政府（街道办事处）", .strengthen, "加强", "对村（社区）低保对象、特困人员、残疾人、留守儿童等特殊人群和困难群体的关爱照护"⟩
theorem rule_a6cc13ee45bf_32 (e : Evidence) :
    review check_a6cc13ee45bf_32 e = .met ↔ fulfilled check_a6cc13ee45bf_32 e :=
  met_iff check_a6cc13ee45bf_32 e
example : tests check_a6cc13ee45bf_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第十七条（节选）　市、县（区）人民政府应当鼓励和支持企业、高等学校、科学技术研究开发机构和其他社会力量创办科技企业孵化、知识产权服务、技术评估、科技咨询等各类科学技术服务机构。
鼓励支持职责核对
-/
def check_7e245bdd920b_17 : Rule := ⟨"市、县（区）人民政府", .combined, "鼓励和支持", "企业、高等学校、科学技术研究开发机构和其他社会力量创办科技企业孵化、知识产权服务、技术评估、科技咨询等各类科学技术服务机构"⟩
theorem rule_7e245bdd920b_17 (e : Evidence) :
    review check_7e245bdd920b_17 e = .met ↔ fulfilled check_7e245bdd920b_17 e :=
  met_iff check_7e245bdd920b_17 e
example : tests check_7e245bdd920b_17 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十七条（节选）　轨道交通规划与建设应当统筹考虑周边建（构）筑物连通需求，
统筹职责核对
-/
def check_2472ad7ec116_17 : Rule := ⟨"轨道交通规划与建设", .coordination, "统筹", "考虑周边建（构）筑物连通需求"⟩
theorem rule_2472ad7ec116_17 (e : Evidence) :
    review check_2472ad7ec116_17 e = .met ↔ fulfilled check_2472ad7ec116_17 e :=
  met_iff check_2472ad7ec116_17 e
example : tests check_2472ad7ec116_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三十四条（节选）　乘客应当配合轨道交通运营单位的工作人员查验乘车凭证。
配合职责核对
-/
def check_2472ad7ec116_34 : Rule := ⟨"乘客", .assistance, "配合", "轨道交通运营单位的工作人员查验乘车凭证"⟩
theorem rule_2472ad7ec116_34 (e : Evidence) :
    review check_2472ad7ec116_34 e = .met ↔ fulfilled check_2472ad7ec116_34 e :=
  met_iff check_2472ad7ec116_34 e
example : tests check_2472ad7ec116_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十一条（节选）　市、县（区）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，应当组织有关部门依法采取抢救性保护措施。
组织职责核对
-/
def check_e5b7f3e671d2_21 : Rule := ⟨"市、县（区）人民政府对列入保护目录且存续状态受到威胁、濒临消失的黄河文化资源，", .coordination, "组织", "有关部门依法采取抢救性保护措施"⟩
theorem rule_e5b7f3e671d2_21 (e : Evidence) :
    review check_e5b7f3e671d2_21 e = .met ↔ fulfilled check_e5b7f3e671d2_21 e :=
  met_iff check_e5b7f3e671d2_21 e
example : tests check_e5b7f3e671d2_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第十四条（节选）　市、县（区）人民政府应当推进黄河国家文化公园建设，
推进职责核对
-/
def check_02bf2fd9aeaf_14 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "黄河国家文化公园建设"⟩
theorem rule_02bf2fd9aeaf_14 (e : Evidence) :
    review check_02bf2fd9aeaf_14 e = .met ↔ fulfilled check_02bf2fd9aeaf_14 e :=
  met_iff check_02bf2fd9aeaf_14 e
example : tests check_02bf2fd9aeaf_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三十六条（节选）　市、县（区）人民政府及其有关部门应当鼓励、支持建设兰州牛肉拉面数字产业平台，
鼓励支持职责核对
-/
def check_738d7c8bed5c_36 : Rule := ⟨"市、县（区）人民政府及其有关部门", .combined, "鼓励、支持", "建设兰州牛肉拉面数字产业平台"⟩
theorem rule_738d7c8bed5c_36 (e : Evidence) :
    review check_738d7c8bed5c_36 e = .met ↔ fulfilled check_738d7c8bed5c_36 e :=
  met_iff check_738d7c8bed5c_36 e
example : tests check_738d7c8bed5c_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
