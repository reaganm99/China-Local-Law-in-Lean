import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十条（节选）　自贸试验区应当推动转口贸易发展，
推动职责核对
-/
def check_47349151b751_40 : Rule := ⟨"自贸试验区", .promotion, "推动", "转口贸易发展"⟩
theorem rule_47349151b751_40 (e : Evidence) :
    review check_47349151b751_40 e = .met ↔ fulfilled check_47349151b751_40 e :=
  met_iff check_47349151b751_40 e
example : tests check_47349151b751_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十条（节选）　自贸试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_47349151b751_50 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_47349151b751_50 (e : Evidence) :
    review check_47349151b751_50 e = .met ↔ fulfilled check_47349151b751_50 e :=
  met_iff check_47349151b751_50 e
example : tests check_47349151b751_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十五条（节选）　自贸试验区应当推进跨境教育和人才培养合作，
推进职责核对
-/
def check_47349151b751_55 : Rule := ⟨"自贸试验区", .promotion, "推进", "跨境教育和人才培养合作"⟩
theorem rule_47349151b751_55 (e : Evidence) :
    review check_47349151b751_55 e = .met ↔ fulfilled check_47349151b751_55 e :=
  met_iff check_47349151b751_55 e
example : tests check_47349151b751_55 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第七条（节选）　县级以上人民政府及其中医药主管部门等应当加强对中医药事业的宣传，
加强工作力度核对
-/
def check_43f39eac41b4_7 : Rule := ⟨"县级以上人民政府及其中医药主管部门等", .strengthen, "加强", "对中医药事业的宣传"⟩
theorem rule_43f39eac41b4_7 (e : Evidence) :
    review check_43f39eac41b4_7 e = .met ↔ fulfilled check_43f39eac41b4_7 e :=
  met_iff check_43f39eac41b4_7 e
example : tests check_43f39eac41b4_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十五条（节选）　中原农谷属地市、县（区）人民政府和中原农谷管委会应当统筹中原农谷与周边地区基础设施、公共服务设施和其他配套设施建设与管理，
统筹职责核对
-/
def check_1fe9cc259ca2_35 : Rule := ⟨"中原农谷属地市、县（区）人民政府和中原农谷管委会", .coordination, "统筹", "中原农谷与周边地区基础设施、公共服务设施和其他配套设施建设与管理"⟩
theorem rule_1fe9cc259ca2_35 (e : Evidence) :
    review check_1fe9cc259ca2_35 e = .met ↔ fulfilled check_1fe9cc259ca2_35 e :=
  met_iff check_1fe9cc259ca2_35 e
example : tests check_1fe9cc259ca2_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十三条（节选）　乡村振兴有关规划的编制和修改，应当征求乡村居民、专家以及其他利益相关方的意见，
征求职责核对
-/
def check_5f8b6588fa94_13 : Rule := ⟨"乡村振兴有关规划的编制和修改，", .procedure, "征求", "乡村居民、专家以及其他利益相关方的意见"⟩
theorem rule_5f8b6588fa94_13 (e : Evidence) :
    review check_5f8b6588fa94_13 e = .met ↔ fulfilled check_5f8b6588fa94_13 e :=
  met_iff check_5f8b6588fa94_13 e
example : tests check_5f8b6588fa94_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第六条（节选）　事业单位改革发展应当强化公益属性，
加强工作力度核对
-/
def check_c5bf98457382_6 : Rule := ⟨"事业单位改革发展", .strengthen, "强化", "公益属性"⟩
theorem rule_c5bf98457382_6 (e : Evidence) :
    review check_c5bf98457382_6 e = .met ↔ fulfilled check_c5bf98457382_6 e :=
  met_iff check_c5bf98457382_6 e
example : tests check_c5bf98457382_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十条（节选）　事业单位改革发展应当加强管理体制和运行机制创新，
加强工作力度核对
-/
def check_c5bf98457382_10 : Rule := ⟨"事业单位改革发展", .strengthen, "加强", "管理体制和运行机制创新"⟩
theorem rule_c5bf98457382_10 (e : Evidence) :
    review check_c5bf98457382_10 e = .met ↔ fulfilled check_c5bf98457382_10 e :=
  met_iff check_c5bf98457382_10 e
example : tests check_c5bf98457382_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
原文节选
第十一条（节选）　济源示范区人大工委应当加强同省人大各专门委员会、省人大常委会各工作机构和办事机构的工作联系，
加强工作力度核对
-/
def check_c4b9f16e0b73_11 : Rule := ⟨"济源示范区人大工委", .strengthen, "加强", "同省人大各专门委员会、省人大常委会各工作机构和办事机构的工作联系"⟩
theorem rule_c4b9f16e0b73_11 (e : Evidence) :
    review check_c4b9f16e0b73_11 e = .met ↔ fulfilled check_c4b9f16e0b73_11 e :=
  met_iff check_c4b9f16e0b73_11 e
example : tests check_c4b9f16e0b73_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第四条（节选）　专门委员会和常委会办事机构、工作机构应当协助做好接待工作。
协助职责核对
-/
def check_8d91c0076f87_4 : Rule := ⟨"专门委员会和常委会办事机构、工作机构", .assistance, "协助", "做好接待工作"⟩
theorem rule_8d91c0076f87_4 (e : Evidence) :
    review check_8d91c0076f87_4 e = .met ↔ fulfilled check_8d91c0076f87_4 e :=
  met_iff check_8d91c0076f87_4 e
example : tests check_8d91c0076f87_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第十三条（节选）　各级人民政府及其体育行政部门应当鼓励和支持民族、民间传统体育项目的发掘、整理和提高；
鼓励支持职责核对
-/
def check_4568346432a9_13 : Rule := ⟨"各级人民政府及其体育行政部门", .combined, "鼓励和支持", "民族、民间传统体育项目的发掘、整理和提高"⟩
theorem rule_4568346432a9_13 (e : Evidence) :
    review check_4568346432a9_13 e = .met ↔ fulfilled check_4568346432a9_13 e :=
  met_iff check_4568346432a9_13 e
example : tests check_4568346432a9_13 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第四十一条（节选）　各级人民政府以及社会各界应当支持体育彩票发行。
支持职责核对
-/
def check_4568346432a9_41 : Rule := ⟨"各级人民政府以及社会各界", .assistance, "支持", "体育彩票发行"⟩
theorem rule_4568346432a9_41 (e : Evidence) :
    review check_4568346432a9_41 e = .met ↔ fulfilled check_4568346432a9_41 e :=
  met_iff check_4568346432a9_41 e
example : tests check_4568346432a9_41 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十一条（节选）　供销合作社应当加强再生资源回收循环利用网络体系建设，
加强工作力度核对
-/
def check_c61d383ebe2d_21 : Rule := ⟨"供销合作社", .strengthen, "加强", "再生资源回收循环利用网络体系建设"⟩
theorem rule_c61d383ebe2d_21 (e : Evidence) :
    review check_c61d383ebe2d_21 e = .met ↔ fulfilled check_c61d383ebe2d_21 e :=
  met_iff check_c61d383ebe2d_21 e
example : tests check_c61d383ebe2d_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十五条（节选）　供销合作社联合社应当加强对本级合作发展基金的监管，
加强工作力度核对
-/
def check_c61d383ebe2d_25 : Rule := ⟨"供销合作社联合社", .strengthen, "加强", "对本级合作发展基金的监管"⟩
theorem rule_c61d383ebe2d_25 (e : Evidence) :
    review check_c61d383ebe2d_25 e = .met ↔ fulfilled check_c61d383ebe2d_25 e :=
  met_iff check_c61d383ebe2d_25 e
example : tests check_c61d383ebe2d_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第二十六条（节选）　县级供销合作社联合社应当统筹县域供销合作社资源，
统筹职责核对
-/
def check_c61d383ebe2d_26 : Rule := ⟨"县级供销合作社联合社", .coordination, "统筹", "县域供销合作社资源"⟩
theorem rule_c61d383ebe2d_26 (e : Evidence) :
    review check_c61d383ebe2d_26 e = .met ↔ fulfilled check_c61d383ebe2d_26 e :=
  met_iff check_c61d383ebe2d_26 e
example : tests check_c61d383ebe2d_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十条（节选）　供销合作社联合社应当加强对成员社社有资产管理的指导、协调和监督，
加强工作力度核对
-/
def check_c61d383ebe2d_30 : Rule := ⟨"供销合作社联合社", .strengthen, "加强", "对成员社社有资产管理的指导、协调和监督"⟩
theorem rule_c61d383ebe2d_30 (e : Evidence) :
    review check_c61d383ebe2d_30 e = .met ↔ fulfilled check_c61d383ebe2d_30 e :=
  met_iff check_c61d383ebe2d_30 e
example : tests check_c61d383ebe2d_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十三条（节选）　供销合作社联合社应当加强社有资产管理，
加强工作力度核对
-/
def check_c61d383ebe2d_33 : Rule := ⟨"供销合作社联合社", .strengthen, "加强", "社有资产管理"⟩
theorem rule_c61d383ebe2d_33 (e : Evidence) :
    review check_c61d383ebe2d_33 e = .met ↔ fulfilled check_c61d383ebe2d_33 e :=
  met_iff check_c61d383ebe2d_33 e
example : tests check_c61d383ebe2d_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十八条（节选）　政府有关部门、企业、高等院校、科研机构应当支持高新技术人才的合理流动和共享。
支持职责核对
-/
def check_5e5278600723_38 : Rule := ⟨"政府有关部门、企业、高等院校、科研机构", .assistance, "支持", "高新技术人才的合理流动和共享"⟩
theorem rule_5e5278600723_38 (e : Evidence) :
    review check_5e5278600723_38 e = .met ↔ fulfilled check_5e5278600723_38 e :=
  met_iff check_5e5278600723_38 e
example : tests check_5e5278600723_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第八条（节选）　各级国家机关、人民团体、新闻出版广播电视及新兴媒体等应当加强公共文化宣传工作，
加强工作力度核对
-/
def check_b66457cdcfc8_8 : Rule := ⟨"各级国家机关、人民团体、新闻出版广播电视及新兴媒体等", .strengthen, "加强", "公共文化宣传工作"⟩
theorem rule_b66457cdcfc8_8 (e : Evidence) :
    review check_b66457cdcfc8_8 e = .met ↔ fulfilled check_b66457cdcfc8_8 e :=
  met_iff check_b66457cdcfc8_8 e
example : tests check_b66457cdcfc8_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十七条（节选）　省、设区的市交通运输主管部门应当统筹安排公路改建，
统筹职责核对
-/
def check_23b4da955db5_17 : Rule := ⟨"省、设区的市交通运输主管部门", .coordination, "统筹", "安排公路改建"⟩
theorem rule_23b4da955db5_17 (e : Evidence) :
    review check_23b4da955db5_17 e = .met ↔ fulfilled check_23b4da955db5_17 e :=
  met_iff check_23b4da955db5_17 e
example : tests check_23b4da955db5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十四条（节选）　航道保护范围涉及重要渔业水域的，还应当会同同级农业农村部门划定。
会同职责核对
-/
def check_35f68b6191dd_24 : Rule := ⟨"航道保护范围涉及重要渔业水域的，还", .coordination, "会同", "同级农业农村部门划定"⟩
theorem rule_35f68b6191dd_24 (e : Evidence) :
    review check_35f68b6191dd_24 e = .met ↔ fulfilled check_35f68b6191dd_24 e :=
  met_iff check_35f68b6191dd_24 e
example : tests check_35f68b6191dd_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第十八条（节选）　省、设区的市人民政府及其有关部门应当推进科研院所资源整合和治理模式转型，
推进职责核对
-/
def check_10eb2a81027e_18 : Rule := ⟨"省、设区的市人民政府及其有关部门", .promotion, "推进", "科研院所资源整合和治理模式转型"⟩
theorem rule_10eb2a81027e_18 (e : Evidence) :
    review check_10eb2a81027e_18 e = .met ↔ fulfilled check_10eb2a81027e_18 e :=
  met_iff check_10eb2a81027e_18 e
example : tests check_10eb2a81027e_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十条（节选）　省人民政府及发展改革、科技、工业和信息化、卫生健康、医保等相关部门应当支持省医学科学院建设智能医学研究平台，
支持职责核对
-/
def check_724feb0f9d73_40 : Rule := ⟨"省人民政府及发展改革、科技、工业和信息化、卫生健康、医保等相关部门", .assistance, "支持", "省医学科学院建设智能医学研究平台"⟩
theorem rule_724feb0f9d73_40 (e : Evidence) :
    review check_724feb0f9d73_40 e = .met ↔ fulfilled check_724feb0f9d73_40 e :=
  met_iff check_724feb0f9d73_40 e
example : tests check_724feb0f9d73_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第八条（节选）　各级人民政府及有关部门、新闻媒体应当加强对南水北调饮用水水源保护的宣传教育，
加强工作力度核对
-/
def check_8c4887704ab6_8 : Rule := ⟨"各级人民政府及有关部门、新闻媒体", .strengthen, "加强", "对南水北调饮用水水源保护的宣传教育"⟩
theorem rule_8c4887704ab6_8 (e : Evidence) :
    review check_8c4887704ab6_8 e = .met ↔ fulfilled check_8c4887704ab6_8 e :=
  met_iff check_8c4887704ab6_8 e
example : tests check_8c4887704ab6_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十五条（节选）　依法设立的有关基金应当支持民营科技企业的发展，
支持职责核对
-/
def check_dbcb42a5546b_15 : Rule := ⟨"依法设立的有关基金", .assistance, "支持", "民营科技企业的发展"⟩
theorem rule_dbcb42a5546b_15 (e : Evidence) :
    review check_dbcb42a5546b_15 e = .met ↔ fulfilled check_dbcb42a5546b_15 e :=
  met_iff check_dbcb42a5546b_15 e
example : tests check_dbcb42a5546b_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十三条（节选）　发展规划的规划期结束前，县级以上人民政府应当组织对本级发展规划实施情况进行总结评估，
组织职责核对
-/
def check_d8803f276de1_33 : Rule := ⟨"发展规划的规划期结束前，县级以上人民政府", .coordination, "组织", "对本级发展规划实施情况进行总结评估"⟩
theorem rule_d8803f276de1_33 (e : Evidence) :
    review check_d8803f276de1_33 e = .met ↔ fulfilled check_d8803f276de1_33 e :=
  met_iff check_d8803f276de1_33 e
example : tests check_d8803f276de1_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第五条（节选）　本省各级人民代表大会常务委员会和乡（镇）人民代表大会主席团在本级人民代表大会会议召开前应当组织代表进行集中视察。
组织职责核对
-/
def check_79487aff9e8d_5 : Rule := ⟨"本省各级人民代表大会常务委员会和乡（镇）人民代表大会主席团在本级人民代表大会会议召开前", .coordination, "组织", "代表进行集中视察"⟩
theorem rule_79487aff9e8d_5 (e : Evidence) :
    review check_79487aff9e8d_5 e = .met ↔ fulfilled check_79487aff9e8d_5 e :=
  met_iff check_79487aff9e8d_5 e
example : tests check_79487aff9e8d_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第六十条（节选）　被检查者应当配合检查工作，
配合职责核对
-/
def check_e299141fd178_60 : Rule := ⟨"被检查者", .assistance, "配合", "检查工作"⟩
theorem rule_e299141fd178_60 (e : Evidence) :
    review check_e299141fd178_60 e = .met ↔ fulfilled check_e299141fd178_60 e :=
  met_iff check_e299141fd178_60 e
example : tests check_e299141fd178_60 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8f72b9c1c125_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8f72b9c1c125_27 (e : Evidence) :
    review check_8f72b9c1c125_27 e = .met ↔ fulfilled check_8f72b9c1c125_27 e :=
  met_iff check_8f72b9c1c125_27 e
example : tests check_8f72b9c1c125_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8f72b9c1c125_43 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8f72b9c1c125_43 (e : Evidence) :
    review check_8f72b9c1c125_43 e = .met ↔ fulfilled check_8f72b9c1c125_43 e :=
  met_iff check_8f72b9c1c125_43 e
example : tests check_8f72b9c1c125_43 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十条（节选）　房地产开发项目的开发建设应当统筹安排配套基础设施，
统筹职责核对
-/
def check_05959a896a9e_20 : Rule := ⟨"房地产开发项目的开发建设", .coordination, "统筹", "安排配套基础设施"⟩
theorem rule_05959a896a9e_20 (e : Evidence) :
    review check_05959a896a9e_20 e = .met ↔ fulfilled check_05959a896a9e_20 e :=
  met_iff check_05959a896a9e_20 e
example : tests check_05959a896a9e_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第八条（节选）　省人民政府城镇排水与污水处理主管部门应当组织制定规划编制导则，
组织职责核对
-/
def check_3cca5c803ff5_8 : Rule := ⟨"省人民政府城镇排水与污水处理主管部门", .coordination, "组织", "制定规划编制导则"⟩
theorem rule_3cca5c803ff5_8 (e : Evidence) :
    review check_3cca5c803ff5_8 e = .met ↔ fulfilled check_3cca5c803ff5_8 e :=
  met_iff check_3cca5c803ff5_8 e
example : tests check_3cca5c803ff5_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十条（节选）　机关、企事业单位、社会团体、学校、新闻媒体、基层群众自治组织等，应当加强大气环境保护教育，
加强工作力度核对
-/
def check_770015c23e98_10 : Rule := ⟨"机关、企事业单位、社会团体、学校、新闻媒体、基层群众自治组织等，", .strengthen, "加强", "大气环境保护教育"⟩
theorem rule_770015c23e98_10 (e : Evidence) :
    review check_770015c23e98_10 e = .met ↔ fulfilled check_770015c23e98_10 e :=
  met_iff check_770015c23e98_10 e
example : tests check_770015c23e98_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第七条（节选）　编制安阳殷墟保护规划、审批与安阳殷墟有关的建设工程以及决定其他与安阳殷墟有关的重大事项，应当征求专家意见。
征求职责核对
-/
def check_76fb7f13717f_7 : Rule := ⟨"编制安阳殷墟保护规划、审批与安阳殷墟有关的建设工程以及决定其他与安阳殷墟有关的重大事项，", .procedure, "征求", "专家意见"⟩
theorem rule_76fb7f13717f_7 (e : Evidence) :
    review check_76fb7f13717f_7 e = .met ↔ fulfilled check_76fb7f13717f_7 e :=
  met_iff check_76fb7f13717f_7 e
example : tests check_76fb7f13717f_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第八条（节选）　新闻媒体应当加强对安阳殷墟文物保护和安阳殷墟世界文化遗产的宣传，
加强工作力度核对
-/
def check_76fb7f13717f_8 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对安阳殷墟文物保护和安阳殷墟世界文化遗产的宣传"⟩
theorem rule_76fb7f13717f_8 (e : Evidence) :
    review check_76fb7f13717f_8 e = .met ↔ fulfilled check_76fb7f13717f_8 e :=
  met_iff check_76fb7f13717f_8 e
example : tests check_76fb7f13717f_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十六条（节选）　县级人民政府宗教事务部门收到筹备设立宗教活动场所的申请后，应当征求拟设立的宗教活动场所所在地乡镇人民政府、街道办事处和同级自然资源、住房城乡建设、文物等有关主管部门的意见，
征求职责核对
-/
def check_8ac7202f8442_16 : Rule := ⟨"县级人民政府宗教事务部门收到筹备设立宗教活动场所的申请后，", .procedure, "征求", "拟设立的宗教活动场所所在地乡镇人民政府、街道办事处和同级自然资源、住房城乡建设、文物等有关主管部门的意见"⟩
theorem rule_8ac7202f8442_16 (e : Evidence) :
    review check_8ac7202f8442_16 e = .met ↔ fulfilled check_8ac7202f8442_16 e :=
  met_iff check_8ac7202f8442_16 e
example : tests check_8ac7202f8442_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第六条（节选）　实施义务教育是各级人民政府的重要职责，各级人民政府应当加强对实施义务教育工作的领导，
加强工作力度核对
-/
def check_4f5560a58513_6 : Rule := ⟨"实施义务教育是各级人民政府的重要职责，各级人民政府", .strengthen, "加强", "对实施义务教育工作的领导"⟩
theorem rule_4f5560a58513_6 (e : Evidence) :
    review check_4f5560a58513_6 e = .met ↔ fulfilled check_4f5560a58513_6 e :=
  met_iff check_4f5560a58513_6 e
example : tests check_4f5560a58513_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十八条（节选）　设区的市、县（市、区）人民政府根据法律、法规规定和听证会等情况确定征地补偿安置方案后，应当组织有关部门测算并落实土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等补偿费用、社会保障费用，
组织职责核对
-/
def check_c587b7d92cc5_38 : Rule := ⟨"设区的市、县（市、区）人民政府根据法律、法规规定和听证会等情况确定征地补偿安置方案后，", .coordination, "组织", "有关部门测算并落实土地补偿费、安置补助费、农村村民住宅以及其他地上附着物和青苗等补偿费用、社会保障费用"⟩
theorem rule_c587b7d92cc5_38 (e : Evidence) :
    review check_c587b7d92cc5_38 e = .met ↔ fulfilled check_c587b7d92cc5_38 e :=
  met_iff check_c587b7d92cc5_38 e
example : tests check_c587b7d92cc5_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十五条（节选）　郑州市的总体规划、详细规划应当统筹考虑省级机关的用地布局和空间安排需要。
统筹职责核对
-/
def check_dfa23be1148e_25 : Rule := ⟨"郑州市的总体规划、详细规划", .coordination, "统筹", "考虑省级机关的用地布局和空间安排需要"⟩
theorem rule_dfa23be1148e_25 (e : Evidence) :
    review check_dfa23be1148e_25 e = .met ↔ fulfilled check_dfa23be1148e_25 e :=
  met_iff check_dfa23be1148e_25 e
example : tests check_dfa23be1148e_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第十七条（节选）　居民选举委员会应当组织候选人与居民见面，
组织职责核对
-/
def check_d2dd28b37cc8_17 : Rule := ⟨"居民选举委员会", .coordination, "组织", "候选人与居民见面"⟩
theorem rule_d2dd28b37cc8_17 (e : Evidence) :
    review check_d2dd28b37cc8_17 e = .met ↔ fulfilled check_d2dd28b37cc8_17 e :=
  met_iff check_d2dd28b37cc8_17 e
example : tests check_d2dd28b37cc8_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第五条（节选）　国家机关、企业事业单位、基层群众性自治组织制定政策、决定涉及妇女权益的事项，应当听取妇女和妇女组织的意见，
听取职责核对
-/
def check_cdbfca7e26ee_5 : Rule := ⟨"国家机关、企业事业单位、基层群众性自治组织制定政策、决定涉及妇女权益的事项，", .procedure, "听取", "妇女和妇女组织的意见"⟩
theorem rule_cdbfca7e26ee_5 (e : Evidence) :
    review check_cdbfca7e26ee_5 e = .met ↔ fulfilled check_cdbfca7e26ee_5 e :=
  met_iff check_cdbfca7e26ee_5 e
example : tests check_cdbfca7e26ee_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第七条（节选）　报刊、广播、电视、网络等新闻媒体应当加强对文物保护法律、法规和优秀历史文化遗产的宣传，
加强工作力度核对
-/
def check_25ba3f7da0ea_7 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .strengthen, "加强", "对文物保护法律、法规和优秀历史文化遗产的宣传"⟩
theorem rule_25ba3f7da0ea_7 (e : Evidence) :
    review check_25ba3f7da0ea_7 e = .met ↔ fulfilled check_25ba3f7da0ea_7 e :=
  met_iff check_25ba3f7da0ea_7 e
example : tests check_25ba3f7da0ea_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第四十五条（节选）　黄河滩区沿线设区的市、县（市、区）人民政府应当引导滩区群众调整优化产业结构，
引导职责核对
-/
def check_4cc19201a494_45 : Rule := ⟨"黄河滩区沿线设区的市、县（市、区）人民政府", .promotion, "引导", "滩区群众调整优化产业结构"⟩
theorem rule_4cc19201a494_45 (e : Evidence) :
    review check_4cc19201a494_45 e = .met ↔ fulfilled check_4cc19201a494_45 e :=
  met_iff check_4cc19201a494_45 e
example : tests check_4cc19201a494_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十二条（节选）　省人民政府应当推动建立黄河流域跨县级行政区域生态环境污染防治协同机制，
推动职责核对
-/
def check_4cc19201a494_62 : Rule := ⟨"省人民政府", .promotion, "推动", "建立黄河流域跨县级行政区域生态环境污染防治协同机制"⟩
theorem rule_4cc19201a494_62 (e : Evidence) :
    review check_4cc19201a494_62 e = .met ↔ fulfilled check_4cc19201a494_62 e :=
  met_iff check_4cc19201a494_62 e
example : tests check_4cc19201a494_62 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三条（节选）　各级人民政府必须加强对本行政区域内矿产资源的保护工作，
加强工作力度核对
-/
def check_82a48a07c49f_3 : Rule := ⟨"各级人民政府", .strengthen, "加强", "对本行政区域内矿产资源的保护工作"⟩
theorem rule_82a48a07c49f_3 (e : Evidence) :
    review check_82a48a07c49f_3 e = .met ↔ fulfilled check_82a48a07c49f_3 e :=
  met_iff check_82a48a07c49f_3 e
example : tests check_82a48a07c49f_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十六条（节选）　少数民族人口较多地方的人民政府，在制定国民经济计划和社会发展规划时，应当征求民族工作部门的意见，
征求职责核对
-/
def check_07f843d22685_16 : Rule := ⟨"少数民族人口较多地方的人民政府，在制定国民经济计划和社会发展规划时，", .procedure, "征求", "民族工作部门的意见"⟩
theorem rule_07f843d22685_16 (e : Evidence) :
    review check_07f843d22685_16 e = .met ↔ fulfilled check_07f843d22685_16 e :=
  met_iff check_07f843d22685_16 e
example : tests check_07f843d22685_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第八条（节选）　工会应当加强自身建设，
加强工作力度核对
-/
def check_7ed7c9915be5_8 : Rule := ⟨"工会", .strengthen, "加强", "自身建设"⟩
theorem rule_7ed7c9915be5_8 (e : Evidence) :
    review check_7ed7c9915be5_8 e = .met ↔ fulfilled check_7ed7c9915be5_8 e :=
  met_iff check_7ed7c9915be5_8 e
example : tests check_7ed7c9915be5_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十一条（节选）　地方各级总工会应当推动平台企业、平台合作用工企业按照国家规定建立工会组织，
推动职责核对
-/
def check_7ed7c9915be5_11 : Rule := ⟨"地方各级总工会", .promotion, "推动", "平台企业、平台合作用工企业按照国家规定建立工会组织"⟩
theorem rule_7ed7c9915be5_11 (e : Evidence) :
    review check_7ed7c9915be5_11 e = .met ↔ fulfilled check_7ed7c9915be5_11 e :=
  met_iff check_7ed7c9915be5_11 e
example : tests check_7ed7c9915be5_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十二条（节选）　工会应当协助用人单位做好就业和困难职工帮扶工作，
协助职责核对
-/
def check_7ed7c9915be5_32 : Rule := ⟨"工会", .assistance, "协助", "用人单位做好就业和困难职工帮扶工作"⟩
theorem rule_7ed7c9915be5_32 (e : Evidence) :
    review check_7ed7c9915be5_32 e = .met ↔ fulfilled check_7ed7c9915be5_32 e :=
  met_iff check_7ed7c9915be5_32 e
example : tests check_7ed7c9915be5_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十四条（节选）　设区的市人民政府应当支持其管理的开发区设立行政审批部门，
支持职责核对
-/
def check_1674a4dea68b_14 : Rule := ⟨"设区的市人民政府", .assistance, "支持", "其管理的开发区设立行政审批部门"⟩
theorem rule_1674a4dea68b_14 (e : Evidence) :
    review check_1674a4dea68b_14 e = .met ↔ fulfilled check_1674a4dea68b_14 e :=
  met_iff check_1674a4dea68b_14 e
example : tests check_1674a4dea68b_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第四十四条（节选）　县级以上人民政府应当支持开发区引进培育关联度大、带动力强的龙头企业，
支持职责核对
-/
def check_1674a4dea68b_44 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "开发区引进培育关联度大、带动力强的龙头企业"⟩
theorem rule_1674a4dea68b_44 (e : Evidence) :
    review check_1674a4dea68b_44 e = .met ↔ fulfilled check_1674a4dea68b_44 e :=
  met_iff check_1674a4dea68b_44 e
example : tests check_1674a4dea68b_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第三十一条（节选）　省人民政府及工业和信息化、发展改革、科技等有关部门应当统筹电子信息制造业发展，
统筹职责核对
-/
def check_377cd21f679c_31 : Rule := ⟨"省人民政府及工业和信息化、发展改革、科技等有关部门", .coordination, "统筹", "电子信息制造业发展"⟩
theorem rule_377cd21f679c_31 (e : Evidence) :
    review check_377cd21f679c_31 e = .met ↔ fulfilled check_377cd21f679c_31 e :=
  met_iff check_377cd21f679c_31 e
example : tests check_377cd21f679c_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第六条（节选）　编制机场总体规划，应当征求当地人民政府及相关部门、驻场单位的意见。
征求职责核对
-/
def check_4f52c375c26f_6 : Rule := ⟨"编制机场总体规划，", .procedure, "征求", "当地人民政府及相关部门、驻场单位的意见"⟩
theorem rule_4f52c375c26f_6 (e : Evidence) :
    review check_4f52c375c26f_6 e = .met ↔ fulfilled check_4f52c375c26f_6 e :=
  met_iff check_4f52c375c26f_6 e
example : tests check_4f52c375c26f_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十三条（节选）　信鸽协会等相关社会组织应当协助做好机场周围鸟类危害防治工作。
协助职责核对
-/
def check_4f52c375c26f_13 : Rule := ⟨"信鸽协会等相关社会组织", .assistance, "协助", "做好机场周围鸟类危害防治工作"⟩
theorem rule_4f52c375c26f_13 (e : Evidence) :
    review check_4f52c375c26f_13 e = .met ↔ fulfilled check_4f52c375c26f_13 e :=
  met_iff check_4f52c375c26f_13 e
example : tests check_4f52c375c26f_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第十九条（节选）　有关部门在项目立项和规划编制中应当统筹考虑气候资源开发利用的可行性和气象灾害的风险性。
统筹职责核对
-/
def check_c040931188e8_19 : Rule := ⟨"有关部门在项目立项和规划编制中", .coordination, "统筹", "考虑气候资源开发利用的可行性和气象灾害的风险性"⟩
theorem rule_c040931188e8_19 (e : Evidence) :
    review check_c040931188e8_19 e = .met ↔ fulfilled check_c040931188e8_19 e :=
  met_iff check_c040931188e8_19 e
example : tests check_c040931188e8_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十条（节选）　气象灾害防御应急预案启动后，气象主管机构应当组织所属的气象台站对灾害性天气进行跟踪监测和全过程评估，
组织职责核对
-/
def check_c040931188e8_30 : Rule := ⟨"气象灾害防御应急预案启动后，气象主管机构", .coordination, "组织", "所属的气象台站对灾害性天气进行跟踪监测和全过程评估"⟩
theorem rule_c040931188e8_30 (e : Evidence) :
    review check_c040931188e8_30 e = .met ↔ fulfilled check_c040931188e8_30 e :=
  met_iff check_c040931188e8_30 e
example : tests check_c040931188e8_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十二条（节选）　使用财政资金的测绘项目以及其他项目中涉及测绘的，投资主管部门、财政部门在批准立项、安排项目预算前，应当征求本级测绘地理信息主管部门的意见，
征求职责核对
-/
def check_8d56befcd458_32 : Rule := ⟨"使用财政资金的测绘项目以及其他项目中涉及测绘的，投资主管部门、财政部门在批准立项、安排项目预算前，", .procedure, "征求", "本级测绘地理信息主管部门的意见"⟩
theorem rule_8d56befcd458_32 (e : Evidence) :
    review check_8d56befcd458_32 e = .met ↔ fulfilled check_8d56befcd458_32 e :=
  met_iff check_8d56befcd458_32 e
example : tests check_8d56befcd458_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第四十二条（节选）　县级以上人民政府应当组织测绘地理信息主管部门和有关部门推动省、市、县级基础地理信息时空数据库共建共享、联动更新；
组织职责核对
-/
def check_8d56befcd458_42 : Rule := ⟨"县级以上人民政府", .coordination, "组织", "测绘地理信息主管部门和有关部门推动省、市、县级基础地理信息时空数据库共建共享、联动更新"⟩
theorem rule_8d56befcd458_42 (e : Evidence) :
    review check_8d56befcd458_42 e = .met ↔ fulfilled check_8d56befcd458_42 e :=
  met_iff check_8d56befcd458_42 e
example : tests check_8d56befcd458_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第七条（节选）　全社会应当加强吸烟危害健康的宣传教育，
加强工作力度核对
-/
def check_c80d7d012819_7 : Rule := ⟨"全社会", .strengthen, "加强", "吸烟危害健康的宣传教育"⟩
theorem rule_c80d7d012819_7 (e : Evidence) :
    review check_c80d7d012819_7 e = .met ↔ fulfilled check_c80d7d012819_7 e :=
  met_iff check_c80d7d012819_7 e
example : tests check_c80d7d012819_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第二十六条（节选）　街道办事处、乡镇人民政府应当派员列席业主大会。
派员职责核对
-/
def check_f97e84ca3def_26 : Rule := ⟨"街道办事处、乡镇人民政府", .delegation, "派员", "列席业主大会"⟩
theorem rule_f97e84ca3def_26 (e : Evidence) :
    review check_f97e84ca3def_26 e = .met ↔ fulfilled check_f97e84ca3def_26 e :=
  met_iff check_f97e84ca3def_26 e
example : tests check_f97e84ca3def_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十八条（节选）　物业承接查验应当邀请县（市、区）人民政府物业管理行政主管部门、业主代表参加，
邀请职责核对
-/
def check_f97e84ca3def_48 : Rule := ⟨"物业承接查验", .procedure, "邀请", "县（市、区）人民政府物业管理行政主管部门、业主代表参加"⟩
theorem rule_f97e84ca3def_48 (e : Evidence) :
    review check_f97e84ca3def_48 e = .met ↔ fulfilled check_f97e84ca3def_48 e :=
  met_iff check_f97e84ca3def_48 e
example : tests check_f97e84ca3def_48 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十条（节选）　县（市、区）应当组织乡镇人民政府、街道办事处按照有关规定，
组织职责核对
-/
def check_414b8e932f98_20 : Rule := ⟨"县（市、区）", .coordination, "组织", "乡镇人民政府、街道办事处按照有关规定"⟩
theorem rule_414b8e932f98_20 (e : Evidence) :
    review check_414b8e932f98_20 e = .met ↔ fulfilled check_414b8e932f98_20 e :=
  met_iff check_414b8e932f98_20 e
example : tests check_414b8e932f98_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第六条（节选）　县级以上人民政府发展改革、科技、工业和信息化、农业农村、商务、市场监督管理、邮政管理等部门应当支持可循环、易回收、可降解替代材料和制品相关关键核心技术攻关和成果转化，
支持职责核对
-/
def check_ac3f254e8c13_6 : Rule := ⟨"县级以上人民政府发展改革、科技、工业和信息化、农业农村、商务、市场监督管理、邮政管理等部门", .assistance, "支持", "可循环、易回收、可降解替代材料和制品相关关键核心技术攻关和成果转化"⟩
theorem rule_ac3f254e8c13_6 (e : Evidence) :
    review check_ac3f254e8c13_6 e = .met ↔ fulfilled check_ac3f254e8c13_6 e :=
  met_iff check_ac3f254e8c13_6 e
example : tests check_ac3f254e8c13_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十二条（节选）　河南省科学院应当强化一体化服务功能，
加强工作力度核对
-/
def check_beedab703199_22 : Rule := ⟨"河南省科学院", .strengthen, "强化", "一体化服务功能"⟩
theorem rule_beedab703199_22 (e : Evidence) :
    review check_beedab703199_22 e = .met ↔ fulfilled check_beedab703199_22 e :=
  met_iff check_beedab703199_22 e
example : tests check_beedab703199_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第三十二条（节选）　河南省科学院应当推进科教融合，
推进职责核对
-/
def check_beedab703199_32 : Rule := ⟨"河南省科学院", .promotion, "推进", "科教融合"⟩
theorem rule_beedab703199_32 (e : Evidence) :
    review check_beedab703199_32 e = .met ↔ fulfilled check_beedab703199_32 e :=
  met_iff check_beedab703199_32 e
example : tests check_beedab703199_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第四十三条（节选）　县级以上人民政府应当支持粮食品牌建设，
支持职责核对
-/
def check_0ff8642d12ef_43 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "粮食品牌建设"⟩
theorem rule_0ff8642d12ef_43 (e : Evidence) :
    review check_0ff8642d12ef_43 e = .met ↔ fulfilled check_0ff8642d12ef_43 e :=
  met_iff check_0ff8642d12ef_43 e
example : tests check_0ff8642d12ef_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第十四条（节选）　用水强度未达到控制指标的行政区域，当地人民政府应当组织采取措施达标。
组织职责核对
-/
def check_4e4c26197269_14 : Rule := ⟨"用水强度未达到控制指标的行政区域，当地人民政府", .coordination, "组织", "采取措施达标"⟩
theorem rule_4e4c26197269_14 (e : Evidence) :
    review check_4e4c26197269_14 e = .met ↔ fulfilled check_4e4c26197269_14 e :=
  met_iff check_4e4c26197269_14 e
example : tests check_4e4c26197269_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三十五条（节选）　豫剧表演团体特殊岗位从业人员不适宜继续从事原岗位工作的，有关主管部门和豫剧表演团体应当加强转岗培训，
加强工作力度核对
-/
def check_53b46cfad359_35 : Rule := ⟨"豫剧表演团体特殊岗位从业人员不适宜继续从事原岗位工作的，有关主管部门和豫剧表演团体", .strengthen, "加强", "转岗培训"⟩
theorem rule_53b46cfad359_35 (e : Evidence) :
    review check_53b46cfad359_35 e = .met ↔ fulfilled check_53b46cfad359_35 e :=
  met_iff check_53b46cfad359_35 e
example : tests check_53b46cfad359_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第三十七条（节选）　地震重点监视防御区的省辖市、县（市、区）人民政府应当组织有关部门进行震害预测，
组织职责核对
-/
def check_8ce0bf711ffe_37 : Rule := ⟨"地震重点监视防御区的省辖市、县（市、区）人民政府", .coordination, "组织", "有关部门进行震害预测"⟩
theorem rule_8ce0bf711ffe_37 (e : Evidence) :
    review check_8ce0bf711ffe_37 e = .met ↔ fulfilled check_8ce0bf711ffe_37 e :=
  met_iff check_8ce0bf711ffe_37 e
example : tests check_8ce0bf711ffe_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第三十一条（节选）　县级以上人民政府在革命老区振兴发展工作中应当加强生态环境保护，
加强工作力度核对
-/
def check_55b46a71c163_31 : Rule := ⟨"县级以上人民政府在革命老区振兴发展工作中", .strengthen, "加强", "生态环境保护"⟩
theorem rule_55b46a71c163_31 (e : Evidence) :
    review check_55b46a71c163_31 e = .met ↔ fulfilled check_55b46a71c163_31 e :=
  met_iff check_55b46a71c163_31 e
example : tests check_55b46a71c163_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第四十五条（节选）　省人民政府及其有关部门应当支持革命老区所在地的设区的市、县级人民政府及有关部门结合国土空间规划编制工作，
支持职责核对
-/
def check_55b46a71c163_45 : Rule := ⟨"省人民政府及其有关部门", .assistance, "支持", "革命老区所在地的设区的市、县级人民政府及有关部门结合国土空间规划编制工作"⟩
theorem rule_55b46a71c163_45 (e : Evidence) :
    review check_55b46a71c163_45 e = .met ↔ fulfilled check_55b46a71c163_45 e :=
  met_iff check_55b46a71c163_45 e
example : tests check_55b46a71c163_45 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十六条（节选）　人民政府有关部门应当参加听取意见建议。
参加职责核对
-/
def check_cf2a0aa1c7dd_16 : Rule := ⟨"人民政府有关部门", .procedure, "参加", "听取意见建议"⟩
theorem rule_cf2a0aa1c7dd_16 (e : Evidence) :
    review check_cf2a0aa1c7dd_16 e = .met ↔ fulfilled check_cf2a0aa1c7dd_16 e :=
  met_iff check_cf2a0aa1c7dd_16 e
example : tests check_cf2a0aa1c7dd_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十四条（节选）　早市、夜市的开办者应当加强食品安全管理，
加强工作力度核对
-/
def check_a3d89c95c867_34 : Rule := ⟨"早市、夜市的开办者", .strengthen, "加强", "食品安全管理"⟩
theorem rule_a3d89c95c867_34 (e : Evidence) :
    review check_a3d89c95c867_34 e = .met ↔ fulfilled check_a3d89c95c867_34 e :=
  met_iff check_a3d89c95c867_34 e
example : tests check_a3d89c95c867_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第十五条（节选）　省级黄河河道主管机关应当配合国家相关部门做好黄河流域综合规划、黄河流域防洪规划等规划编制工作，
配合职责核对
-/
def check_af5bc69ebd3e_15 : Rule := ⟨"省级黄河河道主管机关", .assistance, "配合", "国家相关部门做好黄河流域综合规划、黄河流域防洪规划等规划编制工作"⟩
theorem rule_af5bc69ebd3e_15 (e : Evidence) :
    review check_af5bc69ebd3e_15 e = .met ↔ fulfilled check_af5bc69ebd3e_15 e :=
  met_iff check_af5bc69ebd3e_15 e
example : tests check_af5bc69ebd3e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十八条（节选）　在紧急防汛期，防汛指挥机构应当组织动员本地各有关单位和个人投入防汛工作。
组织职责核对
-/
def check_ae42efeacc0d_28 : Rule := ⟨"在紧急防汛期，防汛指挥机构", .coordination, "组织", "动员本地各有关单位和个人投入防汛工作"⟩
theorem rule_ae42efeacc0d_28 (e : Evidence) :
    review check_ae42efeacc0d_28 e = .met ↔ fulfilled check_ae42efeacc0d_28 e :=
  met_iff check_ae42efeacc0d_28 e
example : tests check_ae42efeacc0d_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十四条（节选）　实验区应当统筹产业布局、人口分布、资源利用和基础设施建设，
统筹职责核对
-/
def check_06a9b1e47c9b_14 : Rule := ⟨"实验区", .coordination, "统筹", "产业布局、人口分布、资源利用和基础设施建设"⟩
theorem rule_06a9b1e47c9b_14 (e : Evidence) :
    review check_06a9b1e47c9b_14 e = .met ↔ fulfilled check_06a9b1e47c9b_14 e :=
  met_iff check_06a9b1e47c9b_14 e
example : tests check_06a9b1e47c9b_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十八条（节选）　省、市级财政应当加大对实验区转移支付和投入力度，
加强工作力度核对
-/
def check_06a9b1e47c9b_38 : Rule := ⟨"省、市级财政", .strengthen, "加大", "对实验区转移支付和投入力度"⟩
theorem rule_06a9b1e47c9b_38 (e : Evidence) :
    review check_06a9b1e47c9b_38 e = .met ↔ fulfilled check_06a9b1e47c9b_38 e :=
  met_iff check_06a9b1e47c9b_38 e
example : tests check_06a9b1e47c9b_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十六条（节选）　实验区应当统筹推进空中、陆上、网上、海上丝绸之路建设，
统筹推进职责核对
-/
def check_06a9b1e47c9b_46 : Rule := ⟨"实验区", .combined, "统筹推进", "空中、陆上、网上、海上丝绸之路建设"⟩
theorem rule_06a9b1e47c9b_46 (e : Evidence) :
    review check_06a9b1e47c9b_46 e = .met ↔ fulfilled check_06a9b1e47c9b_46 e :=
  met_iff check_06a9b1e47c9b_46 e
example : tests check_06a9b1e47c9b_46 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十八条（节选）　实验区应当加强知识产权保护，
加强工作力度核对
-/
def check_06a9b1e47c9b_58 : Rule := ⟨"实验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_06a9b1e47c9b_58 (e : Evidence) :
    review check_06a9b1e47c9b_58 e = .met ↔ fulfilled check_06a9b1e47c9b_58 e :=
  met_iff check_06a9b1e47c9b_58 e
example : tests check_06a9b1e47c9b_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十一条（节选）　自主创新示范区应当推进科技服务、知识产权服务、金融服务、商贸服务、文化服务和社会服务等领域扩大开放，
推进职责核对
-/
def check_031ee4911312_31 : Rule := ⟨"自主创新示范区", .promotion, "推进", "科技服务、知识产权服务、金融服务、商贸服务、文化服务和社会服务等领域扩大开放"⟩
theorem rule_031ee4911312_31 (e : Evidence) :
    review check_031ee4911312_31 e = .met ↔ fulfilled check_031ee4911312_31 e :=
  met_iff check_031ee4911312_31 e
example : tests check_031ee4911312_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十八条（节选）　自主创新示范区应当加大科技型企业培育力度，
加强工作力度核对
-/
def check_031ee4911312_48 : Rule := ⟨"自主创新示范区", .strengthen, "加大", "科技型企业培育力度"⟩
theorem rule_031ee4911312_48 (e : Evidence) :
    review check_031ee4911312_48 e = .met ↔ fulfilled check_031ee4911312_48 e :=
  met_iff check_031ee4911312_48 e
example : tests check_031ee4911312_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十一条（节选）　自主创新示范区应当加强知识产权保护力度，
加强工作力度核对
-/
def check_031ee4911312_61 : Rule := ⟨"自主创新示范区", .strengthen, "加强", "知识产权保护力度"⟩
theorem rule_031ee4911312_61 (e : Evidence) :
    review check_031ee4911312_61 e = .met ↔ fulfilled check_031ee4911312_61 e :=
  met_iff check_031ee4911312_61 e
example : tests check_031ee4911312_61 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
