import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第十条（节选）　省和片区所在地设区的市人民政府有关部门，应当支持自贸试验区片区管理机构的工作，
支持职责核对
-/
def check_4568229a5cfb_10 : Rule := ⟨"省和片区所在地设区的市人民政府有关部门，", .assistance, "支持", "自贸试验区片区管理机构的工作"⟩
theorem rule_4568229a5cfb_10 (e : Evidence) :
    review check_4568229a5cfb_10 e = .met ↔ fulfilled check_4568229a5cfb_10 e :=
  met_iff check_4568229a5cfb_10 e
example : tests check_4568229a5cfb_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第二十四条（节选）　片区所在地设区的市人民政府应当配合海关等部门加快自贸试验区内通关一体化改革，
配合职责核对
-/
def check_4568229a5cfb_24 : Rule := ⟨"片区所在地设区的市人民政府", .assistance, "配合", "海关等部门加快自贸试验区内通关一体化改革"⟩
theorem rule_4568229a5cfb_24 (e : Evidence) :
    review check_4568229a5cfb_24 e = .met ↔ fulfilled check_4568229a5cfb_24 e :=
  met_iff check_4568229a5cfb_24 e
example : tests check_4568229a5cfb_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第六条（节选）　省人民政府、泰安市人民政府和东平县人民政府编制本级国土空间规划时，应当统筹考虑东平湖蓄滞洪功能、蓄水调水功能以及生态保护和高质量发展需要，
统筹职责核对
-/
def check_600ca6f4045e_6 : Rule := ⟨"省人民政府、泰安市人民政府和东平县人民政府编制本级国土空间规划时，", .coordination, "统筹", "考虑东平湖蓄滞洪功能、蓄水调水功能以及生态保护和高质量发展需要"⟩
theorem rule_600ca6f4045e_6 (e : Evidence) :
    review check_600ca6f4045e_6 e = .met ↔ fulfilled check_600ca6f4045e_6 e :=
  met_iff check_600ca6f4045e_6 e
example : tests check_600ca6f4045e_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第二十七条（节选）　省、设区的市人民政府设立的创业投资引导基金，应当引导创业投资机构、投资基金，
引导职责核对
-/
def check_6e5a65df1ffb_27 : Rule := ⟨"省、设区的市人民政府设立的创业投资引导基金，", .promotion, "引导", "创业投资机构、投资基金"⟩
theorem rule_6e5a65df1ffb_27 (e : Evidence) :
    review check_6e5a65df1ffb_27 e = .met ↔ fulfilled check_6e5a65df1ffb_27 e :=
  met_iff check_6e5a65df1ffb_27 e
example : tests check_6e5a65df1ffb_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省乡镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d56328b0929
原文节选
第十条（节选）　县（市、区）人民政府应当统筹安排本行政区域内城乡产业发展，
统筹职责核对
-/
def check_4b1bbe0b176b_10 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹", "安排本行政区域内城乡产业发展"⟩
theorem rule_4b1bbe0b176b_10 (e : Evidence) :
    review check_4b1bbe0b176b_10 e = .met ↔ fulfilled check_4b1bbe0b176b_10 e :=
  met_iff check_4b1bbe0b176b_10 e
example : tests check_4b1bbe0b176b_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第六条（节选）　县级以上人民政府应当组织有关部门建立人才资源统计制度，
组织职责核对
-/
def check_1322f8e03c76_6 : Rule := ⟨"县级以上人民政府", .coordination, "组织", "有关部门建立人才资源统计制度"⟩
theorem rule_1322f8e03c76_6 (e : Evidence) :
    review check_1322f8e03c76_6 e = .met ↔ fulfilled check_1322f8e03c76_6 e :=
  met_iff check_1322f8e03c76_6 e
example : tests check_1322f8e03c76_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十五条（节选）　省人民代表大会常务委员会讨论、决定重大事项时，应当加强合法性审查，
加强工作力度核对
-/
def check_015d39ae1895_15 : Rule := ⟨"省人民代表大会常务委员会讨论、决定重大事项时，", .strengthen, "加强", "合法性审查"⟩
theorem rule_015d39ae1895_15 (e : Evidence) :
    review check_015d39ae1895_15 e = .met ↔ fulfilled check_015d39ae1895_15 e :=
  met_iff check_015d39ae1895_15 e
example : tests check_015d39ae1895_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第八条（节选）　各级人民政府和有关部门以及新闻媒体应当加强优化营商环境的法律、法规、政策措施和先进典型的宣传，
加强工作力度核对
-/
def check_6c39065599ce_8 : Rule := ⟨"各级人民政府和有关部门以及新闻媒体", .strengthen, "加强", "优化营商环境的法律、法规、政策措施和先进典型的宣传"⟩
theorem rule_6c39065599ce_8 (e : Evidence) :
    review check_6c39065599ce_8 e = .met ↔ fulfilled check_6c39065599ce_8 e :=
  met_iff check_6c39065599ce_8 e
example : tests check_6c39065599ce_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十五条（节选）　发生突发事件，相关县级以上人民政府应当统筹推进突发事件应对和经济社会发展工作，
统筹推进职责核对
-/
def check_6c39065599ce_55 : Rule := ⟨"发生突发事件，相关县级以上人民政府", .combined, "统筹推进", "突发事件应对和经济社会发展工作"⟩
theorem rule_6c39065599ce_55 (e : Evidence) :
    review check_6c39065599ce_55 e = .met ↔ fulfilled check_6c39065599ce_55 e :=
  met_iff check_6c39065599ce_55 e
example : tests check_6c39065599ce_55 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第八条（节选）　党校（行政学院）、党史史志工作机构、社会科学研究机构、高等学校以及沂蒙精神研究会等学术性社会团体和其他研究力量，应当加强对沂蒙精神文化根基、发展脉络、基本内涵和当代价值的研究阐发，
加强工作力度核对
-/
def check_6418edba96e6_8 : Rule := ⟨"党校（行政学院）、党史史志工作机构、社会科学研究机构、高等学校以及沂蒙精神研究会等学术性社会团体和其他研究力量，", .strengthen, "加强", "对沂蒙精神文化根基、发展脉络、基本内涵和当代价值的研究阐发"⟩
theorem rule_6418edba96e6_8 (e : Evidence) :
    review check_6418edba96e6_8 e = .met ↔ fulfilled check_6418edba96e6_8 e :=
  met_iff check_6418edba96e6_8 e
example : tests check_6418edba96e6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省传承弘扬沂蒙精神条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197871b10bd2624
原文节选
第九条（节选）　县级以上有关部门和博物馆、档案馆、纪念馆、展览馆等单位，应当加大对沂蒙精神相关文献档案史料、口述资料、代表性人物事迹和实物的搜集、整理、挖掘力度，
加强工作力度核对
-/
def check_6418edba96e6_9 : Rule := ⟨"县级以上有关部门和博物馆、档案馆、纪念馆、展览馆等单位，", .strengthen, "加大", "对沂蒙精神相关文献档案史料、口述资料、代表性人物事迹和实物的搜集、整理、挖掘力度"⟩
theorem rule_6418edba96e6_9 (e : Evidence) :
    review check_6418edba96e6_9 e = .met ↔ fulfilled check_6418edba96e6_9 e :=
  met_iff check_6418edba96e6_9 e
example : tests check_6418edba96e6_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第十四条（节选）　工会应当组织开展职工体育活动，
组织开展职责核对
-/
def check_3c17d88d1e05_14 : Rule := ⟨"工会", .combined, "组织开展", "职工体育活动"⟩
theorem rule_3c17d88d1e05_14 (e : Evidence) :
    review check_3c17d88d1e05_14 e = .met ↔ fulfilled check_3c17d88d1e05_14 e :=
  met_iff check_3c17d88d1e05_14 e
example : tests check_3c17d88d1e05_14 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五十七条（节选）　老年人患病住院期间，子女所在单位应当支持其护理照料老年人，
支持职责核对
-/
def check_04240c5e77a3_57 : Rule := ⟨"老年人患病住院期间，子女所在单位", .assistance, "支持", "其护理照料老年人"⟩
theorem rule_04240c5e77a3_57 (e : Evidence) :
    review check_04240c5e77a3_57 e = .met ↔ fulfilled check_04240c5e77a3_57 e :=
  met_iff check_04240c5e77a3_57 e
example : tests check_04240c5e77a3_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第十二条（节选）　在纪念地保护范围内，有关部门应当加强对环境风貌和植被的保护，
加强工作力度核对
-/
def check_7effc0f8ff6e_12 : Rule := ⟨"在纪念地保护范围内，有关部门", .strengthen, "加强", "对环境风貌和植被的保护"⟩
theorem rule_7effc0f8ff6e_12 (e : Evidence) :
    review check_7effc0f8ff6e_12 e = .met ↔ fulfilled check_7effc0f8ff6e_12 e :=
  met_iff check_7effc0f8ff6e_12 e
example : tests check_7effc0f8ff6e_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十九条（节选）　南水北调工程受水区以及相关区域县级以上人民政府环境保护部门，应当加强南水北调水污染防治工作的统一监督管理，
加强工作力度核对
-/
def check_fc34e37477a7_39 : Rule := ⟨"南水北调工程受水区以及相关区域县级以上人民政府环境保护部门，", .strengthen, "加强", "南水北调水污染防治工作的统一监督管理"⟩
theorem rule_fc34e37477a7_39 (e : Evidence) :
    review check_fc34e37477a7_39 e = .met ↔ fulfilled check_fc34e37477a7_39 e :=
  met_iff check_fc34e37477a7_39 e
example : tests check_fc34e37477a7_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十八条（节选）　有关部门在拟订征收补偿方案时应当征求台湾同胞投资者的意见。
征求职责核对
-/
def check_78a160f67446_18 : Rule := ⟨"有关部门在拟订征收补偿方案时", .procedure, "征求", "台湾同胞投资者的意见"⟩
theorem rule_78a160f67446_18 (e : Evidence) :
    review check_78a160f67446_18 e = .met ↔ fulfilled check_78a160f67446_18 e :=
  met_iff check_78a160f67446_18 e
example : tests check_78a160f67446_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第六条（节选）　有关单位应当支持司法行政部门和司法鉴定协会做好司法鉴定管理工作。
支持职责核对
-/
def check_980f8451f170_6 : Rule := ⟨"有关单位", .assistance, "支持", "司法行政部门和司法鉴定协会做好司法鉴定管理工作"⟩
theorem rule_980f8451f170_6 (e : Evidence) :
    review check_980f8451f170_6 e = .met ↔ fulfilled check_980f8451f170_6 e :=
  met_iff check_980f8451f170_6 e
example : tests check_980f8451f170_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第八条（节选）　各级人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强土壤保护和土壤污染防治的宣传教育，
加强工作力度核对
-/
def check_3bab600ae07f_8 : Rule := ⟨"各级人民政府及其有关部门、基层群众性自治组织和新闻媒体", .strengthen, "加强", "土壤保护和土壤污染防治的宣传教育"⟩
theorem rule_3bab600ae07f_8 (e : Evidence) :
    review check_3bab600ae07f_8 e = .met ↔ fulfilled check_3bab600ae07f_8 e :=
  met_iff check_3bab600ae07f_8 e
example : tests check_3bab600ae07f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0a3ad8d73c99_24 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0a3ad8d73c99_24 (e : Evidence) :
    review check_0a3ad8d73c99_24 e = .met ↔ fulfilled check_0a3ad8d73c99_24 e :=
  met_iff check_0a3ad8d73c99_24 e
example : tests check_0a3ad8d73c99_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第四十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0a3ad8d73c99_41 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0a3ad8d73c99_41 (e : Evidence) :
    review check_0a3ad8d73c99_41 e = .met ↔ fulfilled check_0a3ad8d73c99_41 e :=
  met_iff check_0a3ad8d73c99_41 e
example : tests check_0a3ad8d73c99_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当加强金融法律、法规以及有关知识的宣传和舆论监督，
加强工作力度核对
-/
def check_071ecaa0feff_7 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "金融法律、法规以及有关知识的宣传和舆论监督"⟩
theorem rule_071ecaa0feff_7 (e : Evidence) :
    review check_071ecaa0feff_7 e = .met ↔ fulfilled check_071ecaa0feff_7 e :=
  met_iff check_071ecaa0feff_7 e
example : tests check_071ecaa0feff_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十七条（节选）　对跨行政区域、跨部门、跨行业，涉及人数众多、社会影响较大的纠纷，负有纠纷化解职责的国家机关和社会组织应当加强协调配合，
加强工作力度核对
-/
def check_9c7edd3960be_17 : Rule := ⟨"对跨行政区域、跨部门、跨行业，涉及人数众多、社会影响较大的纠纷，负有纠纷化解职责的国家机关和社会组织", .strengthen, "加强", "协调配合"⟩
theorem rule_9c7edd3960be_17 (e : Evidence) :
    review check_9c7edd3960be_17 e = .met ↔ fulfilled check_9c7edd3960be_17 e :=
  met_iff check_9c7edd3960be_17 e
example : tests check_9c7edd3960be_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第四十八条（节选）　县级以上人民政府有关部门和新闻媒体应当加强大数据法律、法规以及相关知识的宣传教育，
加强工作力度核对
-/
def check_039a7bf182e0_48 : Rule := ⟨"县级以上人民政府有关部门和新闻媒体", .strengthen, "加强", "大数据法律、法规以及相关知识的宣传教育"⟩
theorem rule_039a7bf182e0_48 (e : Evidence) :
    review check_039a7bf182e0_48 e = .met ↔ fulfilled check_039a7bf182e0_48 e :=
  met_iff check_039a7bf182e0_48 e
example : tests check_039a7bf182e0_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第十九条（节选）　在大气污染防治重点区域和重污染天气集中出现的采暖季节，县级以上人民政府应当组织推行错峰生产制度。
组织职责核对
-/
def check_3a96df763123_19 : Rule := ⟨"在大气污染防治重点区域和重污染天气集中出现的采暖季节，县级以上人民政府", .coordination, "组织", "推行错峰生产制度"⟩
theorem rule_3a96df763123_19 (e : Evidence) :
    review check_3a96df763123_19 e = .met ↔ fulfilled check_3a96df763123_19 e :=
  met_iff check_3a96df763123_19 e
example : tests check_3a96df763123_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第八条（节选）　各级人民政府和有关部门以及广播、电视、报刊、网络等媒体，应当加强男女平等基本国策和妇女权益保障相关法律法规的公益宣传和教育引导，
加强工作力度核对
-/
def check_4a21d4f72ac0_8 : Rule := ⟨"各级人民政府和有关部门以及广播、电视、报刊、网络等媒体，", .strengthen, "加强", "男女平等基本国策和妇女权益保障相关法律法规的公益宣传和教育引导"⟩
theorem rule_4a21d4f72ac0_8 (e : Evidence) :
    review check_4a21d4f72ac0_8 e = .met ↔ fulfilled check_4a21d4f72ac0_8 e :=
  met_iff check_4a21d4f72ac0_8 e
example : tests check_4a21d4f72ac0_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十一条（节选）　平台企业在制定平台进入退出、订单分配、抽成报酬、工作时间、奖惩等直接涉及劳动者权益的制度规则和平台算法时，应当听取妇女组织和女性劳动者意见建议，
听取职责核对
-/
def check_4a21d4f72ac0_41 : Rule := ⟨"平台企业在制定平台进入退出、订单分配、抽成报酬、工作时间、奖惩等直接涉及劳动者权益的制度规则和平台算法时，", .procedure, "听取", "妇女组织和女性劳动者意见建议"⟩
theorem rule_4a21d4f72ac0_41 (e : Evidence) :
    review check_4a21d4f72ac0_41 e = .met ↔ fulfilled check_4a21d4f72ac0_41 e :=
  met_iff check_4a21d4f72ac0_41 e
example : tests check_4a21d4f72ac0_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十一条（节选）　幼儿园应当加强财务管理，
加强工作力度核对
-/
def check_1aa457435d95_31 : Rule := ⟨"幼儿园", .strengthen, "加强", "财务管理"⟩
theorem rule_1aa457435d95_31 (e : Evidence) :
    review check_1aa457435d95_31 e = .met ↔ fulfilled check_1aa457435d95_31 e :=
  met_iff check_1aa457435d95_31 e
example : tests check_1aa457435d95_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第四条（节选）　全社会应当支持学校安全工作，
支持职责核对
-/
def check_a9a199b748f7_4 : Rule := ⟨"全社会", .assistance, "支持", "学校安全工作"⟩
theorem rule_a9a199b748f7_4 (e : Evidence) :
    review check_a9a199b748f7_4 e = .met ↔ fulfilled check_a9a199b748f7_4 e :=
  met_iff check_a9a199b748f7_4 e
example : tests check_a9a199b748f7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等团体和其他社会组织应当协助做好学校安全工作。
协助职责核对
-/
def check_a9a199b748f7_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等团体和其他社会组织", .assistance, "协助", "做好学校安全工作"⟩
theorem rule_a9a199b748f7_7 (e : Evidence) :
    review check_a9a199b748f7_7 e = .met ↔ fulfilled check_a9a199b748f7_7 e :=
  met_iff check_a9a199b748f7_7 e
example : tests check_a9a199b748f7_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十三条（节选）　1954年1月1日以后出生的国家机关工作人员，教师、播音员、节目主持人、影视话剧演员、讲解员、话务员、导游和公共服务行业人员以及其他以普通话为工作语言（服务用语）的相关人员，应当参加普通话水平测试，
参加职责核对
-/
def check_2bb3173de388_13 : Rule := ⟨"1954年1月1日以后出生的国家机关工作人员，教师、播音员、节目主持人、影视话剧演员、讲解员、话务员、导游和公共服务行业人员以及其他以普通话为工作语言（服务用语）的相关人员，", .procedure, "参加", "普通话水平测试"⟩
theorem rule_2bb3173de388_13 (e : Evidence) :
    review check_2bb3173de388_13 e = .met ↔ fulfilled check_2bb3173de388_13 e :=
  met_iff check_2bb3173de388_13 e
example : tests check_2bb3173de388_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十三条（节选）　县级以上人民政府土地行政主管部门，应当会同有关部门进行土地调查，
会同职责核对
-/
def check_feb9c044a4c4_13 : Rule := ⟨"县级以上人民政府土地行政主管部门，", .coordination, "会同有关部门", "进行土地调查"⟩
theorem rule_feb9c044a4c4_13 (e : Evidence) :
    review check_feb9c044a4c4_13 e = .met ↔ fulfilled check_feb9c044a4c4_13 e :=
  met_iff check_feb9c044a4c4_13 e
example : tests check_feb9c044a4c4_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十三条（节选）　各级人民政府应当加大对土地开发、整理、复垦的投入，
加强工作力度核对
-/
def check_feb9c044a4c4_23 : Rule := ⟨"各级人民政府", .strengthen, "加大", "对土地开发、整理、复垦的投入"⟩
theorem rule_feb9c044a4c4_23 (e : Evidence) :
    review check_feb9c044a4c4_23 e = .met ↔ fulfilled check_feb9c044a4c4_23 e :=
  met_iff check_feb9c044a4c4_23 e
example : tests check_feb9c044a4c4_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十三条（节选）　地方各级总工会应当推动平台企业、平台用工合作企业，
推动职责核对
-/
def check_b99f33e7e036_13 : Rule := ⟨"地方各级总工会", .promotion, "推动", "平台企业、平台用工合作企业"⟩
theorem rule_b99f33e7e036_13 (e : Evidence) :
    review check_b99f33e7e036_13 e = .met ↔ fulfilled check_b99f33e7e036_13 e :=
  met_iff check_b99f33e7e036_13 e
example : tests check_b99f33e7e036_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十三条（节选）　工会应当加强信息化、数字化建设，
加强工作力度核对
-/
def check_b99f33e7e036_33 : Rule := ⟨"工会", .strengthen, "加强", "信息化、数字化建设"⟩
theorem rule_b99f33e7e036_33 (e : Evidence) :
    review check_b99f33e7e036_33 e = .met ↔ fulfilled check_b99f33e7e036_33 e :=
  met_iff check_b99f33e7e036_33 e
example : tests check_b99f33e7e036_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十五条（节选）　建设单位在建设工程施工前，应当组织建设工程勘察、设计企业向施工企业和监理企业说明建设工程勘察、设计意图，
组织职责核对
-/
def check_a1f0a083c243_45 : Rule := ⟨"建设单位在建设工程施工前，", .coordination, "组织", "建设工程勘察、设计企业向施工企业和监理企业说明建设工程勘察、设计意图"⟩
theorem rule_a1f0a083c243_45 (e : Evidence) :
    review check_a1f0a083c243_45 e = .met ↔ fulfilled check_a1f0a083c243_45 e :=
  met_iff check_a1f0a083c243_45 e
example : tests check_a1f0a083c243_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第二十五条（节选）　开发区应当加强环境风险防控体系建设，
加强工作力度核对
-/
def check_18d6218f977b_25 : Rule := ⟨"开发区", .strengthen, "加强", "环境风险防控体系建设"⟩
theorem rule_18d6218f977b_25 (e : Evidence) :
    review check_18d6218f977b_25 e = .met ↔ fulfilled check_18d6218f977b_25 e :=
  met_iff check_18d6218f977b_25 e
example : tests check_18d6218f977b_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第二十条（节选）　省人民政府科学技术、工业和信息化等部门应当推进数字技术概念验证中心和中试基地建设，
推进职责核对
-/
def check_81e5af9cff7a_20 : Rule := ⟨"省人民政府科学技术、工业和信息化等部门", .promotion, "推进", "数字技术概念验证中心和中试基地建设"⟩
theorem rule_81e5af9cff7a_20 (e : Evidence) :
    review check_81e5af9cff7a_20 e = .met ↔ fulfilled check_81e5af9cff7a_20 e :=
  met_iff check_81e5af9cff7a_20 e
example : tests check_81e5af9cff7a_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十二条（节选）　县级以上人民政府发展改革、工业和信息化、数据管理等部门和网信部门，应当支持开发数字智能和绿色低碳融合的新技术、新产品和解决方案，
支持职责核对
-/
def check_81e5af9cff7a_32 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、数据管理等部门和网信部门，", .assistance, "支持", "开发数字智能和绿色低碳融合的新技术、新产品和解决方案"⟩
theorem rule_81e5af9cff7a_32 (e : Evidence) :
    review check_81e5af9cff7a_32 e = .met ↔ fulfilled check_81e5af9cff7a_32 e :=
  met_iff check_81e5af9cff7a_32 e
example : tests check_81e5af9cff7a_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十三条（节选）　县级以上人民政府农业农村等部门应当推进农业数字化转型，
推进职责核对
-/
def check_81e5af9cff7a_33 : Rule := ⟨"县级以上人民政府农业农村等部门", .promotion, "推进", "农业数字化转型"⟩
theorem rule_81e5af9cff7a_33 (e : Evidence) :
    review check_81e5af9cff7a_33 e = .met ↔ fulfilled check_81e5af9cff7a_33 e :=
  met_iff check_81e5af9cff7a_33 e
example : tests check_81e5af9cff7a_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第二十二条（节选）　涉及公共利益和公共安全的，还应当征求所在地无线电管理机构的意见。
征求职责核对
-/
def check_64bbfdf49564_22 : Rule := ⟨"涉及公共利益和公共安全的，还", .procedure, "征求", "所在地无线电管理机构的意见"⟩
theorem rule_64bbfdf49564_22 (e : Evidence) :
    review check_64bbfdf49564_22 e = .met ↔ fulfilled check_64bbfdf49564_22 e :=
  met_iff check_64bbfdf49564_22 e
example : tests check_64bbfdf49564_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_bb709dcc5de3_5 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_bb709dcc5de3_5 (e : Evidence) :
    review check_bb709dcc5de3_5 e = .met ↔ fulfilled check_bb709dcc5de3_5 e :=
  met_iff check_bb709dcc5de3_5 e
example : tests check_bb709dcc5de3_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十二条（节选）　新闻媒体应当加强未成年人保护方面的宣传，
加强工作力度核对
-/
def check_bb709dcc5de3_32 : Rule := ⟨"新闻媒体", .strengthen, "加强", "未成年人保护方面的宣传"⟩
theorem rule_bb709dcc5de3_32 (e : Evidence) :
    review check_bb709dcc5de3_32 e = .met ↔ fulfilled check_bb709dcc5de3_32 e :=
  met_iff check_bb709dcc5de3_32 e
example : tests check_bb709dcc5de3_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十三条（节选）　档案馆应当加强对档案的研究整理，
加强工作力度核对
-/
def check_053f8eff7652_33 : Rule := ⟨"档案馆", .strengthen, "加强", "对档案的研究整理"⟩
theorem rule_053f8eff7652_33 (e : Evidence) :
    review check_053f8eff7652_33 e = .met ↔ fulfilled check_053f8eff7652_33 e :=
  met_iff check_053f8eff7652_33 e
example : tests check_053f8eff7652_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第三十二条（节选）　全社会应当鼓励残疾人自立自强，
鼓励职责核对
-/
def check_3fb46c567450_32 : Rule := ⟨"全社会", .promotion, "鼓励", "残疾人自立自强"⟩
theorem rule_3fb46c567450_32 (e : Evidence) :
    review check_3fb46c567450_32 e = .met ↔ fulfilled check_3fb46c567450_32 e :=
  met_iff check_3fb46c567450_32 e
example : tests check_3fb46c567450_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十九条（节选）　少数民族聚居的地方所在的县（市、区）人民政府应当统筹少数民族养老服务机构建设，
统筹职责核对
-/
def check_a9a5c0a9a0a5_39 : Rule := ⟨"少数民族聚居的地方所在的县（市、区）人民政府", .coordination, "统筹", "少数民族养老服务机构建设"⟩
theorem rule_a9a5c0a9a0a5_39 (e : Evidence) :
    review check_a9a5c0a9a0a5_39 e = .met ↔ fulfilled check_a9a5c0a9a0a5_39 e :=
  met_iff check_a9a5c0a9a0a5_39 e
example : tests check_a9a5c0a9a0a5_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第八条（节选）　广播、电视、报纸、网络等媒体应当加强建筑节能法律、法规以及有关知识的宣传，
加强工作力度核对
-/
def check_0962f592862f_8 : Rule := ⟨"广播、电视、报纸、网络等媒体", .strengthen, "加强", "建筑节能法律、法规以及有关知识的宣传"⟩
theorem rule_0962f592862f_8 (e : Evidence) :
    review check_0962f592862f_8 e = .met ↔ fulfilled check_0962f592862f_8 e :=
  met_iff check_0962f592862f_8 e
example : tests check_0962f592862f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第九条（节选）　县级以上人民政府及其有关部门以及新闻媒体应当加强促进民营经济发展法律、法规和政策的宣传，
加强工作力度核对
-/
def check_84990a8038d7_9 : Rule := ⟨"县级以上人民政府及其有关部门以及新闻媒体", .strengthen, "加强", "促进民营经济发展法律、法规和政策的宣传"⟩
theorem rule_84990a8038d7_9 (e : Evidence) :
    review check_84990a8038d7_9 e = .met ↔ fulfilled check_84990a8038d7_9 e :=
  met_iff check_84990a8038d7_9 e
example : tests check_84990a8038d7_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十八条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪污进行分户收集、集中处理利用。
组织职责核对
-/
def check_8979e7549857_48 : Rule := ⟨"畜禽散养密集区所在地县、乡级人民政府", .coordination, "组织", "对畜禽粪污进行分户收集、集中处理利用"⟩
theorem rule_8979e7549857_48 (e : Evidence) :
    review check_8979e7549857_48 e = .met ↔ fulfilled check_8979e7549857_48 e :=
  met_iff check_8979e7549857_48 e
example : tests check_8979e7549857_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十四条（节选）　县级以上人民政府水行政主管部门和有关部门在制定水资源规划和开发、利用水资源时，应当加强水生态保护，
加强工作力度核对
-/
def check_c2914e3a6f34_14 : Rule := ⟨"县级以上人民政府水行政主管部门和有关部门在制定水资源规划和开发、利用水资源时，", .strengthen, "加强", "水生态保护"⟩
theorem rule_c2914e3a6f34_14 (e : Evidence) :
    review check_c2914e3a6f34_14 e = .met ↔ fulfilled check_c2914e3a6f34_14 e :=
  met_iff check_c2914e3a6f34_14 e
example : tests check_c2914e3a6f34_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十七条（节选）　省人民政府应当组织有关部门依法编制并适时修订本行政区域内用水定额。
组织职责核对
-/
def check_c2914e3a6f34_37 : Rule := ⟨"省人民政府", .coordination, "组织", "有关部门依法编制并适时修订本行政区域内用水定额"⟩
theorem rule_c2914e3a6f34_37 (e : Evidence) :
    review check_c2914e3a6f34_37 e = .met ↔ fulfilled check_c2914e3a6f34_37 e :=
  met_iff check_c2914e3a6f34_37 e
example : tests check_c2914e3a6f34_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第五十一条（节选）　国家综合性消防救援队、专职消防队应当加强自身队伍建设，
加强工作力度核对
-/
def check_ca9dd422bfcd_51 : Rule := ⟨"国家综合性消防救援队、专职消防队", .strengthen, "加强", "自身队伍建设"⟩
theorem rule_ca9dd422bfcd_51 (e : Evidence) :
    review check_ca9dd422bfcd_51 e = .met ↔ fulfilled check_ca9dd422bfcd_51 e :=
  met_iff check_ca9dd422bfcd_51 e
example : tests check_ca9dd422bfcd_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十九条（节选）　占用一般湿地，应当征求县级以上人民政府林业主管部门和相关部门的意见。
征求职责核对
-/
def check_e416b85a7b66_19 : Rule := ⟨"占用一般湿地，", .procedure, "征求", "县级以上人民政府林业主管部门和相关部门的意见"⟩
theorem rule_e416b85a7b66_19 (e : Evidence) :
    review check_e416b85a7b66_19 e = .met ↔ fulfilled check_e416b85a7b66_19 e :=
  met_iff check_e416b85a7b66_19 e
example : tests check_e416b85a7b66_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十九条（节选）　旧住宅区改造整治完成后，街道办事处、乡镇人民政府应当组织业主成立业主大会，
组织职责核对
-/
def check_4a45af942e52_79 : Rule := ⟨"旧住宅区改造整治完成后，街道办事处、乡镇人民政府", .coordination, "组织", "业主成立业主大会"⟩
theorem rule_4a45af942e52_79 (e : Evidence) :
    review check_4a45af942e52_79 e = .met ↔ fulfilled check_4a45af942e52_79 e :=
  met_iff check_4a45af942e52_79 e
example : tests check_4a45af942e52_79 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第七条（节选）　环境卫生、物业服务、快递、包装、再生资源回收利用、商业零售、旅游、餐饮、住宿等行业协会，应当加强行业自律，
加强工作力度核对
-/
def check_199caf521fb5_7 : Rule := ⟨"环境卫生、物业服务、快递、包装、再生资源回收利用、商业零售、旅游、餐饮、住宿等行业协会，", .strengthen, "加强", "行业自律"⟩
theorem rule_199caf521fb5_7 (e : Evidence) :
    review check_199caf521fb5_7 e = .met ↔ fulfilled check_199caf521fb5_7 e :=
  met_iff check_199caf521fb5_7 e
example : tests check_199caf521fb5_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第四十四条（节选）　对各级国有企业履行出资人职责的机构应当加强对所出资企业知识产权工作的指导，
加强工作力度核对
-/
def check_b7e696fad17c_44 : Rule := ⟨"对各级国有企业履行出资人职责的机构", .strengthen, "加强", "对所出资企业知识产权工作的指导"⟩
theorem rule_b7e696fad17c_44 (e : Evidence) :
    review check_b7e696fad17c_44 e = .met ↔ fulfilled check_b7e696fad17c_44 e :=
  met_iff check_b7e696fad17c_44 e
example : tests check_b7e696fad17c_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三条（节选）　社区矫正工作应当加强教育感化，
加强工作力度核对
-/
def check_510e976a94a3_3 : Rule := ⟨"社区矫正工作", .strengthen, "加强", "教育感化"⟩
theorem rule_510e976a94a3_3 (e : Evidence) :
    review check_510e976a94a3_3 e = .met ↔ fulfilled check_510e976a94a3_3 e :=
  met_iff check_510e976a94a3_3 e
example : tests check_510e976a94a3_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第六条（节选）　县级以上人民政府有关部门和人民法院、人民检察院以及新闻媒体等，应当加强社区矫正相关法律法规的宣传，
加强工作力度核对
-/
def check_510e976a94a3_6 : Rule := ⟨"县级以上人民政府有关部门和人民法院、人民检察院以及新闻媒体等，", .strengthen, "加强", "社区矫正相关法律法规的宣传"⟩
theorem rule_510e976a94a3_6 (e : Evidence) :
    review check_510e976a94a3_6 e = .met ↔ fulfilled check_510e976a94a3_6 e :=
  met_iff check_510e976a94a3_6 e
example : tests check_510e976a94a3_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当支持企业加大研究开发经费投入，
支持职责核对
-/
def check_4b91f803c4ce_23 : Rule := ⟨"县级以上人民政府及其有关部门", .assistance, "支持", "企业加大研究开发经费投入"⟩
theorem rule_4b91f803c4ce_23 (e : Evidence) :
    review check_4b91f803c4ce_23 e = .met ↔ fulfilled check_4b91f803c4ce_23 e :=
  met_iff check_4b91f803c4ce_23 e
example : tests check_4b91f803c4ce_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三十三条（节选）　省人民政府应当加大基础研究人才培养力度，
加强工作力度核对
-/
def check_4b91f803c4ce_33 : Rule := ⟨"省人民政府", .strengthen, "加大", "基础研究人才培养力度"⟩
theorem rule_4b91f803c4ce_33 (e : Evidence) :
    review check_4b91f803c4ce_33 e = .met ↔ fulfilled check_4b91f803c4ce_33 e :=
  met_iff check_4b91f803c4ce_33 e
example : tests check_4b91f803c4ce_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第四十六条（节选）　突发事件发生期间，各级人民政府和有关部门应当加强粮、油、肉、蛋、奶、菜等生活必需品供应和价格监测，
加强工作力度核对
-/
def check_b3e14f148fa0_46 : Rule := ⟨"突发事件发生期间，各级人民政府和有关部门", .strengthen, "加强", "粮、油、肉、蛋、奶、菜等生活必需品供应和价格监测"⟩
theorem rule_b3e14f148fa0_46 (e : Evidence) :
    review check_b3e14f148fa0_46 e = .met ↔ fulfilled check_b3e14f148fa0_46 e :=
  met_iff check_b3e14f148fa0_46 e
example : tests check_b3e14f148fa0_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十八条（节选）　受突发事件影响地区的县级以上人民政府有关部门应当组织心理卫生专业人员对相关人群进行心理危机干预，
组织职责核对
-/
def check_b3e14f148fa0_88 : Rule := ⟨"受突发事件影响地区的县级以上人民政府有关部门", .coordination, "组织", "心理卫生专业人员对相关人群进行心理危机干预"⟩
theorem rule_b3e14f148fa0_88 (e : Evidence) :
    review check_b3e14f148fa0_88 e = .met ↔ fulfilled check_b3e14f148fa0_88 e :=
  met_iff check_b3e14f148fa0_88 e
example : tests check_b3e14f148fa0_88 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第八条（节选）　县级以上人民政府组织编制国土空间总体规划，应当统筹布局农业、生态、城镇等功能空间，
统筹职责核对
-/
def check_3d89f5a2f877_8 : Rule := ⟨"县级以上人民政府组织编制国土空间总体规划，", .coordination, "统筹", "布局农业、生态、城镇等功能空间"⟩
theorem rule_3d89f5a2f877_8 (e : Evidence) :
    review check_3d89f5a2f877_8 e = .met ↔ fulfilled check_3d89f5a2f877_8 e :=
  met_iff check_3d89f5a2f877_8 e
example : tests check_3d89f5a2f877_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十八条（节选）　各级红十字会应当协同教育行政部门将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划，
协同职责核对
-/
def check_4a2b9f1a077d_18 : Rule := ⟨"各级红十字会", .coordination, "协同", "教育行政部门将红十字青少年工作纳入未成年人思想道德建设和大学生思想政治教育的整体规划"⟩
theorem rule_4a2b9f1a077d_18 (e : Evidence) :
    review check_4a2b9f1a077d_18 e = .met ↔ fulfilled check_4a2b9f1a077d_18 e :=
  met_iff check_4a2b9f1a077d_18 e
example : tests check_4a2b9f1a077d_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十九条（节选）　各级红十字会应当加强数字红十字会建设，
加强工作力度核对
-/
def check_4a2b9f1a077d_19 : Rule := ⟨"各级红十字会", .strengthen, "加强", "数字红十字会建设"⟩
theorem rule_4a2b9f1a077d_19 (e : Evidence) :
    review check_4a2b9f1a077d_19 e = .met ↔ fulfilled check_4a2b9f1a077d_19 e :=
  met_iff check_4a2b9f1a077d_19 e
example : tests check_4a2b9f1a077d_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十六条（节选）　胶东调水工程沿线各级人民政府应当加强宣传教育，
加强工作力度核对
-/
def check_9575b7730ced_16 : Rule := ⟨"胶东调水工程沿线各级人民政府", .strengthen, "加强", "宣传教育"⟩
theorem rule_9575b7730ced_16 (e : Evidence) :
    review check_9575b7730ced_16 e = .met ↔ fulfilled check_9575b7730ced_16 e :=
  met_iff check_9575b7730ced_16 e
example : tests check_9575b7730ced_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第二十七条（节选）　新建、改建、扩建工业企业集聚的各类开发区、新区等，应当统筹供水、排水、水处理以及循环利用设施建设，
统筹职责核对
-/
def check_227739402b9a_27 : Rule := ⟨"新建、改建、扩建工业企业集聚的各类开发区、新区等，", .coordination, "统筹", "供水、排水、水处理以及循环利用设施建设"⟩
theorem rule_227739402b9a_27 (e : Evidence) :
    review check_227739402b9a_27 e = .met ↔ fulfilled check_227739402b9a_27 e :=
  met_iff check_227739402b9a_27 e
example : tests check_227739402b9a_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第八条（节选）　新闻媒体应当加强节能法律、法规和政策的宣传，
加强工作力度核对
-/
def check_62624f09fc8b_8 : Rule := ⟨"新闻媒体", .strengthen, "加强", "节能法律、法规和政策的宣传"⟩
theorem rule_62624f09fc8b_8 (e : Evidence) :
    review check_62624f09fc8b_8 e = .met ↔ fulfilled check_62624f09fc8b_8 e :=
  met_iff check_62624f09fc8b_8 e
example : tests check_62624f09fc8b_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第四条（节选）　各级人民政府及其文化、教育、科技等有关部门和社会团体，应当加强对著作权法律知识的宣传教育，
加强工作力度核对
-/
def check_db26ec271489_4 : Rule := ⟨"各级人民政府及其文化、教育、科技等有关部门和社会团体，", .strengthen, "加强", "对著作权法律知识的宣传教育"⟩
theorem rule_db26ec271489_4 (e : Evidence) :
    review check_db26ec271489_4 e = .met ↔ fulfilled check_db26ec271489_4 e :=
  met_iff check_db26ec271489_4 e
example : tests check_db26ec271489_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十二条（节选）　县级以上人民政府应当组织其所属部门对法律、法规、规章规定的有裁量幅度的行政执法条款进行梳理，
组织职责核对
-/
def check_127d0f78f220_12 : Rule := ⟨"县级以上人民政府", .coordination, "组织", "其所属部门对法律、法规、规章规定的有裁量幅度的行政执法条款进行梳理"⟩
theorem rule_127d0f78f220_12 (e : Evidence) :
    review check_127d0f78f220_12 e = .met ↔ fulfilled check_127d0f78f220_12 e :=
  met_iff check_127d0f78f220_12 e
example : tests check_127d0f78f220_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第九条（节选）　县级以上人民政府财政部门实施财政监督，应当加强源头监管、过程跟踪和绩效评价，
加强工作力度核对
-/
def check_cd437c1825a7_9 : Rule := ⟨"县级以上人民政府财政部门实施财政监督，", .strengthen, "加强", "源头监管、过程跟踪和绩效评价"⟩
theorem rule_cd437c1825a7_9 (e : Evidence) :
    review check_cd437c1825a7_9 e = .met ↔ fulfilled check_cd437c1825a7_9 e :=
  met_iff check_cd437c1825a7_9 e
example : tests check_cd437c1825a7_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第九条（节选）　县级以上有关部门以及广播、电视、报刊、互联网等媒体应当加强退役军人先进典型事迹等的宣传，
加强工作力度核对
-/
def check_264d51e8f2ad_9 : Rule := ⟨"县级以上有关部门以及广播、电视、报刊、互联网等媒体", .strengthen, "加强", "退役军人先进典型事迹等的宣传"⟩
theorem rule_264d51e8f2ad_9 (e : Evidence) :
    review check_264d51e8f2ad_9 e = .met ↔ fulfilled check_264d51e8f2ad_9 e :=
  met_iff check_264d51e8f2ad_9 e
example : tests check_264d51e8f2ad_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第六条（节选）　省人民政府、烟台市人民政府和长岛试验区管理机构应当统筹生态保护与经济社会发展，
统筹职责核对
-/
def check_14f0b1457cd0_6 : Rule := ⟨"省人民政府、烟台市人民政府和长岛试验区管理机构", .coordination, "统筹", "生态保护与经济社会发展"⟩
theorem rule_14f0b1457cd0_6 (e : Evidence) :
    review check_14f0b1457cd0_6 e = .met ↔ fulfilled check_14f0b1457cd0_6 e :=
  met_iff check_14f0b1457cd0_6 e
example : tests check_14f0b1457cd0_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十二条（节选）　机关、团体、企业、事业单位和居民委员会、村民委员会等基层组织，应当组织开展防震减灾宣传教育活动，
组织开展职责核对
-/
def check_b9015641e74c_52 : Rule := ⟨"机关、团体、企业、事业单位和居民委员会、村民委员会等基层组织，", .combined, "组织开展", "防震减灾宣传教育活动"⟩
theorem rule_b9015641e74c_52 (e : Evidence) :
    review check_b9015641e74c_52 e = .met ↔ fulfilled check_b9015641e74c_52 e :=
  met_iff check_b9015641e74c_52 e
example : tests check_b9015641e74c_52 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第十一条（节选）　院前医疗急救人员和调度人员应当参加培训并考核合格后上岗工作。
参加职责核对
-/
def check_3e6fad004101_11 : Rule := ⟨"院前医疗急救人员和调度人员", .procedure, "参加", "培训并考核合格后上岗工作"⟩
theorem rule_3e6fad004101_11 (e : Evidence) :
    review check_3e6fad004101_11 e = .met ↔ fulfilled check_3e6fad004101_11 e :=
  met_iff check_3e6fad004101_11 e
example : tests check_3e6fad004101_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第十五条（节选）　西海岸新区应当加强耕地和永久基本农田保护、自然和海洋生态环境保护，
加强工作力度核对
-/
def check_6408202c07ad_15 : Rule := ⟨"西海岸新区", .strengthen, "加强", "耕地和永久基本农田保护、自然和海洋生态环境保护"⟩
theorem rule_6408202c07ad_15 (e : Evidence) :
    review check_6408202c07ad_15 e = .met ↔ fulfilled check_6408202c07ad_15 e :=
  met_iff check_6408202c07ad_15 e
example : tests check_6408202c07ad_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十六条（节选）　西海岸新区应当加强社会征信体系建设，
加强工作力度核对
-/
def check_6408202c07ad_26 : Rule := ⟨"西海岸新区", .strengthen, "加强", "社会征信体系建设"⟩
theorem rule_6408202c07ad_26 (e : Evidence) :
    review check_6408202c07ad_26 e = .met ↔ fulfilled check_6408202c07ad_26 e :=
  met_iff check_6408202c07ad_26 e
example : tests check_6408202c07ad_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十九条（节选）　西海岸新区应当强化土壤污染管控和修复，
加强工作力度核对
-/
def check_6408202c07ad_39 : Rule := ⟨"西海岸新区", .strengthen, "强化", "土壤污染管控和修复"⟩
theorem rule_6408202c07ad_39 (e : Evidence) :
    review check_6408202c07ad_39 e = .met ↔ fulfilled check_6408202c07ad_39 e :=
  met_iff check_6408202c07ad_39 e
example : tests check_6408202c07ad_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十条（节选）　学校对有不良行为的未成年学生，应当加强管理教育，
加强工作力度核对
-/
def check_0384efc776c0_30 : Rule := ⟨"学校对有不良行为的未成年学生，", .strengthen, "加强", "管理教育"⟩
theorem rule_0384efc776c0_30 (e : Evidence) :
    review check_0384efc776c0_30 e = .met ↔ fulfilled check_0384efc776c0_30 e :=
  met_iff check_0384efc776c0_30 e
example : tests check_0384efc776c0_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十二条（节选）　规划期届满前二年，规划组织编制机关应当组织专家对规划进行评估，
组织职责核对
-/
def check_9e65b85b63f3_22 : Rule := ⟨"规划期届满前二年，规划组织编制机关", .coordination, "组织", "专家对规划进行评估"⟩
theorem rule_9e65b85b63f3_22 (e : Evidence) :
    review check_9e65b85b63f3_22 e = .met ↔ fulfilled check_9e65b85b63f3_22 e :=
  met_iff check_9e65b85b63f3_22 e
example : tests check_9e65b85b63f3_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十六条（节选）　风景名胜区管理机构在风景名胜区内从事的建设活动，在依法办理许可前，应当征求建设项目所在地设区的市风景名胜区主管部门的意见。
征求职责核对
-/
def check_9e65b85b63f3_26 : Rule := ⟨"风景名胜区管理机构在风景名胜区内从事的建设活动，在依法办理许可前，", .procedure, "征求", "建设项目所在地设区的市风景名胜区主管部门的意见"⟩
theorem rule_9e65b85b63f3_26 (e : Evidence) :
    review check_9e65b85b63f3_26 e = .met ↔ fulfilled check_9e65b85b63f3_26 e :=
  met_iff check_9e65b85b63f3_26 e
example : tests check_9e65b85b63f3_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第七条（节选）　各级黄河河道主管机关以及水利科研单位，应当加强对减缓黄河泥沙淤积、黄河断流、滩区淤改和灌溉、科学利用黄河水资源和泥沙等方面的研究，
加强工作力度核对
-/
def check_538932b88f87_7 : Rule := ⟨"各级黄河河道主管机关以及水利科研单位，", .strengthen, "加强", "对减缓黄河泥沙淤积、黄河断流、滩区淤改和灌溉、科学利用黄河水资源和泥沙等方面的研究"⟩
theorem rule_538932b88f87_7 (e : Evidence) :
    review check_538932b88f87_7 e = .met ↔ fulfilled check_538932b88f87_7 e :=
  met_iff check_538932b88f87_7 e
example : tests check_538932b88f87_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十四条（节选）　在紧急防汛期，防汛指挥机构应当组织动员本地区各有关单位和个人投入防汛工作。
组织职责核对
-/
def check_cf0311615987_34 : Rule := ⟨"在紧急防汛期，防汛指挥机构", .coordination, "组织", "动员本地区各有关单位和个人投入防汛工作"⟩
theorem rule_cf0311615987_34 (e : Evidence) :
    review check_cf0311615987_34 e = .met ↔ fulfilled check_cf0311615987_34 e :=
  met_iff check_cf0311615987_34 e
example : tests check_cf0311615987_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
