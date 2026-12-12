import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第十三条（节选）　省、片区所在地设区的市人民政府应当定期对自贸试验区建设发展情况进行评估，
周期办理
-/
def check_908c937e56f6_13 : Rule := ⟨.period, "省、片区所在地设区的市人民政府", "定期", "对自贸试验区建设发展情况进行评估"⟩
theorem rule_908c937e56f6_13 (e : Evidence) :
    review check_908c937e56f6_13 e = .complete ↔ fulfilled check_908c937e56f6_13 e :=
  complete_iff check_908c937e56f6_13 e
example : tests check_908c937e56f6_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十五条（节选）　省商务主管部门应当会同有关部门制定保税维修业务扶持政策，
会同办理
-/
def check_908c937e56f6_35 : Rule := ⟨.joint, "省商务主管部门", "会同有关部门", "制定保税维修业务扶持政策"⟩
theorem rule_908c937e56f6_35 (e : Evidence) :
    review check_908c937e56f6_35 e = .complete ↔ fulfilled check_908c937e56f6_35 e :=
  complete_iff check_908c937e56f6_35 e
example : tests check_908c937e56f6_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十四条（节选）　义乌试验区应当按照国家规定对外籍人员提供出入境、停居留等方面的便利。
依指定依据办理
-/
def check_f257573178d3_34 : Rule := ⟨.basis, "义乌试验区", "按照国家规定", "对外籍人员提供出入境、停居留等方面的便利"⟩
theorem rule_f257573178d3_34 (e : Evidence) :
    review check_f257573178d3_34 e = .complete ↔ fulfilled check_f257573178d3_34 e :=
  complete_iff check_f257573178d3_34 e
example : tests check_f257573178d3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二十七条（节选）　县（市、区）住房城乡建设主管部门应当会同乡镇人民政府根据乡村特色和地域特点，
会同办理
-/
def check_5ed8b659626d_27 : Rule := ⟨.joint, "县（市、区）住房城乡建设主管部门", "会同乡镇人民政府", "根据乡村特色和地域特点"⟩
theorem rule_5ed8b659626d_27 (e : Evidence) :
    review check_5ed8b659626d_27 e = .complete ↔ fulfilled check_5ed8b659626d_27 e :=
  complete_iff check_5ed8b659626d_27 e
example : tests check_5ed8b659626d_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第四十三条（节选）　县（市、区）、乡镇人民政府主要负责人应当定期听取驻村第一书记、农村工作指导员、科技特派员等派驻人员意见建议。
周期办理
-/
def check_5ed8b659626d_43 : Rule := ⟨.period, "县（市、区）、乡镇人民政府主要负责人", "定期", "听取驻村第一书记、农村工作指导员、科技特派员等派驻人员意见建议"⟩
theorem rule_5ed8b659626d_43 (e : Evidence) :
    review check_5ed8b659626d_43 e = .complete ↔ fulfilled check_5ed8b659626d_43 e :=
  complete_iff check_5ed8b659626d_43 e
example : tests check_5ed8b659626d_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十三条（节选）　对代表审议时提出的建议、意见，应当当场予以答复；
当场办理
-/
def check_9b4fa6d2f573_23 : Rule := ⟨.time, "对代表审议时提出的建议、意见，", "当场", "予以答复"⟩
theorem rule_9b4fa6d2f573_23 (e : Evidence) :
    review check_9b4fa6d2f573_23 e = .complete ↔ fulfilled check_9b4fa6d2f573_23 e :=
  complete_iff check_9b4fa6d2f573_23 e
example : tests check_9b4fa6d2f573_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十六条（节选）　主席团应当每年选择若干关系本地区群众切身利益和社会普遍关注的问题，
逐年办理
-/
def check_9b4fa6d2f573_26 : Rule := ⟨.period, "主席团", "每年", "选择若干关系本地区群众切身利益和社会普遍关注的问题"⟩
theorem rule_9b4fa6d2f573_26 (e : Evidence) :
    review check_9b4fa6d2f573_26 e = .complete ↔ fulfilled check_9b4fa6d2f573_26 e :=
  complete_iff check_9b4fa6d2f573_26 e
example : tests check_9b4fa6d2f573_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十八条（节选）　报告机关对代表提出的意见应当及时研究处理；
及时办理
-/
def check_9b4fa6d2f573_28 : Rule := ⟨.time, "报告机关对代表提出的意见", "及时", "研究处理"⟩
theorem rule_9b4fa6d2f573_28 (e : Evidence) :
    review check_9b4fa6d2f573_28 e = .complete ↔ fulfilled check_9b4fa6d2f573_28 e :=
  complete_iff check_9b4fa6d2f573_28 e
example : tests check_9b4fa6d2f573_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第二十九条（节选）　代表执法检查结束后，主席团应当及时提出执法检查报告。
及时办理
-/
def check_9b4fa6d2f573_29 : Rule := ⟨.time, "代表执法检查结束后，主席团", "及时", "提出执法检查报告"⟩
theorem rule_9b4fa6d2f573_29 (e : Evidence) :
    review check_9b4fa6d2f573_29 e = .complete ↔ fulfilled check_9b4fa6d2f573_29 e :=
  complete_iff check_9b4fa6d2f573_29 e
example : tests check_9b4fa6d2f573_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三十六条（节选）　主席团应当定期组织代表到联络站联系接待选民，
周期办理
-/
def check_9b4fa6d2f573_36 : Rule := ⟨.period, "主席团", "定期", "组织代表到联络站联系接待选民"⟩
theorem rule_9b4fa6d2f573_36 (e : Evidence) :
    review check_9b4fa6d2f573_36 e = .complete ↔ fulfilled check_9b4fa6d2f573_36 e :=
  complete_iff check_9b4fa6d2f573_36 e
example : tests check_9b4fa6d2f573_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第十五条（节选）　从业单位应当依照档案管理有关法律、法规规定建立工程档案并及时移交。
依指定依据办理
-/
def check_a0174035763a_15 : Rule := ⟨.basis, "从业单位", "依照档案管理有关法律、法规规定", "建立工程档案并及时移交"⟩
theorem rule_a0174035763a_15 (e : Evidence) :
    review check_a0174035763a_15 e = .complete ↔ fulfilled check_a0174035763a_15 e :=
  complete_iff check_a0174035763a_15 e
example : tests check_a0174035763a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第五条（节选）　对举报属实和协助查处违反产品质量法律、法规行为有功的单位和个人，县级以上人民政府或者产品质量的监督部门应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_1987789056d3_5 : Rule := ⟨.basis, "对举报属实和协助查处违反产品质量法律、法规行为有功的单位和个人，县级以上人民政府或者产品质量的监督部门", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_1987789056d3_5 (e : Evidence) :
    review check_1987789056d3_5 e = .complete ↔ fulfilled check_1987789056d3_5 e :=
  complete_iff check_1987789056d3_5 e
example : tests check_1987789056d3_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第三十七条（节选）　对重点办理的代表建议、批评和意见，承办单位应当及时制定重点办理工作方案，
及时办理
-/
def check_79caa0aa885c_37 : Rule := ⟨.time, "对重点办理的代表建议、批评和意见，承办单位", "及时", "制定重点办理工作方案"⟩
theorem rule_79caa0aa885c_37 (e : Evidence) :
    review check_79caa0aa885c_37 e = .complete ↔ fulfilled check_79caa0aa885c_37 e :=
  complete_iff check_79caa0aa885c_37 e
example : tests check_79caa0aa885c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第十条（节选）　考试结果应当书面报告省人大常委会主任会议。
书面方式
-/
def check_17a953c60732_10 : Rule := ⟨.written, "考试结果", "书面", "报告省人大常委会主任会议"⟩
theorem rule_17a953c60732_10 (e : Evidence) :
    review check_17a953c60732_10 e = .complete ↔ fulfilled check_17a953c60732_10 e :=
  complete_iff check_17a953c60732_10 e
example : tests check_17a953c60732_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第九条（节选）　常务委员会举行会议时，常务委员会组成人员应当按时出席会议，
按时办理
-/
def check_47248d851c8c_9 : Rule := ⟨.time, "常务委员会举行会议时，常务委员会组成人员", "按时", "出席会议"⟩
theorem rule_47248d851c8c_9 (e : Evidence) :
    review check_47248d851c8c_9 e = .complete ↔ fulfilled check_47248d851c8c_9 e :=
  complete_iff check_47248d851c8c_9 e
example : tests check_47248d851c8c_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十二条（节选）　发言内容与议题无关或者事先未经会议主持人同意而超过发言时间的，会议主持人应当及时予以提醒。
及时办理
-/
def check_47248d851c8c_42 : Rule := ⟨.time, "发言内容与议题无关或者事先未经会议主持人同意而超过发言时间的，会议主持人", "及时", "予以提醒"⟩
theorem rule_47248d851c8c_42 (e : Evidence) :
    review check_47248d851c8c_42 e = .complete ↔ fulfilled check_47248d851c8c_42 e :=
  complete_iff check_47248d851c8c_42 e
example : tests check_47248d851c8c_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十六条（节选）　常务委员会会议通过的地方性法规、人事任免事项、决议、决定等，应当及时在浙江人大网、《浙江日报》等媒体上公布，
及时办理
-/
def check_47248d851c8c_46 : Rule := ⟨.time, "常务委员会会议通过的地方性法规、人事任免事项、决议、决定等，", "及时", "在浙江人大网、《浙江日报》等媒体上公布"⟩
theorem rule_47248d851c8c_46 (e : Evidence) :
    review check_47248d851c8c_46 e = .complete ↔ fulfilled check_47248d851c8c_46 e :=
  complete_iff check_47248d851c8c_46 e
example : tests check_47248d851c8c_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第七十三条（节选）　省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，应当及时在浙江人大网、《浙江日报》等媒体上公布，
及时办理
-/
def check_c378060d1ceb_73 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和主席团发布的公告，", "及时", "在浙江人大网、《浙江日报》等媒体上公布"⟩
theorem rule_c378060d1ceb_73 (e : Evidence) :
    review check_c378060d1ceb_73 e = .complete ↔ fulfilled check_c378060d1ceb_73 e :=
  complete_iff check_c378060d1ceb_73 e
example : tests check_c378060d1ceb_73 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十二条（节选）　对地方总工会提出的劳动法律监督处理建议，以及其他妨碍职工参与民主管理、侵害职工民主权利的问题，应当及时进行调查处理。
及时办理
-/
def check_4bce3ffa604a_32 : Rule := ⟨.time, "对地方总工会提出的劳动法律监督处理建议，以及其他妨碍职工参与民主管理、侵害职工民主权利的问题，", "及时", "进行调查处理"⟩
theorem rule_4bce3ffa604a_32 (e : Evidence) :
    review check_4bce3ffa604a_32 e = .complete ↔ fulfilled check_4bce3ffa604a_32 e :=
  complete_iff check_4bce3ffa604a_32 e
example : tests check_4bce3ffa604a_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第四十七条（节选）　金融机构应当向社会公开金融服务项目、服务内容、资费标准和账户类业务的办理时限，
社会公开
-/
def check_fd3f4ddfd8a6_47 : Rule := ⟨.publicNotice, "金融机构", "向社会", "公开金融服务项目、服务内容、资费标准和账户类业务的办理时限"⟩
theorem rule_fd3f4ddfd8a6_47 (e : Evidence) :
    review check_fd3f4ddfd8a6_47 e = .complete ↔ fulfilled check_fd3f4ddfd8a6_47 e :=
  complete_iff check_fd3f4ddfd8a6_47 e
example : tests check_fd3f4ddfd8a6_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十七条（节选）　省经济和信息化主管部门应当会同有关部门对及时支付中小微企业款项工作进行监督检查。
会同办理
-/
def check_11feac31dc92_57 : Rule := ⟨.joint, "省经济和信息化主管部门", "会同有关部门", "对及时支付中小微企业款项工作进行监督检查"⟩
theorem rule_11feac31dc92_57 (e : Evidence) :
    review check_11feac31dc92_57 e = .complete ↔ fulfilled check_11feac31dc92_57 e :=
  complete_iff check_11feac31dc92_57 e
example : tests check_11feac31dc92_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第六条（节选）　科技主管部门应当会同其他有关部门根据国家和省产业政策以及本地国民经济与社会发展规划，
会同办理
-/
def check_5ba7229fe39b_6 : Rule := ⟨.joint, "科技主管部门", "会同其他有关部门", "根据国家和省产业政策以及本地国民经济与社会发展规划"⟩
theorem rule_5ba7229fe39b_6 (e : Evidence) :
    review check_5ba7229fe39b_6 e = .complete ↔ fulfilled check_5ba7229fe39b_6 e :=
  complete_iff check_5ba7229fe39b_6 e
example : tests check_5ba7229fe39b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第二十二条（节选）　省科技主管部门应当会同省财政部门建立统一的科技创新券使用平台，
会同办理
-/
def check_5ba7229fe39b_22 : Rule := ⟨.joint, "省科技主管部门", "会同省财政部门", "建立统一的科技创新券使用平台"⟩
theorem rule_5ba7229fe39b_22 (e : Evidence) :
    review check_5ba7229fe39b_22 e = .complete ↔ fulfilled check_5ba7229fe39b_22 e :=
  complete_iff check_5ba7229fe39b_22 e
example : tests check_5ba7229fe39b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第三十八条（节选）　行政机关应当按照国家和省有关规定对公共数据和电子文件进行归档和登记备份。
依指定依据办理
-/
def check_75335300d542_38 : Rule := ⟨.basis, "行政机关", "按照国家和省有关规定", "对公共数据和电子文件进行归档和登记备份"⟩
theorem rule_75335300d542_38 (e : Evidence) :
    review check_75335300d542_38 e = .complete ↔ fulfilled check_75335300d542_38 e :=
  complete_iff check_75335300d542_38 e
example : tests check_75335300d542_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c7cde6f98
原文节选
第十八条（节选）　文化主管部门应当定期公布机关、学校和其他企业事业单位的文化体育设施向社会开放情况。
周期办理
-/
def check_32640ccc1c9a_18 : Rule := ⟨.period, "文化主管部门", "定期", "公布机关、学校和其他企业事业单位的文化体育设施向社会开放情况"⟩
theorem rule_32640ccc1c9a_18 (e : Evidence) :
    review check_32640ccc1c9a_18 e = .complete ↔ fulfilled check_32640ccc1c9a_18 e :=
  complete_iff check_32640ccc1c9a_18 e
example : tests check_32640ccc1c9a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四十条（节选）　受理检举、控告或者投诉的机关应当及时调查、处理，
及时办理
-/
def check_27ae4f0e088d_40 : Rule := ⟨.time, "受理检举、控告或者投诉的机关", "及时", "调查、处理"⟩
theorem rule_27ae4f0e088d_40 (e : Evidence) :
    review check_27ae4f0e088d_40 e = .complete ↔ fulfilled check_27ae4f0e088d_40 e :=
  complete_iff check_27ae4f0e088d_40 e
example : tests check_27ae4f0e088d_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十八条（节选）　公路管理机构、收费公路经营管理者应当定期对公路的技术状态开展检测和评定，
周期办理
-/
def check_d18ec3078464_18 : Rule := ⟨.period, "公路管理机构、收费公路经营管理者", "定期", "对公路的技术状态开展检测和评定"⟩
theorem rule_d18ec3078464_18 (e : Evidence) :
    review check_d18ec3078464_18 e = .complete ↔ fulfilled check_d18ec3078464_18 e :=
  complete_iff check_d18ec3078464_18 e
example : tests check_d18ec3078464_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十三条（节选）　高速公路经营管理者应当及时足额解缴收取的通行费，
及时办理
-/
def check_d18ec3078464_43 : Rule := ⟨.time, "高速公路经营管理者", "及时", "足额解缴收取的通行费"⟩
theorem rule_d18ec3078464_43 (e : Evidence) :
    review check_d18ec3078464_43 e = .complete ↔ fulfilled check_d18ec3078464_43 e :=
  complete_iff check_d18ec3078464_43 e
example : tests check_d18ec3078464_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第四十九条（节选）　高速公路服务区应当免费提供停车场所、公共卫生间和临时休息场所，
免费办理
-/
def check_d18ec3078464_49 : Rule := ⟨.free, "高速公路服务区", "免费", "提供停车场所、公共卫生间和临时休息场所"⟩
theorem rule_d18ec3078464_49 (e : Evidence) :
    review check_d18ec3078464_49 e = .complete ↔ fulfilled check_d18ec3078464_49 e :=
  complete_iff check_d18ec3078464_49 e
example : tests check_d18ec3078464_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第五十条（节选）　对停留在主线上的故障车辆、事故车辆，高速公路经营管理者应当及时免费拖曳、牵引至最近出口外的临时停放处，
及时办理
-/
def check_d18ec3078464_50 : Rule := ⟨.time, "对停留在主线上的故障车辆、事故车辆，高速公路经营管理者", "及时", "免费拖曳、牵引至最近出口外的临时停放处"⟩
theorem rule_d18ec3078464_50 (e : Evidence) :
    review check_d18ec3078464_50 e = .complete ↔ fulfilled check_d18ec3078464_50 e :=
  complete_iff check_d18ec3078464_50 e
example : tests check_d18ec3078464_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第二十五条（节选）　农业机械生产者应当依照《农业机械安全监督管理条例》的规定组织生产，
依指定依据办理
-/
def check_a49a5e793ab8_25 : Rule := ⟨.basis, "农业机械生产者", "依照《农业机械安全监督管理条例》的规定", "组织生产"⟩
theorem rule_a49a5e793ab8_25 (e : Evidence) :
    review check_a49a5e793ab8_25 e = .complete ↔ fulfilled check_a49a5e793ab8_25 e :=
  complete_iff check_a49a5e793ab8_25 e
example : tests check_a49a5e793ab8_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第三十二条（节选）　县（市、区）农业机械化主管部门应当定期对可能危及人身财产安全的农业机械实行免费实地安全检验。
周期办理
-/
def check_a49a5e793ab8_32 : Rule := ⟨.period, "县（市、区）农业机械化主管部门", "定期", "对可能危及人身财产安全的农业机械实行免费实地安全检验"⟩
theorem rule_a49a5e793ab8_32 (e : Evidence) :
    review check_a49a5e793ab8_32 e = .complete ↔ fulfilled check_a49a5e793ab8_32 e :=
  complete_iff check_a49a5e793ab8_32 e
example : tests check_a49a5e793ab8_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第三十三条（节选）　县（市、区）农业机械化主管部门对达到报废条件的可能危及人身财产安全的农业机械，应当书面告知其所有人。
书面方式
-/
def check_a49a5e793ab8_33 : Rule := ⟨.written, "县（市、区）农业机械化主管部门对达到报废条件的可能危及人身财产安全的农业机械，", "书面", "告知其所有人"⟩
theorem rule_a49a5e793ab8_33 (e : Evidence) :
    review check_a49a5e793ab8_33 e = .complete ↔ fulfilled check_a49a5e793ab8_33 e :=
  complete_iff check_a49a5e793ab8_33 e
example : tests check_a49a5e793ab8_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第十条（节选）　县级以上人民政府农产品质量监督管理部门应当会同生态环境、自然资源等部门按照保障农产品质量安全的要求，
会同办理
-/
def check_4523d33a27a3_10 : Rule := ⟨.joint, "县级以上人民政府农产品质量监督管理部门", "会同生态环境、自然资源等部门", "按照保障农产品质量安全的要求"⟩
theorem rule_4523d33a27a3_10 (e : Evidence) :
    review check_4523d33a27a3_10 e = .complete ↔ fulfilled check_4523d33a27a3_10 e :=
  complete_iff check_4523d33a27a3_10 e
example : tests check_4523d33a27a3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第二十三条（节选）　市场监督管理部门应当会同农产品质量监督管理部门组织引导农产品批发市场、商场超市等与农产品生产经营企业实行对接，
会同办理
-/
def check_4523d33a27a3_23 : Rule := ⟨.joint, "市场监督管理部门", "会同农产品质量监督管理部门", "组织引导农产品批发市场、商场超市等与农产品生产经营企业实行对接"⟩
theorem rule_4523d33a27a3_23 (e : Evidence) :
    review check_4523d33a27a3_23 e = .complete ↔ fulfilled check_4523d33a27a3_23 e :=
  complete_iff check_4523d33a27a3_23 e
example : tests check_4523d33a27a3_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第十五条（节选）　村集体经济组织应当每年召开本集体经济组织成员大会或者成员代表大会，
逐年办理
-/
def check_5d5bd3105c82_15 : Rule := ⟨.period, "村集体经济组织", "每年", "召开本集体经济组织成员大会或者成员代表大会"⟩
theorem rule_5d5bd3105c82_15 (e : Evidence) :
    review check_5d5bd3105c82_15 e = .complete ↔ fulfilled check_5d5bd3105c82_15 e :=
  complete_iff check_5d5bd3105c82_15 e
example : tests check_5d5bd3105c82_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三十一条（节选）　农村集体资产股权依法继承、转让的，记载的相关信息应当及时予以变更。
及时办理
-/
def check_5d5bd3105c82_31 : Rule := ⟨.time, "农村集体资产股权依法继承、转让的，记载的相关信息", "及时", "予以变更"⟩
theorem rule_5d5bd3105c82_31 (e : Evidence) :
    review check_5d5bd3105c82_31 e = .complete ↔ fulfilled check_5d5bd3105c82_31 e :=
  complete_iff check_5d5bd3105c82_31 e
example : tests check_5d5bd3105c82_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十六条（节选）　从事动物饲养、屠宰、经营、运输、隔离、科研、诊疗以及动物产品生产、经营、运输、加工、贮藏等活动的单位和个人，应当按照国家和省规定对病死动物、病害动物产品进行无害化处理，
依指定依据办理
-/
def check_9948e00ffb02_26 : Rule := ⟨.basis, "从事动物饲养、屠宰、经营、运输、隔离、科研、诊疗以及动物产品生产、经营、运输、加工、贮藏等活动的单位和个人，", "按照国家和省规定", "对病死动物、病害动物产品进行无害化处理"⟩
theorem rule_9948e00ffb02_26 (e : Evidence) :
    review check_9948e00ffb02_26 e = .complete ↔ fulfilled check_9948e00ffb02_26 e :=
  complete_iff check_9948e00ffb02_26 e
example : tests check_9948e00ffb02_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十七条（节选）　有关单位和部门应当按照国家和省规定对死亡动物进行无害化处理，
依指定依据办理
-/
def check_9948e00ffb02_27 : Rule := ⟨.basis, "有关单位和部门", "按照国家和省规定", "对死亡动物进行无害化处理"⟩
theorem rule_9948e00ffb02_27 (e : Evidence) :
    review check_9948e00ffb02_27 e = .complete ↔ fulfilled check_9948e00ffb02_27 e :=
  complete_iff check_9948e00ffb02_27 e
example : tests check_9948e00ffb02_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第二十五条（节选）　劳动保障监察员进行现场监察时，被检查对象有关负责人及其他有关人员应当如实回答询问，
如实提供
-/
def check_6dd90267e2bc_25 : Rule := ⟨.truthful, "劳动保障监察员进行现场监察时，被检查对象有关负责人及其他有关人员", "如实", "回答询问"⟩
theorem rule_6dd90267e2bc_25 (e : Evidence) :
    review check_6dd90267e2bc_25 e = .complete ↔ fulfilled check_6dd90267e2bc_25 e :=
  complete_iff check_6dd90267e2bc_25 e
example : tests check_6dd90267e2bc_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十五条（节选）　城市、县人民政府城乡建设主管部门应当会同同级文物主管部门组织本行政区域的历史建筑普查，
会同办理
-/
def check_40b7dda35bc5_15 : Rule := ⟨.joint, "城市、县人民政府城乡建设主管部门", "会同同级文物主管部门", "组织本行政区域的历史建筑普查"⟩
theorem rule_40b7dda35bc5_15 (e : Evidence) :
    review check_40b7dda35bc5_15 e = .complete ↔ fulfilled check_40b7dda35bc5_15 e :=
  complete_iff check_40b7dda35bc5_15 e
example : tests check_40b7dda35bc5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第三十六条（节选）　城市、县人民政府城乡建设主管部门应当会同同级文物、自然资源主管部门编制历史建筑保护图则，
会同办理
-/
def check_40b7dda35bc5_36 : Rule := ⟨.joint, "城市、县人民政府城乡建设主管部门", "会同同级文物、自然资源主管部门", "编制历史建筑保护图则"⟩
theorem rule_40b7dda35bc5_36 (e : Evidence) :
    review check_40b7dda35bc5_36 e = .complete ↔ fulfilled check_40b7dda35bc5_36 e :=
  complete_iff check_40b7dda35bc5_36 e
example : tests check_40b7dda35bc5_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十二条（节选）　县级以上人民政府应当定期组织有关部门和专家对本行政区域内历史文化名城、街区、名镇、名村的保护情况进行检查与评估，
周期办理
-/
def check_40b7dda35bc5_42 : Rule := ⟨.period, "县级以上人民政府", "定期", "组织有关部门和专家对本行政区域内历史文化名城、街区、名镇、名村的保护情况进行检查与评估"⟩
theorem rule_40b7dda35bc5_42 (e : Evidence) :
    review check_40b7dda35bc5_42 e = .complete ↔ fulfilled check_40b7dda35bc5_42 e :=
  complete_iff check_40b7dda35bc5_42 e
example : tests check_40b7dda35bc5_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四十七条（节选）　投票结束后，选民推选出来的监票、计票人员应当立即密封票箱，
立即办理
-/
def check_9ec180083ac7_47 : Rule := ⟨.time, "投票结束后，选民推选出来的监票、计票人员", "立即", "密封票箱"⟩
theorem rule_9ec180083ac7_47 (e : Evidence) :
    review check_9ec180083ac7_47 e = .complete ↔ fulfilled check_9ec180083ac7_47 e :=
  complete_iff check_9ec180083ac7_47 e
example : tests check_9ec180083ac7_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第六十一条（节选）　主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时依法调查处理；
及时办理
-/
def check_9ec180083ac7_61 : Rule := ⟨.time, "主持选举的机构发现有破坏选举的行为或者收到对破坏选举行为的举报，", "及时", "依法调查处理"⟩
theorem rule_9ec180083ac7_61 (e : Evidence) :
    review check_9ec180083ac7_61 e = .complete ↔ fulfilled check_9ec180083ac7_61 e :=
  complete_iff check_9ec180083ac7_61 e
example : tests check_9ec180083ac7_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第十五条（节选）　行政执法监督人员履行监督检查职责时，有关单位和个人应当如实反映情况，
如实提供
-/
def check_2df6c33edfb3_15 : Rule := ⟨.truthful, "行政执法监督人员履行监督检查职责时，有关单位和个人", "如实", "反映情况"⟩
theorem rule_2df6c33edfb3_15 (e : Evidence) :
    review check_2df6c33edfb3_15 e = .complete ↔ fulfilled check_2df6c33edfb3_15 e :=
  complete_iff check_2df6c33edfb3_15 e
example : tests check_2df6c33edfb3_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十二条（节选）　监督检查部门调查涉嫌不正当竞争行为时，被调查的经营者、利害关系人、其他有关单位和个人应当如实提供有关资料或者说明情况，
如实提供
-/
def check_72fef06329bb_22 : Rule := ⟨.truthful, "监督检查部门调查涉嫌不正当竞争行为时，被调查的经营者、利害关系人、其他有关单位和个人", "如实", "提供有关资料或者说明情况"⟩
theorem rule_72fef06329bb_22 (e : Evidence) :
    review check_72fef06329bb_22 e = .complete ↔ fulfilled check_72fef06329bb_22 e :=
  complete_iff check_72fef06329bb_22 e
example : tests check_72fef06329bb_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十九条（节选）　发展规划自实施第二年起，发展改革主管部门应当每年向本级人民代表大会财政经济委员会报送发展规划上一年度实施情况的监测报告。
逐年办理
-/
def check_df5b44209454_39 : Rule := ⟨.period, "发展规划自实施第二年起，发展改革主管部门", "每年", "向本级人民代表大会财政经济委员会报送发展规划上一年度实施情况的监测报告"⟩
theorem rule_df5b44209454_39 (e : Evidence) :
    review check_df5b44209454_39 e = .complete ↔ fulfilled check_df5b44209454_39 e :=
  complete_iff check_df5b44209454_39 e
example : tests check_df5b44209454_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十条（节选）　常务委员会应当每年听取和审议本级人民政府关于法治政府建设情况的报告，
逐年办理
-/
def check_7dd7269b174e_10 : Rule := ⟨.period, "常务委员会", "每年", "听取和审议本级人民政府关于法治政府建设情况的报告"⟩
theorem rule_7dd7269b174e_10 (e : Evidence) :
    review check_7dd7269b174e_10 e = .complete ↔ fulfilled check_7dd7269b174e_10 e :=
  complete_iff check_7dd7269b174e_10 e
example : tests check_7dd7269b174e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十一条（节选）　年度监督工作计划的调整情况和临时确定的监督议题，应当及时告知常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院。
及时办理
-/
def check_7dd7269b174e_11 : Rule := ⟨.time, "年度监督工作计划的调整情况和临时确定的监督议题，", "及时", "告知常务委员会组成人员和本级人民政府、监察委员会、人民法院、人民检察院"⟩
theorem rule_7dd7269b174e_11 (e : Evidence) :
    review check_7dd7269b174e_11 e = .complete ↔ fulfilled check_7dd7269b174e_11 e :=
  complete_iff check_7dd7269b174e_11 e
example : tests check_7dd7269b174e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第三十五条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_7dd7269b174e_35 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_7dd7269b174e_35 (e : Evidence) :
    review check_7dd7269b174e_35 e = .complete ↔ fulfilled check_7dd7269b174e_35 e :=
  complete_iff check_7dd7269b174e_35 e
example : tests check_7dd7269b174e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十二条（节选）　政府投资建设的哲学社会科学普及场所，应当免费向公众开放。
免费办理
-/
def check_847150fa57fb_22 : Rule := ⟨.free, "政府投资建设的哲学社会科学普及场所，", "免费", "向公众开放"⟩
theorem rule_847150fa57fb_22 (e : Evidence) :
    review check_847150fa57fb_22 e = .complete ↔ fulfilled check_847150fa57fb_22 e :=
  complete_iff check_847150fa57fb_22 e
example : tests check_847150fa57fb_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十四条（节选）　省、设区的市哲学社会科学工作机构应当定期组织开展公众人文社会科学素养调查评估并向社会公布。
周期办理
-/
def check_847150fa57fb_24 : Rule := ⟨.period, "省、设区的市哲学社会科学工作机构", "定期", "组织开展公众人文社会科学素养调查评估并向社会公布"⟩
theorem rule_847150fa57fb_24 (e : Evidence) :
    review check_847150fa57fb_24 e = .complete ↔ fulfilled check_847150fa57fb_24 e :=
  complete_iff check_847150fa57fb_24 e
example : tests check_847150fa57fb_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第二十五条（节选）　省哲学社会科学工作机构应当会同省人才主管部门编制哲学社会科学人才发展规划，
会同办理
-/
def check_847150fa57fb_25 : Rule := ⟨.joint, "省哲学社会科学工作机构", "会同省人才主管部门", "编制哲学社会科学人才发展规划"⟩
theorem rule_847150fa57fb_25 (e : Evidence) :
    review check_847150fa57fb_25 e = .complete ↔ fulfilled check_847150fa57fb_25 e :=
  complete_iff check_847150fa57fb_25 e
example : tests check_847150fa57fb_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十七条（节选）　自然资源主管部门以及其他有关部门，应当及时受理举报，
及时办理
-/
def check_60cad60d0f0b_67 : Rule := ⟨.time, "自然资源主管部门以及其他有关部门，", "及时", "受理举报"⟩
theorem rule_60cad60d0f0b_67 (e : Evidence) :
    review check_60cad60d0f0b_67 e = .complete ↔ fulfilled check_60cad60d0f0b_67 e :=
  complete_iff check_60cad60d0f0b_67 e
example : tests check_60cad60d0f0b_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第六十八条（节选）　自然资源、公共数据主管部门应当会同有关部门完善国土空间治理数字化平台的数据目录、数据格式、更新频率、共享方式等规则，
会同办理
-/
def check_60cad60d0f0b_68 : Rule := ⟨.joint, "自然资源、公共数据主管部门", "会同有关部门", "完善国土空间治理数字化平台的数据目录、数据格式、更新频率、共享方式等规则"⟩
theorem rule_60cad60d0f0b_68 (e : Evidence) :
    review check_60cad60d0f0b_68 e = .complete ↔ fulfilled check_60cad60d0f0b_68 e :=
  complete_iff check_60cad60d0f0b_68 e
example : tests check_60cad60d0f0b_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第十八条（节选）　上级人民政府应当每年对下级人民政府耕地保护责任目标落实情况进行考核。
逐年办理
-/
def check_e17812b3f9ad_18 : Rule := ⟨.period, "上级人民政府", "每年", "对下级人民政府耕地保护责任目标落实情况进行考核"⟩
theorem rule_e17812b3f9ad_18 (e : Evidence) :
    review check_e17812b3f9ad_18 e = .complete ↔ fulfilled check_e17812b3f9ad_18 e :=
  complete_iff check_e17812b3f9ad_18 e
example : tests check_e17812b3f9ad_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十三条（节选）　以出让等有偿方式取得国有建设用地使用权的组织或者个人，应当按照国家和省有关规定缴纳土地使用权出让金等土地有偿使用费和其他费用。
依指定依据办理
-/
def check_e17812b3f9ad_33 : Rule := ⟨.basis, "以出让等有偿方式取得国有建设用地使用权的组织或者个人，", "按照国家和省有关规定", "缴纳土地使用权出让金等土地有偿使用费和其他费用"⟩
theorem rule_e17812b3f9ad_33 (e : Evidence) :
    review check_e17812b3f9ad_33 e = .complete ↔ fulfilled check_e17812b3f9ad_33 e :=
  complete_iff check_e17812b3f9ad_33 e
example : tests check_e17812b3f9ad_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十四条（节选）　地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在浙江省人民代表大会常务委员会公报和中国人大网、浙江人大网以及《浙江日报》上全文刊载。
及时办理
-/
def check_c36d7bfedabb_54 : Rule := ⟨.time, "地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在浙江省人民代表大会常务委员会公报和中国人大网、浙江人大网以及《浙江日报》上全文刊载"⟩
theorem rule_c36d7bfedabb_54 (e : Evidence) :
    review check_c36d7bfedabb_54 e = .complete ↔ fulfilled check_c36d7bfedabb_54 e :=
  complete_iff check_c36d7bfedabb_54 e
example : tests check_c36d7bfedabb_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第八十条（节选）　设区的市人民代表大会及其常务委员会修改、废止地方性法规，应当依照本章规定报请批准。
依指定依据办理
-/
def check_c36d7bfedabb_80 : Rule := ⟨.basis, "设区的市人民代表大会及其常务委员会修改、废止地方性法规，", "依照本章规定", "报请批准"⟩
theorem rule_c36d7bfedabb_80 (e : Evidence) :
    review check_c36d7bfedabb_80 e = .complete ↔ fulfilled check_c36d7bfedabb_80 e :=
  complete_iff check_c36d7bfedabb_80 e
example : tests check_c36d7bfedabb_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第九条（节选）　民间融资服务企业应当按照省有关规定向设区的市地方金融工作部门备案。
依指定依据办理
-/
def check_2aa226d2ee0f_9 : Rule := ⟨.basis, "民间融资服务企业", "按照省有关规定", "向设区的市地方金融工作部门备案"⟩
theorem rule_2aa226d2ee0f_9 (e : Evidence) :
    review check_2aa226d2ee0f_9 e = .complete ↔ fulfilled check_2aa226d2ee0f_9 e :=
  complete_iff check_2aa226d2ee0f_9 e
example : tests check_2aa226d2ee0f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第十条（节选）　主要街道和重点地区的建筑物、构筑物和其他设施，应当按照有关规定定期清洗、粉刷和修饰，
依指定依据办理
-/
def check_6d2c6d399ac6_10 : Rule := ⟨.basis, "主要街道和重点地区的建筑物、构筑物和其他设施，", "按照有关规定", "定期清洗、粉刷和修饰"⟩
theorem rule_6d2c6d399ac6_10 (e : Evidence) :
    review check_6d2c6d399ac6_10 e = .complete ↔ fulfilled check_6d2c6d399ac6_10 e :=
  complete_iff check_6d2c6d399ac6_10 e
example : tests check_6d2c6d399ac6_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第七条（节选）　设区的市、县（市、区）住房城乡建设主管部门应当会同自然资源、教育、民政、卫生健康、文化广电旅游、体育等部门建立城镇社区体检制度，
会同办理
-/
def check_a369c3f6ba6e_7 : Rule := ⟨.joint, "设区的市、县（市、区）住房城乡建设主管部门", "会同自然资源、教育、民政、卫生健康、文化广电旅游、体育等部门", "建立城镇社区体检制度"⟩
theorem rule_a369c3f6ba6e_7 (e : Evidence) :
    review check_a369c3f6ba6e_7 e = .complete ↔ fulfilled check_a369c3f6ba6e_7 e :=
  complete_iff check_a369c3f6ba6e_7 e
example : tests check_a369c3f6ba6e_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十六条（节选）　省能源主管部门应当会同有关部门制定煤炭消费总量中长期控制目标，
会同办理
-/
def check_54f0da2e9810_26 : Rule := ⟨.joint, "省能源主管部门", "会同有关部门", "制定煤炭消费总量中长期控制目标"⟩
theorem rule_54f0da2e9810_26 (e : Evidence) :
    review check_54f0da2e9810_26 e = .complete ↔ fulfilled check_54f0da2e9810_26 e :=
  complete_iff check_54f0da2e9810_26 e
example : tests check_54f0da2e9810_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十七条（节选）　发展改革主管部门应当会同市场监督管理、生态环境、海关等部门建立健全煤炭质量管理制度和协作机制。
会同办理
-/
def check_54f0da2e9810_27 : Rule := ⟨.joint, "发展改革主管部门", "会同市场监督管理、生态环境、海关等部门", "建立健全煤炭质量管理制度和协作机制"⟩
theorem rule_54f0da2e9810_27 (e : Evidence) :
    review check_54f0da2e9810_27 e = .complete ↔ fulfilled check_54f0da2e9810_27 e :=
  complete_iff check_54f0da2e9810_27 e
example : tests check_54f0da2e9810_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第十八条（节选）　发现存在性别歧视及其他侵犯妇女权益内容的，应当及时采取停止生成、停止传输、消除等处置措施，
及时办理
-/
def check_a5c2b52a8d2a_18 : Rule := ⟨.time, "发现存在性别歧视及其他侵犯妇女权益内容的，", "及时", "采取停止生成、停止传输、消除等处置措施"⟩
theorem rule_a5c2b52a8d2a_18 (e : Evidence) :
    review check_a5c2b52a8d2a_18 e = .complete ↔ fulfilled check_a5c2b52a8d2a_18 e :=
  complete_iff check_a5c2b52a8d2a_18 e
example : tests check_a5c2b52a8d2a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第四十三条（节选）　县（市、区）教育行政部门应当向社会公布非营利性民办幼儿园和提供普惠性学前教育服务的民办幼儿园的名录、收费标准以及政府扶持措施等相关情况。
社会公开
-/
def check_0c1cdcfae74b_43 : Rule := ⟨.publicNotice, "县（市、区）教育行政部门", "向社会", "公布非营利性民办幼儿园和提供普惠性学前教育服务的民办幼儿园的名录、收费标准以及政府扶持措施等相关情况"⟩
theorem rule_0c1cdcfae74b_43 (e : Evidence) :
    review check_0c1cdcfae74b_43 e = .complete ↔ fulfilled check_0c1cdcfae74b_43 e :=
  complete_iff check_0c1cdcfae74b_43 e
example : tests check_0c1cdcfae74b_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第四十八条（节选）　省人民检察院应当会同有关部门建立安全生产公益诉讼工作协作机制，
会同办理
-/
def check_b5167ffa0dff_48 : Rule := ⟨.joint, "省人民检察院", "会同有关部门", "建立安全生产公益诉讼工作协作机制"⟩
theorem rule_b5167ffa0dff_48 (e : Evidence) :
    review check_b5167ffa0dff_48 e = .complete ↔ fulfilled check_b5167ffa0dff_48 e :=
  complete_iff check_b5167ffa0dff_48 e
example : tests check_b5167ffa0dff_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0ba32fa46f7
原文节选
第二十八条（节选）　宗教团体、宗教院校、宗教活动场所应当按照国家有关规定建立健全财务、资产、人员等管理制度，
依指定依据办理
-/
def check_438661073c0e_28 : Rule := ⟨.basis, "宗教团体、宗教院校、宗教活动场所", "按照国家有关规定", "建立健全财务、资产、人员等管理制度"⟩
theorem rule_438661073c0e_28 (e : Evidence) :
    review check_438661073c0e_28 e = .complete ↔ fulfilled check_438661073c0e_28 e :=
  complete_iff check_438661073c0e_28 e
example : tests check_438661073c0e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十四条（节选）　代表参加视察、专题调研活动，被视察、调研的单位应当如实介绍情况，
如实提供
-/
def check_476f77a6b93b_24 : Rule := ⟨.truthful, "代表参加视察、专题调研活动，被视察、调研的单位", "如实", "介绍情况"⟩
theorem rule_476f77a6b93b_24 (e : Evidence) :
    review check_476f77a6b93b_24 e = .complete ↔ fulfilled check_476f77a6b93b_24 e :=
  complete_iff check_476f77a6b93b_24 e
example : tests check_476f77a6b93b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十九条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_476f77a6b93b_29 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_476f77a6b93b_29 (e : Evidence) :
    review check_476f77a6b93b_29 e = .complete ↔ fulfilled check_476f77a6b93b_29 e :=
  complete_iff check_476f77a6b93b_29 e
example : tests check_476f77a6b93b_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三十九条（节选）　县级以上的地方各级人民代表大会常务委员会主任会议成员和乡、民族乡、镇的人民代表大会主席、副主席，应当定期接待本级人民代表大会代表，
周期办理
-/
def check_476f77a6b93b_39 : Rule := ⟨.period, "县级以上的地方各级人民代表大会常务委员会主任会议成员和乡、民族乡、镇的人民代表大会主席、副主席，", "定期", "接待本级人民代表大会代表"⟩
theorem rule_476f77a6b93b_39 (e : Evidence) :
    review check_476f77a6b93b_39 e = .complete ↔ fulfilled check_476f77a6b93b_39 e :=
  complete_iff check_476f77a6b93b_39 e
example : tests check_476f77a6b93b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第三十六条（节选）　土地承包经营权证损毁、遗失的，原发证机关根据承包方的申请，应当及时办理换发或者补发手续。
及时办理
-/
def check_368ae3638870_36 : Rule := ⟨.time, "土地承包经营权证损毁、遗失的，原发证机关根据承包方的申请，", "及时", "办理换发或者补发手续"⟩
theorem rule_368ae3638870_36 (e : Evidence) :
    review check_368ae3638870_36 e = .complete ↔ fulfilled check_368ae3638870_36 e :=
  complete_iff check_368ae3638870_36 e
example : tests check_368ae3638870_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十条（节选）　银行业金融机构、非银行支付机构为客户开立银行账户、支付账户时，应当按照国家规定开展客户尽职调查，
依指定依据办理
-/
def check_45d0e196758b_20 : Rule := ⟨.basis, "银行业金融机构、非银行支付机构为客户开立银行账户、支付账户时，", "按照国家规定", "开展客户尽职调查"⟩
theorem rule_45d0e196758b_20 (e : Evidence) :
    review check_45d0e196758b_20 e = .complete ↔ fulfilled check_45d0e196758b_20 e :=
  complete_iff check_45d0e196758b_20 e
example : tests check_45d0e196758b_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第二十九条（节选）　协商机制的三方代表应当定期召开协商会议，
周期办理
-/
def check_685ed0246023_29 : Rule := ⟨.period, "协商机制的三方代表", "定期", "召开协商会议"⟩
theorem rule_685ed0246023_29 (e : Evidence) :
    review check_685ed0246023_29 e = .complete ↔ fulfilled check_685ed0246023_29 e :=
  complete_iff check_685ed0246023_29 e
example : tests check_685ed0246023_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第四十条（节选）　农村社区应当按照国家和省有关规定建立社区服务中心，
依指定依据办理
-/
def check_d911870738d1_40 : Rule := ⟨.basis, "农村社区", "按照国家和省有关规定", "建立社区服务中心"⟩
theorem rule_d911870738d1_40 (e : Evidence) :
    review check_d911870738d1_40 e = .complete ↔ fulfilled check_d911870738d1_40 e :=
  complete_iff check_d911870738d1_40 e
example : tests check_d911870738d1_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十七条（节选）　发生矿山事故，矿山企业必须立即组织抢救，
立即办理
-/
def check_faaa796157c7_37 : Rule := ⟨.time, "发生矿山事故，矿山企业", "立即", "组织抢救"⟩
theorem rule_faaa796157c7_37 (e : Evidence) :
    review check_faaa796157c7_37 e = .complete ↔ fulfilled check_faaa796157c7_37 e :=
  complete_iff check_faaa796157c7_37 e
example : tests check_faaa796157c7_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十九条（节选）　对公路营运载客汽车、危险化学品运输车等涉及公共安全、容易造成重大伤亡事故的车辆驾驶人，驾驶人所在地公安机关交通管理部门应当每年组织为期两日的道路交通安全法律、法规和相关知识的教育。
逐年办理
-/
def check_8466f6c8c5a3_29 : Rule := ⟨.period, "对公路营运载客汽车、危险化学品运输车等涉及公共安全、容易造成重大伤亡事故的车辆驾驶人，驾驶人所在地公安机关交通管理部门", "每年", "组织为期两日的道路交通安全法律、法规和相关知识的教育"⟩
theorem rule_8466f6c8c5a3_29 (e : Evidence) :
    review check_8466f6c8c5a3_29 e = .complete ↔ fulfilled check_8466f6c8c5a3_29 e :=
  complete_iff check_8466f6c8c5a3_29 e
example : tests check_8466f6c8c5a3_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第二十七条（节选）　公共图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、青少年活动中心、妇女儿童活动中心、工人文化宫、体育场馆等公共文化设施管理单位，应当定期开展公益性家庭教育指导活动。
周期办理
-/
def check_454992841977_27 : Rule := ⟨.period, "公共图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、青少年活动中心、妇女儿童活动中心、工人文化宫、体育场馆等公共文化设施管理单位，", "定期", "开展公益性家庭教育指导活动"⟩
theorem rule_454992841977_27 (e : Evidence) :
    review check_454992841977_27 e = .complete ↔ fulfilled check_454992841977_27 e :=
  complete_iff check_454992841977_27 e
example : tests check_454992841977_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第二十七条（节选）　卫生健康主管部门应当会同商务主管部门加强对医疗机构护工服务的监督管理。
会同办理
-/
def check_78ffd45f68da_27 : Rule := ⟨.joint, "卫生健康主管部门", "会同商务主管部门", "加强对医疗机构护工服务的监督管理"⟩
theorem rule_78ffd45f68da_27 (e : Evidence) :
    review check_78ffd45f68da_27 e = .complete ↔ fulfilled check_78ffd45f68da_27 e :=
  complete_iff check_78ffd45f68da_27 e
example : tests check_78ffd45f68da_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第八条（节选）　为民族团结进步工作做出显著成绩的单位、个人，各级人民政府及有关部门应当按照有关规定给予表彰、奖励。
依指定依据办理
-/
def check_adda88e9c657_8 : Rule := ⟨.basis, "为民族团结进步工作做出显著成绩的单位、个人，各级人民政府及有关部门", "按照有关规定", "给予表彰、奖励"⟩
theorem rule_adda88e9c657_8 (e : Evidence) :
    review check_adda88e9c657_8 e = .complete ↔ fulfilled check_adda88e9c657_8 e :=
  complete_iff check_adda88e9c657_8 e
example : tests check_adda88e9c657_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第二十四条（节选）　人力资源社会保障部门应当会同同级有关部门建立创业项目征集、评估、推介制度，
会同办理
-/
def check_14fe127ce9b8_24 : Rule := ⟨.joint, "人力资源社会保障部门", "会同同级有关部门", "建立创业项目征集、评估、推介制度"⟩
theorem rule_14fe127ce9b8_24 (e : Evidence) :
    review check_14fe127ce9b8_24 e = .complete ↔ fulfilled check_14fe127ce9b8_24 e :=
  complete_iff check_14fe127ce9b8_24 e
example : tests check_14fe127ce9b8_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第三十九条（节选）　人力资源社会保障部门应当会同同级财政部门建立健全职业培训补贴标准的评估调整机制，
会同办理
-/
def check_14fe127ce9b8_39 : Rule := ⟨.joint, "人力资源社会保障部门", "会同同级财政部门", "建立健全职业培训补贴标准的评估调整机制"⟩
theorem rule_14fe127ce9b8_39 (e : Evidence) :
    review check_14fe127ce9b8_39 e = .complete ↔ fulfilled check_14fe127ce9b8_39 e :=
  complete_iff check_14fe127ce9b8_39 e
example : tests check_14fe127ce9b8_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第五十三条（节选）　用人单位招用公益性岗位工作人员，应当向社会公开发布公益性岗位招聘公告，
社会公开
-/
def check_14fe127ce9b8_53 : Rule := ⟨.publicNotice, "用人单位招用公益性岗位工作人员，", "向社会", "公开发布公益性岗位招聘公告"⟩
theorem rule_14fe127ce9b8_53 (e : Evidence) :
    review check_14fe127ce9b8_53 e = .complete ↔ fulfilled check_14fe127ce9b8_53 e :=
  complete_iff check_14fe127ce9b8_53 e
example : tests check_14fe127ce9b8_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十一条（节选）　省、设区的市统计、人力资源社会保障等部门应当定期发布行业平均工资和人力资源市场工资价位等信息，
周期办理
-/
def check_14fe127ce9b8_61 : Rule := ⟨.period, "省、设区的市统计、人力资源社会保障等部门", "定期", "发布行业平均工资和人力资源市场工资价位等信息"⟩
theorem rule_14fe127ce9b8_61 (e : Evidence) :
    review check_14fe127ce9b8_61 e = .complete ↔ fulfilled check_14fe127ce9b8_61 e :=
  complete_iff check_14fe127ce9b8_61 e
example : tests check_14fe127ce9b8_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十七条（节选）　人力资源社会保障部门在履行职责过程中发现侵害妇女、残疾人合法权益等问题线索，需要检察机关提起公益诉讼的，应当及时移送同级检察机关。
及时办理
-/
def check_14fe127ce9b8_67 : Rule := ⟨.time, "人力资源社会保障部门在履行职责过程中发现侵害妇女、残疾人合法权益等问题线索，需要检察机关提起公益诉讼的，", "及时", "移送同级检察机关"⟩
theorem rule_14fe127ce9b8_67 (e : Evidence) :
    review check_14fe127ce9b8_67 e = .complete ↔ fulfilled check_14fe127ce9b8_67 e :=
  complete_iff check_14fe127ce9b8_67 e
example : tests check_14fe127ce9b8_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十八条（节选）　工会劳动法律监督委员会受理劳动者投诉的有关事项后，应当及时派员听取劳动者和用人单位意见，
及时办理
-/
def check_27b8b8410cb3_18 : Rule := ⟨.time, "工会劳动法律监督委员会受理劳动者投诉的有关事项后，", "及时", "派员听取劳动者和用人单位意见"⟩
theorem rule_27b8b8410cb3_18 (e : Evidence) :
    review check_27b8b8410cb3_18 e = .complete ↔ fulfilled check_27b8b8410cb3_18 e :=
  complete_iff check_27b8b8410cb3_18 e
example : tests check_27b8b8410cb3_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第十四条（节选）　平安建设组织协调机构及其办事机构、各级人民政府及有关部门应当及时分析社会风险隐患发生的原因，
及时办理
-/
def check_444d655d7443_14 : Rule := ⟨.time, "平安建设组织协调机构及其办事机构、各级人民政府及有关部门", "及时", "分析社会风险隐患发生的原因"⟩
theorem rule_444d655d7443_14 (e : Evidence) :
    review check_444d655d7443_14 e = .complete ↔ fulfilled check_444d655d7443_14 e :=
  complete_iff check_444d655d7443_14 e
example : tests check_444d655d7443_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三十三条（节选）　对存在重大安全隐患的物品应当及时向有关部门报告。
及时办理
-/
def check_444d655d7443_33 : Rule := ⟨.time, "对存在重大安全隐患的物品", "及时", "向有关部门报告"⟩
theorem rule_444d655d7443_33 (e : Evidence) :
    review check_444d655d7443_33 e = .complete ↔ fulfilled check_444d655d7443_33 e :=
  complete_iff check_444d655d7443_33 e
example : tests check_444d655d7443_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十五条（节选）　省建设行政主管部门应当会同省人防、消防等部门加强对施工图设计文件审查机构的监督管理。
会同办理
-/
def check_9a4dde59e5ff_25 : Rule := ⟨.joint, "省建设行政主管部门", "会同省人防、消防等部门", "加强对施工图设计文件审查机构的监督管理"⟩
theorem rule_9a4dde59e5ff_25 (e : Evidence) :
    review check_9a4dde59e5ff_25 e = .complete ↔ fulfilled check_9a4dde59e5ff_25 e :=
  complete_iff check_9a4dde59e5ff_25 e
example : tests check_9a4dde59e5ff_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十条（节选）　对土地等资源利用效率低、环境保护不达标或者长期发展滞后的开发区，应当按照国家和省有关规定进行整改；
依指定依据办理
-/
def check_5c1378a6bab0_10 : Rule := ⟨.basis, "对土地等资源利用效率低、环境保护不达标或者长期发展滞后的开发区，", "按照国家和省有关规定", "进行整改"⟩
theorem rule_5c1378a6bab0_10 (e : Evidence) :
    review check_5c1378a6bab0_10 e = .complete ↔ fulfilled check_5c1378a6bab0_10 e :=
  complete_iff check_5c1378a6bab0_10 e
example : tests check_5c1378a6bab0_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十八条（节选）　省商务、经济和信息化等部门应当会同统计部门建立健全开发区统计制度，
会同办理
-/
def check_5c1378a6bab0_18 : Rule := ⟨.joint, "省商务、经济和信息化等部门", "会同统计部门", "建立健全开发区统计制度"⟩
theorem rule_5c1378a6bab0_18 (e : Evidence) :
    review check_5c1378a6bab0_18 e = .complete ↔ fulfilled check_5c1378a6bab0_18 e :=
  complete_iff check_5c1378a6bab0_18 e
example : tests check_5c1378a6bab0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十九条（节选）　志愿服务组织应当根据国家和省有关规定建立志愿服务记录制度，
依指定依据办理
-/
def check_9333a2f21fd9_29 : Rule := ⟨.basis, "志愿服务组织", "根据国家和省有关规定", "建立志愿服务记录制度"⟩
theorem rule_9333a2f21fd9_29 (e : Evidence) :
    review check_9333a2f21fd9_29 e = .complete ↔ fulfilled check_9333a2f21fd9_29 e :=
  complete_iff check_9333a2f21fd9_29 e
example : tests check_9333a2f21fd9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二十二条（节选）　教育督导机构应当定期对督学履行职责的情况进行考核，
周期办理
-/
def check_2c00c8acf75e_22 : Rule := ⟨.period, "教育督导机构", "定期", "对督学履行职责的情况进行考核"⟩
theorem rule_2c00c8acf75e_22 (e : Evidence) :
    review check_2c00c8acf75e_22 e = .complete ↔ fulfilled check_2c00c8acf75e_22 e :=
  complete_iff check_2c00c8acf75e_22 e
example : tests check_2c00c8acf75e_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第三十二条（节选）　省地方金融监督管理部门应当会同人民银行、银行保险监管、证券监管等有关机构制定相关政策，
会同办理
-/
def check_8874c67ea657_32 : Rule := ⟨.joint, "省地方金融监督管理部门", "会同人民银行、银行保险监管、证券监管等有关机构", "制定相关政策"⟩
theorem rule_8874c67ea657_32 (e : Evidence) :
    review check_8874c67ea657_32 e = .complete ↔ fulfilled check_8874c67ea657_32 e :=
  complete_iff check_8874c67ea657_32 e
example : tests check_8874c67ea657_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第三十五条（节选）　国有博物馆以及收藏文物的图书馆、档案馆等文物收藏单位，应当按照法律、法规的规定配备专门的库房、专职技术人员和安全设施。
依指定依据办理
-/
def check_50e39c7537f2_35 : Rule := ⟨.basis, "国有博物馆以及收藏文物的图书馆、档案馆等文物收藏单位，", "按照法律、法规的规定", "配备专门的库房、专职技术人员和安全设施"⟩
theorem rule_50e39c7537f2_35 (e : Evidence) :
    review check_50e39c7537f2_35 e = .complete ↔ fulfilled check_50e39c7537f2_35 e :=
  complete_iff check_50e39c7537f2_35 e
example : tests check_50e39c7537f2_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第五十四条（节选）　任何单位或者个人运送、邮寄、携带文物出境，应当如实向海关申报，
如实提供
-/
def check_50e39c7537f2_54 : Rule := ⟨.truthful, "任何单位或者个人运送、邮寄、携带文物出境，", "如实", "向海关申报"⟩
theorem rule_50e39c7537f2_54 (e : Evidence) :
    review check_50e39c7537f2_54 e = .complete ↔ fulfilled check_50e39c7537f2_54 e :=
  complete_iff check_50e39c7537f2_54 e
example : tests check_50e39c7537f2_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第四条（节选）　绍兴市及流域有关县级人民政府应当每年向本级人民代表大会或者其常务委员会报告曹娥江流域水环境状况和环境保护目标完成情况，
逐年办理
-/
def check_cd402b52b1fa_4 : Rule := ⟨.period, "绍兴市及流域有关县级人民政府", "每年", "向本级人民代表大会或者其常务委员会报告曹娥江流域水环境状况和环境保护目标完成情况"⟩
theorem rule_cd402b52b1fa_4 (e : Evidence) :
    review check_cd402b52b1fa_4 e = .complete ↔ fulfilled check_cd402b52b1fa_4 e :=
  complete_iff check_cd402b52b1fa_4 e
example : tests check_cd402b52b1fa_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第二十九条（节选）　对遭受性侵害、性骚扰的未成年人，学校、幼儿园应当及时采取相关保护措施，
及时办理
-/
def check_ccccba7c81f0_29 : Rule := ⟨.time, "对遭受性侵害、性骚扰的未成年人，学校、幼儿园", "及时", "采取相关保护措施"⟩
theorem rule_ccccba7c81f0_29 (e : Evidence) :
    review check_ccccba7c81f0_29 e = .complete ↔ fulfilled check_ccccba7c81f0_29 e :=
  complete_iff check_ccccba7c81f0_29 e
example : tests check_ccccba7c81f0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第四十二条（节选）　网络游戏服务提供者应当按照国家和省有关规定建立健全预防未成年人沉迷网络的游戏规则，
依指定依据办理
-/
def check_ccccba7c81f0_42 : Rule := ⟨.basis, "网络游戏服务提供者", "按照国家和省有关规定", "建立健全预防未成年人沉迷网络的游戏规则"⟩
theorem rule_ccccba7c81f0_42 (e : Evidence) :
    review check_ccccba7c81f0_42 e = .complete ↔ fulfilled check_ccccba7c81f0_42 e :=
  complete_iff check_ccccba7c81f0_42 e
example : tests check_ccccba7c81f0_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第四十三条（节选）　教育、卫生健康、文化广电旅游、网信、新闻出版等部门应当定期开展预防未成年人沉迷网络的宣传教育，
周期办理
-/
def check_ccccba7c81f0_43 : Rule := ⟨.period, "教育、卫生健康、文化广电旅游、网信、新闻出版等部门", "定期", "开展预防未成年人沉迷网络的宣传教育"⟩
theorem rule_ccccba7c81f0_43 (e : Evidence) :
    review check_ccccba7c81f0_43 e = .complete ↔ fulfilled check_ccccba7c81f0_43 e :=
  complete_iff check_ccccba7c81f0_43 e
example : tests check_ccccba7c81f0_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第八条（节选）　村民选举委员会成员名单应当及时公布并报乡、镇村民委员会选举工作指导机构备案。
及时办理
-/
def check_0a37f9b61e1a_8 : Rule := ⟨.time, "村民选举委员会成员名单", "及时", "公布并报乡、镇村民委员会选举工作指导机构备案"⟩
theorem rule_0a37f9b61e1a_8 (e : Evidence) :
    review check_0a37f9b61e1a_8 e = .complete ↔ fulfilled check_0a37f9b61e1a_8 e :=
  complete_iff check_0a37f9b61e1a_8 e
example : tests check_0a37f9b61e1a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第三十四条（节选）　罢免结果应当及时公告并报乡、镇人民政府和县级基层群众自治指导监督部门备案。
及时办理
-/
def check_0a37f9b61e1a_34 : Rule := ⟨.time, "罢免结果", "及时", "公告并报乡、镇人民政府和县级基层群众自治指导监督部门备案"⟩
theorem rule_0a37f9b61e1a_34 (e : Evidence) :
    review check_0a37f9b61e1a_34 e = .complete ↔ fulfilled check_0a37f9b61e1a_34 e :=
  complete_iff check_0a37f9b61e1a_34 e
example : tests check_0a37f9b61e1a_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十四条（节选）　社员（代表）大会决定的事项应当及时向社员公布，
及时办理
-/
def check_edb23f184acc_34 : Rule := ⟨.time, "社员（代表）大会决定的事项", "及时", "向社员公布"⟩
theorem rule_edb23f184acc_34 (e : Evidence) :
    review check_edb23f184acc_34 e = .complete ↔ fulfilled check_edb23f184acc_34 e :=
  complete_iff check_edb23f184acc_34 e
example : tests check_edb23f184acc_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十条（节选）　省、设区的市标准化主管部门应当定期组织有关行政机关、社会团体、企业事业单位和标准化服务机构等，
周期办理
-/
def check_93dc882ded32_10 : Rule := ⟨.period, "省、设区的市标准化主管部门", "定期", "组织有关行政机关、社会团体、企业事业单位和标准化服务机构等"⟩
theorem rule_93dc882ded32_10 (e : Evidence) :
    review check_93dc882ded32_10 e = .complete ↔ fulfilled check_93dc882ded32_10 e :=
  complete_iff check_93dc882ded32_10 e
example : tests check_93dc882ded32_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十五条（节选）　制定具体评价规则应当向社会公开征求意见。
社会公开
-/
def check_93dc882ded32_25 : Rule := ⟨.publicNotice, "制定具体评价规则", "向社会", "公开征求意见"⟩
theorem rule_93dc882ded32_25 (e : Evidence) :
    review check_93dc882ded32_25 e = .complete ↔ fulfilled check_93dc882ded32_25 e :=
  complete_iff check_93dc882ded32_25 e
example : tests check_93dc882ded32_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十条（节选）　档案主管部门应当会同有关部门建立重大战略、重大工程、重大项目、重大活动等的档案工作清单，
会同办理
-/
def check_d499ecdbddb1_20 : Rule := ⟨.joint, "档案主管部门", "会同有关部门", "建立重大战略、重大工程、重大项目、重大活动等的档案工作清单"⟩
theorem rule_d499ecdbddb1_20 (e : Evidence) :
    review check_d499ecdbddb1_20 e = .complete ↔ fulfilled check_d499ecdbddb1_20 e :=
  complete_iff check_d499ecdbddb1_20 e
example : tests check_d499ecdbddb1_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十一条（节选）　国家档案馆应当定期向同级档案主管部门报送本单位档案安全保管、移交接收、开放审核、开发利用、数字档案馆建设等工作情况。
周期办理
-/
def check_d499ecdbddb1_41 : Rule := ⟨.period, "国家档案馆", "定期", "向同级档案主管部门报送本单位档案安全保管、移交接收、开放审核、开发利用、数字档案馆建设等工作情况"⟩
theorem rule_d499ecdbddb1_41 (e : Evidence) :
    review check_d499ecdbddb1_41 e = .complete ↔ fulfilled check_d499ecdbddb1_41 e :=
  complete_iff check_d499ecdbddb1_41 e
example : tests check_d499ecdbddb1_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第四十三条（节选）　档案馆和机关、团体、企业事业单位以及其他组织发现本单位存在档案安全隐患的，应当及时采取补救处理措施，
及时办理
-/
def check_d499ecdbddb1_43 : Rule := ⟨.time, "档案馆和机关、团体、企业事业单位以及其他组织发现本单位存在档案安全隐患的，", "及时", "采取补救处理措施"⟩
theorem rule_d499ecdbddb1_43 (e : Evidence) :
    review check_d499ecdbddb1_43 e = .complete ↔ fulfilled check_d499ecdbddb1_43 e :=
  complete_iff check_d499ecdbddb1_43 e
example : tests check_d499ecdbddb1_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十八条（节选）　批准用火的许可机关应当及时将用火许可情况通报当地的乡和村，
及时办理
-/
def check_d5c92af4539d_18 : Rule := ⟨.time, "批准用火的许可机关", "及时", "将用火许可情况通报当地的乡和村"⟩
theorem rule_d5c92af4539d_18 (e : Evidence) :
    review check_d5c92af4539d_18 e = .complete ↔ fulfilled check_d5c92af4539d_18 e :=
  complete_iff check_d5c92af4539d_18 e
example : tests check_d5c92af4539d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十九条（节选）　林业行政主管部门在监督检查中发现存在森林火灾隐患的，应当及时发出整改通知书，
及时办理
-/
def check_d5c92af4539d_39 : Rule := ⟨.time, "林业行政主管部门在监督检查中发现存在森林火灾隐患的，", "及时", "发出整改通知书"⟩
theorem rule_d5c92af4539d_39 (e : Evidence) :
    review check_d5c92af4539d_39 e = .complete ↔ fulfilled check_d5c92af4539d_39 e :=
  complete_iff check_d5c92af4539d_39 e
example : tests check_d5c92af4539d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十四条（节选）　火化殡仪馆接到通知后应当及时接运遗体，
及时办理
-/
def check_a5d48e7916ba_14 : Rule := ⟨.time, "火化殡仪馆接到通知后", "及时", "接运遗体"⟩
theorem rule_a5d48e7916ba_14 (e : Evidence) :
    review check_a5d48e7916ba_14 e = .complete ↔ fulfilled check_a5d48e7916ba_14 e :=
  complete_iff check_a5d48e7916ba_14 e
example : tests check_a5d48e7916ba_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十条（节选）　设区的市、县（市、区）、乡镇人民政府应当及时制定民生实事项目实施计划并向社会公布。
及时办理
-/
def check_c7aa86c76a68_20 : Rule := ⟨.time, "设区的市、县（市、区）、乡镇人民政府", "及时", "制定民生实事项目实施计划并向社会公布"⟩
theorem rule_c7aa86c76a68_20 (e : Evidence) :
    review check_c7aa86c76a68_20 e = .complete ↔ fulfilled check_c7aa86c76a68_20 e :=
  complete_iff check_c7aa86c76a68_20 e
example : tests check_c7aa86c76a68_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十三条（节选）　民用机场运营人应当及时发布航班计划、航班实时到达和出发时间、配套服务设施指南等公共服务信息。
及时办理
-/
def check_a1ecc1898a52_13 : Rule := ⟨.time, "民用机场运营人", "及时", "发布航班计划、航班实时到达和出发时间、配套服务设施指南等公共服务信息"⟩
theorem rule_a1ecc1898a52_13 (e : Evidence) :
    review check_a1ecc1898a52_13 e = .complete ↔ fulfilled check_a1ecc1898a52_13 e :=
  complete_iff check_a1ecc1898a52_13 e
example : tests check_a1ecc1898a52_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十四条（节选）　因航班延误或者取消造成民用机场旅客、货物滞留或者引发消费争议的，民用机场运营人应当及时协调航空运输企业以及其他相关驻场单位做好安置和服务保障工作。
及时办理
-/
def check_a1ecc1898a52_14 : Rule := ⟨.time, "因航班延误或者取消造成民用机场旅客、货物滞留或者引发消费争议的，民用机场运营人", "及时", "协调航空运输企业以及其他相关驻场单位做好安置和服务保障工作"⟩
theorem rule_a1ecc1898a52_14 (e : Evidence) :
    review check_a1ecc1898a52_14 e = .complete ↔ fulfilled check_a1ecc1898a52_14 e :=
  complete_iff check_a1ecc1898a52_14 e
example : tests check_a1ecc1898a52_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十五条（节选）　民用航空管理部门和民用机场所在地设区的市、县（市、区）人民政府，应当按照国家规定制定民用机场突发事件应急预案，
依指定依据办理
-/
def check_a1ecc1898a52_15 : Rule := ⟨.basis, "民用航空管理部门和民用机场所在地设区的市、县（市、区）人民政府，", "按照国家规定", "制定民用机场突发事件应急预案"⟩
theorem rule_a1ecc1898a52_15 (e : Evidence) :
    review check_a1ecc1898a52_15 e = .complete ↔ fulfilled check_a1ecc1898a52_15 e :=
  complete_iff check_a1ecc1898a52_15 e
example : tests check_a1ecc1898a52_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十二条（节选）　县级以上人民政府审批民用机场电磁环境保护区域内可能影响机场电磁环境的建设项目，应当书面征求民用航空管理部门和无线电管理机构意见。
书面方式
-/
def check_a1ecc1898a52_22 : Rule := ⟨.written, "县级以上人民政府审批民用机场电磁环境保护区域内可能影响机场电磁环境的建设项目，", "书面", "征求民用航空管理部门和无线电管理机构意见"⟩
theorem rule_a1ecc1898a52_22 (e : Evidence) :
    review check_a1ecc1898a52_22 e = .complete ↔ fulfilled check_a1ecc1898a52_22 e :=
  complete_iff check_a1ecc1898a52_22 e
example : tests check_a1ecc1898a52_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十七条（节选）　行政机关、司法机关应当及时依法受理民营企业内部人员利用职务上的便利侵犯企业合法权益等案件，
及时办理
-/
def check_e1daa62f07b2_37 : Rule := ⟨.time, "行政机关、司法机关", "及时", "依法受理民营企业内部人员利用职务上的便利侵犯企业合法权益等案件"⟩
theorem rule_e1daa62f07b2_37 (e : Evidence) :
    review check_e1daa62f07b2_37 e = .complete ↔ fulfilled check_e1daa62f07b2_37 e :=
  complete_iff check_e1daa62f07b2_37 e
example : tests check_e1daa62f07b2_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十条（节选）　涉企政策制定机关应当定期评估政策执行情况及实施效果，
周期办理
-/
def check_e1daa62f07b2_40 : Rule := ⟨.period, "涉企政策制定机关", "定期", "评估政策执行情况及实施效果"⟩
theorem rule_e1daa62f07b2_40 (e : Evidence) :
    review check_e1daa62f07b2_40 e = .complete ↔ fulfilled check_e1daa62f07b2_40 e :=
  complete_iff check_e1daa62f07b2_40 e
example : tests check_e1daa62f07b2_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十七条（节选）　因重点工程建设和实施城市规划，确需迁移气象台站的，应当按照国家规定报经省级以上气象主管机构批准，
依指定依据办理
-/
def check_7934e130489a_27 : Rule := ⟨.basis, "因重点工程建设和实施城市规划，确需迁移气象台站的，", "按照国家规定", "报经省级以上气象主管机构批准"⟩
theorem rule_7934e130489a_27 (e : Evidence) :
    review check_7934e130489a_27 e = .complete ↔ fulfilled check_7934e130489a_27 e :=
  complete_iff check_7934e130489a_27 e
example : tests check_7934e130489a_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十七条（节选）　气象灾害预警信号发布后，大型群众性活动的承办者、场所管理者应当立即按照活动安全工作方案，
立即办理
-/
def check_97c2d006f5e4_27 : Rule := ⟨.time, "气象灾害预警信号发布后，大型群众性活动的承办者、场所管理者", "立即", "按照活动安全工作方案"⟩
theorem rule_97c2d006f5e4_27 (e : Evidence) :
    review check_97c2d006f5e4_27 e = .complete ↔ fulfilled check_97c2d006f5e4_27 e :=
  complete_iff check_97c2d006f5e4_27 e
example : tests check_97c2d006f5e4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十四条（节选）　受洪水、台风、寒潮、风暴潮等灾害性天气影响期间，船舶应当及时采取安全防范措施；
及时办理
-/
def check_b99909327e05_24 : Rule := ⟨.time, "受洪水、台风、寒潮、风暴潮等灾害性天气影响期间，船舶", "及时", "采取安全防范措施"⟩
theorem rule_b99909327e05_24 (e : Evidence) :
    review check_b99909327e05_24 e = .complete ↔ fulfilled check_b99909327e05_24 e :=
  complete_iff check_b99909327e05_24 e
example : tests check_b99909327e05_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第三十九条（节选）　水上搜救机构接到求救信号或者水上险情报告后，应当立即核实情况，
立即办理
-/
def check_b99909327e05_39 : Rule := ⟨.time, "水上搜救机构接到求救信号或者水上险情报告后，", "立即", "核实情况"⟩
theorem rule_b99909327e05_39 (e : Evidence) :
    review check_b99909327e05_39 e = .complete ↔ fulfilled check_b99909327e05_39 e :=
  complete_iff check_b99909327e05_39 e
example : tests check_b99909327e05_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第七条（节选）　水利工程建设项目的初步设计文件和施工图设计文件，应当按照国家和省的有关规定进行审查。
依指定依据办理
-/
def check_5235ea733c1f_7 : Rule := ⟨.basis, "水利工程建设项目的初步设计文件和施工图设计文件，", "按照国家和省的有关规定", "进行审查"⟩
theorem rule_5235ea733c1f_7 (e : Evidence) :
    review check_5235ea733c1f_7 e = .complete ↔ fulfilled check_5235ea733c1f_7 e :=
  complete_iff check_5235ea733c1f_7 e
example : tests check_5235ea733c1f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第二十九条（节选）　向环境或者向城镇污水处理设施排放水污染物的企业事业单位和其他生产经营者（以下统称排污单位），应当按照国家和省有关规定设置规范化排污口。
依指定依据办理
-/
def check_f995474ca4e9_29 : Rule := ⟨.basis, "向环境或者向城镇污水处理设施排放水污染物的企业事业单位和其他生产经营者（以下统称排污单位），", "按照国家和省有关规定", "设置规范化排污口"⟩
theorem rule_f995474ca4e9_29 (e : Evidence) :
    review check_f995474ca4e9_29 e = .complete ↔ fulfilled check_f995474ca4e9_29 e :=
  complete_iff check_f995474ca4e9_29 e
example : tests check_f995474ca4e9_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十条（节选）　编制国民经济和社会发展规划、国土空间规划以及布局重大建设项目，应当按照国家规定对规划布局与水资源承载能力适应性、规划用水的合理性以及水资源保障的可行性进行科学论证，
依指定依据办理
-/
def check_9a4be0f5e2d3_10 : Rule := ⟨.basis, "编制国民经济和社会发展规划、国土空间规划以及布局重大建设项目，", "按照国家规定", "对规划布局与水资源承载能力适应性、规划用水的合理性以及水资源保障的可行性进行科学论证"⟩
theorem rule_9a4be0f5e2d3_10 (e : Evidence) :
    review check_9a4be0f5e2d3_10 e = .complete ↔ fulfilled check_9a4be0f5e2d3_10 e :=
  complete_iff check_9a4be0f5e2d3_10 e
example : tests check_9a4be0f5e2d3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十三条（节选）　下级总河长应当每年向上一级总河长述职；
逐年办理
-/
def check_f25a06d57161_13 : Rule := ⟨.period, "下级总河长", "每年", "向上一级总河长述职"⟩
theorem rule_f25a06d57161_13 (e : Evidence) :
    review check_f25a06d57161_13 e = .complete ↔ fulfilled check_f25a06d57161_13 e :=
  complete_iff check_f25a06d57161_13 e
example : tests check_f25a06d57161_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第五条（节选）　公安边防部门应当定期开展边防治安管理宣传活动，
周期办理
-/
def check_2a1744aeb26f_5 : Rule := ⟨.period, "公安边防部门", "定期", "开展边防治安管理宣传活动"⟩
theorem rule_2a1744aeb26f_5 (e : Evidence) :
    review check_2a1744aeb26f_5 e = .complete ↔ fulfilled check_2a1744aeb26f_5 e :=
  complete_iff check_2a1744aeb26f_5 e
example : tests check_2a1744aeb26f_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第二十条（节选）　省经济和信息化、海洋经济、科学技术、市场监督管理等部门应当按照国家有关规定建立健全海洋新材料性能评价、检验检测等规范体系，
依指定依据办理
-/
def check_b83d6c81f783_20 : Rule := ⟨.basis, "省经济和信息化、海洋经济、科学技术、市场监督管理等部门", "按照国家有关规定", "建立健全海洋新材料性能评价、检验检测等规范体系"⟩
theorem rule_b83d6c81f783_20 (e : Evidence) :
    review check_b83d6c81f783_20 e = .complete ↔ fulfilled check_b83d6c81f783_20 e :=
  complete_iff check_b83d6c81f783_20 e
example : tests check_b83d6c81f783_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第二十三条（节选）　省和沿海设区的市、县（市、区）人民政府应当按照国家和省有关规定加强海洋经济发展示范区建设，
依指定依据办理
-/
def check_b83d6c81f783_23 : Rule := ⟨.basis, "省和沿海设区的市、县（市、区）人民政府", "按照国家和省有关规定", "加强海洋经济发展示范区建设"⟩
theorem rule_b83d6c81f783_23 (e : Evidence) :
    review check_b83d6c81f783_23 e = .complete ↔ fulfilled check_b83d6c81f783_23 e :=
  complete_iff check_b83d6c81f783_23 e
example : tests check_b83d6c81f783_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十七条（节选）　建设单位在海洋水产种质资源保护区内开展工程建设，应当按照国家规定编制建设项目对海洋水产种质资源保护区的影响专题论证报告，
依指定依据办理
-/
def check_b83d6c81f783_47 : Rule := ⟨.basis, "建设单位在海洋水产种质资源保护区内开展工程建设，", "按照国家规定", "编制建设项目对海洋水产种质资源保护区的影响专题论证报告"⟩
theorem rule_b83d6c81f783_47 (e : Evidence) :
    review check_b83d6c81f783_47 e = .complete ↔ fulfilled check_b83d6c81f783_47 e :=
  complete_iff check_b83d6c81f783_47 e
example : tests check_b83d6c81f783_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十一条（节选）　消防救援机构发现公共消防设施不能正常使用的，应当及时通知有关部门和管理单位采取措施，
及时办理
-/
def check_3c86310b273e_21 : Rule := ⟨.time, "消防救援机构发现公共消防设施不能正常使用的，", "及时", "通知有关部门和管理单位采取措施"⟩
theorem rule_3c86310b273e_21 (e : Evidence) :
    review check_3c86310b273e_21 e = .complete ↔ fulfilled check_3c86310b273e_21 e :=
  complete_iff check_3c86310b273e_21 e
example : tests check_3c86310b273e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十五条（节选）　供电企业应当定期对供电设施、电气线路进行检测，
周期办理
-/
def check_3c86310b273e_35 : Rule := ⟨.period, "供电企业", "定期", "对供电设施、电气线路进行检测"⟩
theorem rule_3c86310b273e_35 (e : Evidence) :
    review check_3c86310b273e_35 e = .complete ↔ fulfilled check_3c86310b273e_35 e :=
  complete_iff check_3c86310b273e_35 e
example : tests check_3c86310b273e_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十九条（节选）　志愿消防队应当定期组织开展消防技能训练，
周期办理
-/
def check_3c86310b273e_49 : Rule := ⟨.period, "志愿消防队", "定期", "组织开展消防技能训练"⟩
theorem rule_3c86310b273e_49 (e : Evidence) :
    review check_3c86310b273e_49 e = .complete ↔ fulfilled check_3c86310b273e_49 e :=
  complete_iff check_3c86310b273e_49 e
example : tests check_3c86310b273e_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第五十一条（节选）　任何单位发生火灾，必须立即疏散人员并组织力量扑救，
立即办理
-/
def check_3c86310b273e_51 : Rule := ⟨.time, "任何单位发生火灾，", "立即", "疏散人员并组织力量扑救"⟩
theorem rule_3c86310b273e_51 (e : Evidence) :
    review check_3c86310b273e_51 e = .complete ↔ fulfilled check_3c86310b273e_51 e :=
  complete_iff check_3c86310b273e_51 e
example : tests check_3c86310b273e_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十八条（节选）　船舶进出渔港，应当按照有关规定向渔政渔港监督管理机构报告，
依指定依据办理
-/
def check_2b02537c1054_18 : Rule := ⟨.basis, "船舶进出渔港，", "按照有关规定", "向渔政渔港监督管理机构报告"⟩
theorem rule_2b02537c1054_18 (e : Evidence) :
    review check_2b02537c1054_18 e = .complete ↔ fulfilled check_2b02537c1054_18 e :=
  complete_iff check_2b02537c1054_18 e
example : tests check_2b02537c1054_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第三十六条（节选）　公共机构应当按照国家规定采取节能措施，
依指定依据办理
-/
def check_6b589c75caf0_36 : Rule := ⟨.basis, "公共机构", "按照国家规定", "采取节能措施"⟩
theorem rule_6b589c75caf0_36 (e : Evidence) :
    review check_6b589c75caf0_36 e = .complete ↔ fulfilled check_6b589c75caf0_36 e :=
  complete_iff check_6b589c75caf0_36 e
example : tests check_6b589c75caf0_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第二十五条（节选）　遇有旅客滞留、货物积压而阻塞港口的情况，港口经营人应当立即采取疏散措施，
立即办理
-/
def check_8c2858cb0fb8_25 : Rule := ⟨.time, "遇有旅客滞留、货物积压而阻塞港口的情况，港口经营人", "立即", "采取疏散措施"⟩
theorem rule_8c2858cb0fb8_25 (e : Evidence) :
    review check_8c2858cb0fb8_25 e = .complete ↔ fulfilled check_8c2858cb0fb8_25 e :=
  complete_iff check_8c2858cb0fb8_25 e
example : tests check_8c2858cb0fb8_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十二条（节选）　物业服务人应当定期听取业主和非业主使用人的意见和建议，
周期办理
-/
def check_5c9164b4ade8_32 : Rule := ⟨.period, "物业服务人", "定期", "听取业主和非业主使用人的意见和建议"⟩
theorem rule_5c9164b4ade8_32 (e : Evidence) :
    review check_5c9164b4ade8_32 e = .complete ↔ fulfilled check_5c9164b4ade8_32 e :=
  complete_iff check_5c9164b4ade8_32 e
example : tests check_5c9164b4ade8_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第十六条（节选）　省、设区的市人民政府及其有关部门对其组织编制的综合性规划和专项规划，应当依照生态环境法律、行政法规的规定进行生态环境影响评价。
依指定依据办理
-/
def check_2f965052cd82_16 : Rule := ⟨.basis, "省、设区的市人民政府及其有关部门对其组织编制的综合性规划和专项规划，", "依照生态环境法律、行政法规的规定", "进行生态环境影响评价"⟩
theorem rule_2f965052cd82_16 (e : Evidence) :
    review check_2f965052cd82_16 e = .complete ↔ fulfilled check_2f965052cd82_16 e :=
  complete_iff check_2f965052cd82_16 e
example : tests check_2f965052cd82_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
