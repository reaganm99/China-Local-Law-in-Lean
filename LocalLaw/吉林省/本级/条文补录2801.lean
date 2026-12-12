import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第五条（节选）　保护区所在市、县(市)、乡(镇)人民政府及有关部门应当配合保护区管理局做好保护区的保护、建设和管理工作。
配合职责核对
-/
def check_812a4f9f750c_5 : Rule := ⟨"保护区所在市、县(市)、乡(镇)人民政府及有关部门", .assistance, "配合", "保护区管理局做好保护区的保护、建设和管理工作"⟩
theorem rule_812a4f9f750c_5 (e : Evidence) :
    review check_812a4f9f750c_5 e = .met ↔ fulfilled check_812a4f9f750c_5 e :=
  met_iff check_812a4f9f750c_5 e
example : tests check_812a4f9f750c_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第二十五条（节选）　各级人民政府应当统筹推进农产品初加工、精深加工、综合利用加工协调发展，
统筹推进职责核对
-/
def check_445e192f3103_25 : Rule := ⟨"各级人民政府", .combined, "统筹推进", "农产品初加工、精深加工、综合利用加工协调发展"⟩
theorem rule_445e192f3103_25 (e : Evidence) :
    review check_445e192f3103_25 e = .met ↔ fulfilled check_445e192f3103_25 e :=
  met_iff check_445e192f3103_25 e
example : tests check_445e192f3103_25 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十七条（节选）　乡镇人民政府和街道办事处应当加强对综合行政执法工作的评议考核，
加强工作力度核对
-/
def check_d04c90d55be5_47 : Rule := ⟨"乡镇人民政府和街道办事处", .strengthen, "加强", "对综合行政执法工作的评议考核"⟩
theorem rule_d04c90d55be5_47 (e : Evidence) :
    review check_d04c90d55be5_47 e = .met ↔ fulfilled check_d04c90d55be5_47 e :=
  met_iff check_d04c90d55be5_47 e
example : tests check_d04c90d55be5_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第三十六条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府应当鼓励和支持推广、应用人参及其产品的标准化生产，
鼓励支持职责核对
-/
def check_2e4d9cf7473b_36 : Rule := ⟨"省人民政府和有关的市（州）、县（市、区）人民政府", .combined, "鼓励和支持", "推广、应用人参及其产品的标准化生产"⟩
theorem rule_2e4d9cf7473b_36 (e : Evidence) :
    review check_2e4d9cf7473b_36 e = .met ↔ fulfilled check_2e4d9cf7473b_36 e :=
  met_iff check_2e4d9cf7473b_36 e
example : tests check_2e4d9cf7473b_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十八条（节选）　常委会分组审议时，提请机关应当派人到会听取意见，
派员职责核对
-/
def check_9dd387639822_28 : Rule := ⟨"常委会分组审议时，提请机关", .delegation, "派人", "到会听取意见"⟩
theorem rule_9dd387639822_28 (e : Evidence) :
    review check_9dd387639822_28 e = .met ↔ fulfilled check_9dd387639822_28 e :=
  met_iff check_9dd387639822_28 e
example : tests check_9dd387639822_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第二十九条（节选）　省人大人事代表选举委员会审议省高级人民法院院长、省人民检察院检察长提请的人事任免案时，提请机关应当派人到会作说明，
派员职责核对
-/
def check_9dd387639822_29 : Rule := ⟨"省人大人事代表选举委员会审议省高级人民法院院长、省人民检察院检察长提请的人事任免案时，提请机关", .delegation, "派人", "到会作说明"⟩
theorem rule_9dd387639822_29 (e : Evidence) :
    review check_9dd387639822_29 e = .met ↔ fulfilled check_9dd387639822_29 e :=
  met_iff check_9dd387639822_29 e
example : tests check_9dd387639822_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十一条（节选）　政府设立的研究开发机构、高等院校应当加强对科技成果转化的管理、组织、协调，
加强工作力度核对
-/
def check_4624ad00a18e_21 : Rule := ⟨"政府设立的研究开发机构、高等院校", .strengthen, "加强", "对科技成果转化的管理、组织、协调"⟩
theorem rule_4624ad00a18e_21 (e : Evidence) :
    review check_4624ad00a18e_21 e = .met ↔ fulfilled check_4624ad00a18e_21 e :=
  met_iff check_4624ad00a18e_21 e
example : tests check_4624ad00a18e_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第八条（节选）　广播、电视、报刊、互联网站等大众传播媒体应当加强对全民健身的宣传，
加强工作力度核对
-/
def check_1924b68527be_8 : Rule := ⟨"广播、电视、报刊、互联网站等大众传播媒体", .strengthen, "加强", "对全民健身的宣传"⟩
theorem rule_1924b68527be_8 (e : Evidence) :
    review check_1924b68527be_8 e = .met ↔ fulfilled check_1924b68527be_8 e :=
  met_iff check_1924b68527be_8 e
example : tests check_1924b68527be_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第八条（节选）　编制国民经济和社会发展规划、国土空间规划，涉及公路规划的内容，应当征求同级交通运输主管部门的意见。
征求职责核对
-/
def check_7a7bb120f123_8 : Rule := ⟨"编制国民经济和社会发展规划、国土空间规划，涉及公路规划的内容，", .procedure, "征求", "同级交通运输主管部门的意见"⟩
theorem rule_7a7bb120f123_8 (e : Evidence) :
    review check_7a7bb120f123_8 e = .met ↔ fulfilled check_7a7bb120f123_8 e :=
  met_iff check_7a7bb120f123_8 e
example : tests check_7a7bb120f123_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十一条（节选）　广播、电视、报刊、网络等应当加强对养老服务的公益宣传。
加强工作力度核对
-/
def check_7b8e5a0b6768_11 : Rule := ⟨"广播、电视、报刊、网络等", .strengthen, "加强", "对养老服务的公益宣传"⟩
theorem rule_7b8e5a0b6768_11 (e : Evidence) :
    review check_7b8e5a0b6768_11 e = .met ↔ fulfilled check_7b8e5a0b6768_11 e :=
  met_iff check_7b8e5a0b6768_11 e
example : tests check_7b8e5a0b6768_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第六条（节选）　各级人民政府及其有关部门、新闻媒体应当加强农村供水安全、节约用水、用水卫生和水源保护宣传工作。
加强工作力度核对
-/
def check_14a4fb4679e8_6 : Rule := ⟨"各级人民政府及其有关部门、新闻媒体", .strengthen, "加强", "农村供水安全、节约用水、用水卫生和水源保护宣传工作"⟩
theorem rule_14a4fb4679e8_6 (e : Evidence) :
    review check_14a4fb4679e8_6 e = .met ↔ fulfilled check_14a4fb4679e8_6 e :=
  met_iff check_14a4fb4679e8_6 e
example : tests check_14a4fb4679e8_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第十二条（节选）　居（村）民委员会、企业事业单位、社会组织等应当协助开展反家庭暴力知识培训。
协助职责核对
-/
def check_11c9488d5318_12 : Rule := ⟨"居（村）民委员会、企业事业单位、社会组织等", .assistance, "协助", "开展反家庭暴力知识培训"⟩
theorem rule_11c9488d5318_12 (e : Evidence) :
    review check_11c9488d5318_12 e = .met ↔ fulfilled check_11c9488d5318_12 e :=
  met_iff check_11c9488d5318_12 e
example : tests check_11c9488d5318_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840c79b004b
原文节选
第四条（节选）　国防教育应当引导公民树立维护国家主权、安全和发展利益的观念，
引导职责核对
-/
def check_d7341324dec9_4 : Rule := ⟨"国防教育", .promotion, "引导", "公民树立维护国家主权、安全和发展利益的观念"⟩
theorem rule_d7341324dec9_4 (e : Evidence) :
    review check_d7341324dec9_4 e = .met ↔ fulfilled check_d7341324dec9_4 e :=
  met_iff check_d7341324dec9_4 e
example : tests check_d7341324dec9_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十四条（节选）　县（市）、乡（镇）人民政府应当组织农村集体经济组织，
组织职责核对
-/
def check_818527fe48c0_24 : Rule := ⟨"县（市）、乡（镇）人民政府", .coordination, "组织", "农村集体经济组织"⟩
theorem rule_818527fe48c0_24 (e : Evidence) :
    review check_818527fe48c0_24 e = .met ↔ fulfilled check_818527fe48c0_24 e :=
  met_iff check_818527fe48c0_24 e
example : tests check_818527fe48c0_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cd18224d19e5_17 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cd18224d19e5_17 (e : Evidence) :
    review check_cd18224d19e5_17 e = .met ↔ fulfilled check_cd18224d19e5_17 e :=
  met_iff check_cd18224d19e5_17 e
example : tests check_cd18224d19e5_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十三条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_cd18224d19e5_33 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_cd18224d19e5_33 (e : Evidence) :
    review check_cd18224d19e5_33 e = .met ↔ fulfilled check_cd18224d19e5_33 e :=
  met_iff check_cd18224d19e5_33 e
example : tests check_cd18224d19e5_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十二条（节选）　常务委员会分组审议报请批准的地方性法规时，报请机关应当派人听取意见，
派员职责核对
-/
def check_cd18224d19e5_52 : Rule := ⟨"常务委员会分组审议报请批准的地方性法规时，报请机关", .delegation, "派人", "听取意见"⟩
theorem rule_cd18224d19e5_52 (e : Evidence) :
    review check_cd18224d19e5_52 e = .met ↔ fulfilled check_cd18224d19e5_52 e :=
  met_iff check_cd18224d19e5_52 e
example : tests check_cd18224d19e5_52 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十三条（节选）　地质灾害易发区的县（市、区）、乡（镇）、村应当加强地质灾害的群测群防工作。
加强工作力度核对
-/
def check_2d8205710ad5_23 : Rule := ⟨"地质灾害易发区的县（市、区）、乡（镇）、村", .strengthen, "加强", "地质灾害的群测群防工作"⟩
theorem rule_2d8205710ad5_23 (e : Evidence) :
    review check_2d8205710ad5_23 e = .met ↔ fulfilled check_2d8205710ad5_23 e :=
  met_iff check_2d8205710ad5_23 e
example : tests check_2d8205710ad5_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第三十九条（节选）　设区的市、县级人民政府应当组织制定城镇饮用水安全突发事件应急预案，
组织职责核对
-/
def check_38d11e89674b_39 : Rule := ⟨"设区的市、县级人民政府", .coordination, "组织", "制定城镇饮用水安全突发事件应急预案"⟩
theorem rule_38d11e89674b_39 (e : Evidence) :
    review check_38d11e89674b_39 e = .met ↔ fulfilled check_38d11e89674b_39 e :=
  met_iff check_38d11e89674b_39 e
example : tests check_38d11e89674b_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十八条（节选）　各级人民政府及有关部门，法人和其他组织应当加强数据安全教育培训，
加强工作力度核对
-/
def check_d64efb7df639_78 : Rule := ⟨"各级人民政府及有关部门，法人和其他组织", .strengthen, "加强", "数据安全教育培训"⟩
theorem rule_d64efb7df639_78 (e : Evidence) :
    review check_d64efb7df639_78 e = .met ↔ fulfilled check_d64efb7df639_78 e :=
  met_iff check_d64efb7df639_78 e
example : tests check_d64efb7df639_78 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第八十四条（节选）　行政机关、公共企事业单位以及其他数据处理者应当加强风险监测，
加强工作力度核对
-/
def check_d64efb7df639_84 : Rule := ⟨"行政机关、公共企事业单位以及其他数据处理者", .strengthen, "加强", "风险监测"⟩
theorem rule_d64efb7df639_84 (e : Evidence) :
    review check_d64efb7df639_84 e = .met ↔ fulfilled check_d64efb7df639_84 e :=
  met_iff check_d64efb7df639_84 e
example : tests check_d64efb7df639_84 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十九条（节选）　市（州）、县（市）人民政府在燃煤供热地区，应当推进热电联产和集中供热，
推进职责核对
-/
def check_0ca52f429a69_29 : Rule := ⟨"市（州）、县（市）人民政府在燃煤供热地区，", .promotion, "推进", "热电联产和集中供热"⟩
theorem rule_0ca52f429a69_29 (e : Evidence) :
    review check_0ca52f429a69_29 e = .met ↔ fulfilled check_0ca52f429a69_29 e :=
  met_iff check_0ca52f429a69_29 e
example : tests check_0ca52f429a69_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第九条（节选）　制定涉及妇女权益重大问题的地方性法规、规章、规范性文件和公共政策，应当听取同级妇女联合会的意见。
听取职责核对
-/
def check_f642563e0525_9 : Rule := ⟨"制定涉及妇女权益重大问题的地方性法规、规章、规范性文件和公共政策，", .procedure, "听取", "同级妇女联合会的意见"⟩
theorem rule_f642563e0525_9 (e : Evidence) :
    review check_f642563e0525_9 e = .met ↔ fulfilled check_f642563e0525_9 e :=
  met_iff check_f642563e0525_9 e
example : tests check_f642563e0525_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第三条（节选）　用人单位应当支持工会依法开展工作。
支持职责核对
-/
def check_bef7a32f49c4_3 : Rule := ⟨"用人单位", .assistance, "支持", "工会依法开展工作"⟩
theorem rule_bef7a32f49c4_3 (e : Evidence) :
    review check_bef7a32f49c4_3 e = .met ↔ fulfilled check_bef7a32f49c4_3 e :=
  met_iff check_bef7a32f49c4_3 e
example : tests check_bef7a32f49c4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十四条（节选）　工会应当协助政府组织职业技能培训、岗位推介服务，
协助职责核对
-/
def check_bef7a32f49c4_24 : Rule := ⟨"工会", .assistance, "协助", "政府组织职业技能培训、岗位推介服务"⟩
theorem rule_bef7a32f49c4_24 (e : Evidence) :
    review check_bef7a32f49c4_24 e = .met ↔ fulfilled check_bef7a32f49c4_24 e :=
  met_iff check_bef7a32f49c4_24 e
example : tests check_bef7a32f49c4_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十一条（节选）　各级人民政府应当鼓励和支持归侨、侨眷兴办公益事业，
鼓励支持职责核对
-/
def check_76896c41a232_11 : Rule := ⟨"各级人民政府", .combined, "鼓励和支持", "归侨、侨眷兴办公益事业"⟩
theorem rule_76896c41a232_11 (e : Evidence) :
    review check_76896c41a232_11 e = .met ↔ fulfilled check_76896c41a232_11 e :=
  met_iff check_76896c41a232_11 e
example : tests check_76896c41a232_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织应当加强经济、政治、文化、社会、生态文明等活动直接形成的各类专业档案的管理。
加强工作力度核对
-/
def check_beb67fa0e75a_20 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "加强", "经济、政治、文化、社会、生态文明等活动直接形成的各类专业档案的管理"⟩
theorem rule_beb67fa0e75a_20 (e : Evidence) :
    review check_beb67fa0e75a_20 e = .met ↔ fulfilled check_beb67fa0e75a_20 e :=
  met_iff check_beb67fa0e75a_20 e
example : tests check_beb67fa0e75a_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第九条（节选）　省、辖有自治县的市人民政府在制定国民经济和社会发展计划、规划时，应当听取民族自治地方和民族工作部门的意见，
听取职责核对
-/
def check_a412bed22c86_9 : Rule := ⟨"省、辖有自治县的市人民政府在制定国民经济和社会发展计划、规划时，", .procedure, "听取", "民族自治地方和民族工作部门的意见"⟩
theorem rule_a412bed22c86_9 (e : Evidence) :
    review check_a412bed22c86_9 e = .met ↔ fulfilled check_a412bed22c86_9 e :=
  met_iff check_a412bed22c86_9 e
example : tests check_a412bed22c86_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十五条（节选）　省、辖有自治县的市人民政府应当支持民族自治地方合理开发利用当地的矿产资源。
支持职责核对
-/
def check_a412bed22c86_15 : Rule := ⟨"省、辖有自治县的市人民政府", .assistance, "支持", "民族自治地方合理开发利用当地的矿产资源"⟩
theorem rule_a412bed22c86_15 (e : Evidence) :
    review check_a412bed22c86_15 e = .met ↔ fulfilled check_a412bed22c86_15 e :=
  met_iff check_a412bed22c86_15 e
example : tests check_a412bed22c86_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十六条（节选）　省、辖有自治县的市人民政府应当加大对民族自治地方生态建设和环境保护的投入，
加强工作力度核对
-/
def check_a412bed22c86_16 : Rule := ⟨"省、辖有自治县的市人民政府", .strengthen, "加大", "对民族自治地方生态建设和环境保护的投入"⟩
theorem rule_a412bed22c86_16 (e : Evidence) :
    review check_a412bed22c86_16 e = .met ↔ fulfilled check_a412bed22c86_16 e :=
  met_iff check_a412bed22c86_16 e
example : tests check_a412bed22c86_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十一条（节选）　省、辖有自治县的市人民政府应当支持民族自治地方普及科学知识，
支持职责核对
-/
def check_a412bed22c86_21 : Rule := ⟨"省、辖有自治县的市人民政府", .assistance, "支持", "民族自治地方普及科学知识"⟩
theorem rule_a412bed22c86_21 (e : Evidence) :
    review check_a412bed22c86_21 e = .met ↔ fulfilled check_a412bed22c86_21 e :=
  met_iff check_a412bed22c86_21 e
example : tests check_a412bed22c86_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第二十五条（节选）　省、辖有自治县的市人民政府应当加大对民族自治地方公共卫生体系建设的资金投入和技术支持，
加强工作力度核对
-/
def check_a412bed22c86_25 : Rule := ⟨"省、辖有自治县的市人民政府", .strengthen, "加大", "对民族自治地方公共卫生体系建设的资金投入和技术支持"⟩
theorem rule_a412bed22c86_25 (e : Evidence) :
    review check_a412bed22c86_25 e = .met ↔ fulfilled check_a412bed22c86_25 e :=
  met_iff check_a412bed22c86_25 e
example : tests check_a412bed22c86_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处和社区居民委员会应当配合有关部门做好就业政策宣传、就业失业人员统计等促进就业基础工作。
配合职责核对
-/
def check_e90f7417c287_9 : Rule := ⟨"乡（镇）人民政府、街道办事处和社区居民委员会", .assistance, "配合", "有关部门做好就业政策宣传、就业失业人员统计等促进就业基础工作"⟩
theorem rule_e90f7417c287_9 (e : Evidence) :
    review check_e90f7417c287_9 e = .met ↔ fulfilled check_e90f7417c287_9 e :=
  met_iff check_e90f7417c287_9 e
example : tests check_e90f7417c287_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第十二条（节选）　国家机关、社会团体和企业事业单位，应当加强散居少数民族干部和专业技术人才的培养、选拔和使用。
加强工作力度核对
-/
def check_510bd08061f5_12 : Rule := ⟨"国家机关、社会团体和企业事业单位，", .strengthen, "加强", "散居少数民族干部和专业技术人才的培养、选拔和使用"⟩
theorem rule_510bd08061f5_12 (e : Evidence) :
    review check_510bd08061f5_12 e = .met ↔ fulfilled check_510bd08061f5_12 e :=
  met_iff check_510bd08061f5_12 e
example : tests check_510bd08061f5_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第二十五条（节选）　学校、幼儿园应当加强对教职员工和未成年人的安全教育，
加强工作力度核对
-/
def check_b606c4ec4455_25 : Rule := ⟨"学校、幼儿园", .strengthen, "加强", "对教职员工和未成年人的安全教育"⟩
theorem rule_b606c4ec4455_25 (e : Evidence) :
    review check_b606c4ec4455_25 e = .met ↔ fulfilled check_b606c4ec4455_25 e :=
  met_iff check_b606c4ec4455_25 e
example : tests check_b606c4ec4455_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十二条（节选）　林业和草原主管部门，应当指导农村集体经济组织和其他经营森林的国营单位编制森林经营方案。
指导职责核对
-/
def check_686679d1da66_12 : Rule := ⟨"林业和草原主管部门，", .assistance, "指导", "农村集体经济组织和其他经营森林的国营单位编制森林经营方案"⟩
theorem rule_686679d1da66_12 (e : Evidence) :
    review check_686679d1da66_12 e = .met ↔ fulfilled check_686679d1da66_12 e :=
  met_iff check_686679d1da66_12 e
example : tests check_686679d1da66_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第四条（节选）　铸牢中华民族共同体意识，应当引导各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，
引导职责核对
-/
def check_a981f432ac65_4 : Rule := ⟨"铸牢中华民族共同体意识，", .promotion, "引导", "各族人民牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念"⟩
theorem rule_a981f432ac65_4 (e : Evidence) :
    review check_a981f432ac65_4 e = .met ↔ fulfilled check_a981f432ac65_4 e :=
  met_iff check_a981f432ac65_4 e
example : tests check_a981f432ac65_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第五条（节选）　推进中华民族共同体建设，应当统筹经济、政治、文化、社会和生态文明建设，
统筹职责核对
-/
def check_a981f432ac65_5 : Rule := ⟨"推进中华民族共同体建设，", .coordination, "统筹", "经济、政治、文化、社会和生态文明建设"⟩
theorem rule_a981f432ac65_5 (e : Evidence) :
    review check_a981f432ac65_5 e = .met ↔ fulfilled check_a981f432ac65_5 e :=
  met_iff check_a981f432ac65_5 e
example : tests check_a981f432ac65_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十五条（节选）　气象灾害应急预案启动后，气象主管机构应当组织所属的气象台站加强对气象灾害的监测和评估，
组织职责核对
-/
def check_fa80754e2ce7_45 : Rule := ⟨"气象灾害应急预案启动后，气象主管机构", .coordination, "组织", "所属的气象台站加强对气象灾害的监测和评估"⟩
theorem rule_fa80754e2ce7_45 (e : Evidence) :
    review check_fa80754e2ce7_45 e = .met ↔ fulfilled check_fa80754e2ce7_45 e :=
  met_iff check_fa80754e2ce7_45 e
example : tests check_fa80754e2ce7_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十八条（节选）　节假日、赶集日等渡运繁忙时段，渡口管理者和经营者以及乡（镇）人民政府、交通运输主管部门，应当加强对渡运秩序的维护，
加强工作力度核对
-/
def check_b768892dad70_28 : Rule := ⟨"节假日、赶集日等渡运繁忙时段，渡口管理者和经营者以及乡（镇）人民政府、交通运输主管部门，", .strengthen, "加强", "对渡运秩序的维护"⟩
theorem rule_b768892dad70_28 (e : Evidence) :
    review check_b768892dad70_28 e = .met ↔ fulfilled check_b768892dad70_28 e :=
  met_iff check_b768892dad70_28 e
example : tests check_b768892dad70_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第十二条（节选）　县级以上人民政府及其测绘地理信息主管部门和其他有关部门，应当加强数字区域地理空间信息框架、地理信息公共服务平台的建设和管理，
加强工作力度核对
-/
def check_6d08c8f9923f_12 : Rule := ⟨"县级以上人民政府及其测绘地理信息主管部门和其他有关部门，", .strengthen, "加强", "数字区域地理空间信息框架、地理信息公共服务平台的建设和管理"⟩
theorem rule_6d08c8f9923f_12 (e : Evidence) :
    review check_6d08c8f9923f_12 e = .met ↔ fulfilled check_6d08c8f9923f_12 e :=
  met_iff check_6d08c8f9923f_12 e
example : tests check_6d08c8f9923f_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第六条（节选）　各级人民政府及新闻媒体应当加强尊重少数民族风俗习惯的宣传教育工作。
加强工作力度核对
-/
def check_218f4dce1bfa_6 : Rule := ⟨"各级人民政府及新闻媒体", .strengthen, "加强", "尊重少数民族风俗习惯的宣传教育工作"⟩
theorem rule_218f4dce1bfa_6 (e : Evidence) :
    review check_218f4dce1bfa_6 e = .met ↔ fulfilled check_218f4dce1bfa_6 e :=
  met_iff check_218f4dce1bfa_6 e
example : tests check_218f4dce1bfa_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第三十四条（节选）　人民法院应当推进知识产权案件审判繁简分流，
推进职责核对
-/
def check_ac3a896e93af_34 : Rule := ⟨"人民法院", .promotion, "推进", "知识产权案件审判繁简分流"⟩
theorem rule_ac3a896e93af_34 (e : Evidence) :
    review check_ac3a896e93af_34 e = .met ↔ fulfilled check_ac3a896e93af_34 e :=
  met_iff check_ac3a896e93af_34 e
example : tests check_ac3a896e93af_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第五条（节选）　勘查、开采矿产资源必须加强地质环境保护与监测、地质灾害防治、水土保持、土地复垦和矿山环境保护工作。
加强工作力度核对
-/
def check_14d6367da2ce_5 : Rule := ⟨"勘查、开采矿产资源", .strengthen, "加强", "地质环境保护与监测、地质灾害防治、水土保持、土地复垦和矿山环境保护工作"⟩
theorem rule_14d6367da2ce_5 (e : Evidence) :
    review check_14d6367da2ce_5 e = .met ↔ fulfilled check_14d6367da2ce_5 e :=
  met_iff check_14d6367da2ce_5 e
example : tests check_14d6367da2ce_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十条（节选）　科协应当协同有关部门、人民团体，
协同职责核对
-/
def check_574836463789_20 : Rule := ⟨"科协", .coordination, "协同", "有关部门、人民团体"⟩
theorem rule_574836463789_20 (e : Evidence) :
    review check_574836463789_20 e = .met ↔ fulfilled check_574836463789_20 e :=
  met_iff check_574836463789_20 e
example : tests check_574836463789_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十九条（节选）　新闻出版、广播电视、教育、文化等部门应当支持科协开展科学技术宣传普及活动，
支持职责核对
-/
def check_574836463789_29 : Rule := ⟨"新闻出版、广播电视、教育、文化等部门", .assistance, "支持", "科协开展科学技术宣传普及活动"⟩
theorem rule_574836463789_29 (e : Evidence) :
    review check_574836463789_29 e = .met ↔ fulfilled check_574836463789_29 e :=
  met_iff check_574836463789_29 e
example : tests check_574836463789_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第七条（节选）　报刊、广播、电视等新闻媒体和网络服务提供者应当加强对红十字事业的宣传报道，
加强工作力度核对
-/
def check_bdbe34b4f9a2_7 : Rule := ⟨"报刊、广播、电视等新闻媒体和网络服务提供者", .strengthen, "加强", "对红十字事业的宣传报道"⟩
theorem rule_bdbe34b4f9a2_7 (e : Evidence) :
    review check_bdbe34b4f9a2_7 e = .met ↔ fulfilled check_bdbe34b4f9a2_7 e :=
  met_iff check_bdbe34b4f9a2_7 e
example : tests check_bdbe34b4f9a2_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十二条（节选）　党史、文化和旅游、档案、地方志、高校、党校（行政学院）、哲学社会科学等部门和单位，应当统筹研究力量，
统筹职责核对
-/
def check_72d025b3457e_32 : Rule := ⟨"党史、文化和旅游、档案、地方志、高校、党校（行政学院）、哲学社会科学等部门和单位，", .coordination, "统筹", "研究力量"⟩
theorem rule_72d025b3457e_32 (e : Evidence) :
    review check_72d025b3457e_32 e = .met ↔ fulfilled check_72d025b3457e_32 e :=
  met_iff check_72d025b3457e_32 e
example : tests check_72d025b3457e_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十二条（节选）　县级以上人民政府统计机构和有关部门以及乡镇人民政府、街道办事处应当加强统计信息管理，
加强工作力度核对
-/
def check_b0296096f321_22 : Rule := ⟨"县级以上人民政府统计机构和有关部门以及乡镇人民政府、街道办事处", .strengthen, "加强", "统计信息管理"⟩
theorem rule_b0296096f321_22 (e : Evidence) :
    review check_b0296096f321_22 e = .met ↔ fulfilled check_b0296096f321_22 e :=
  met_iff check_b0296096f321_22 e
example : tests check_b0296096f321_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第二十七条（节选）　村民委员会、农村集体经济组织及从事农业生产的农民专业合作社，应当组织开展耕地质量保护宣传和指导工作，
组织开展职责核对
-/
def check_aed8d7f8c4bc_27 : Rule := ⟨"村民委员会、农村集体经济组织及从事农业生产的农民专业合作社，", .combined, "组织开展", "耕地质量保护宣传和指导工作"⟩
theorem rule_aed8d7f8c4bc_27 (e : Evidence) :
    review check_aed8d7f8c4bc_27 e = .met ↔ fulfilled check_aed8d7f8c4bc_27 e :=
  met_iff check_aed8d7f8c4bc_27 e
example : tests check_aed8d7f8c4bc_27 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十二条（节选）　有关行政部门、行业主管部门应当推进学校和企业诚信体系建设，
推进职责核对
-/
def check_0cf2fb8e93ea_32 : Rule := ⟨"有关行政部门、行业主管部门", .promotion, "推进", "学校和企业诚信体系建设"⟩
theorem rule_0cf2fb8e93ea_32 (e : Evidence) :
    review check_0cf2fb8e93ea_32 e = .met ↔ fulfilled check_0cf2fb8e93ea_32 e :=
  met_iff check_0cf2fb8e93ea_32 e
example : tests check_0cf2fb8e93ea_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第六条（节选）　负责职业教育管理工作的部门，应当统筹规划初等、中等、高等职业学校教育和初级、中级、高级职业培训的发展，
统筹职责核对
-/
def check_828c7e744b38_6 : Rule := ⟨"负责职业教育管理工作的部门，", .coordination, "统筹", "规划初等、中等、高等职业学校教育和初级、中级、高级职业培训的发展"⟩
theorem rule_828c7e744b38_6 (e : Evidence) :
    review check_828c7e744b38_6 e = .met ↔ fulfilled check_828c7e744b38_6 e :=
  met_iff check_828c7e744b38_6 e
example : tests check_828c7e744b38_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第十五条（节选）　政府有关部门以及职业学校、职业培训机构的举办者应当加强职业教育生产实习基地建设。
加强工作力度核对
-/
def check_828c7e744b38_15 : Rule := ⟨"政府有关部门以及职业学校、职业培训机构的举办者", .strengthen, "加强", "职业教育生产实习基地建设"⟩
theorem rule_828c7e744b38_15 (e : Evidence) :
    review check_828c7e744b38_15 e = .met ↔ fulfilled check_828c7e744b38_15 e :=
  met_iff check_828c7e744b38_15 e
example : tests check_828c7e744b38_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第十九条（节选）　用水户应当加强计划用水管理，
加强工作力度核对
-/
def check_79cf5b887d7a_19 : Rule := ⟨"用水户", .strengthen, "加强", "计划用水管理"⟩
theorem rule_79cf5b887d7a_19 (e : Evidence) :
    review check_79cf5b887d7a_19 e = .met ↔ fulfilled check_79cf5b887d7a_19 e :=
  met_iff check_79cf5b887d7a_19 e
example : tests check_79cf5b887d7a_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第三十六条（节选）　公共供水企业、自建设施供水的单位及用水设施产权单位，应当加强供水、用水设施管理，
加强工作力度核对
-/
def check_79cf5b887d7a_36 : Rule := ⟨"公共供水企业、自建设施供水的单位及用水设施产权单位，", .strengthen, "加强", "供水、用水设施管理"⟩
theorem rule_79cf5b887d7a_36 (e : Evidence) :
    review check_79cf5b887d7a_36 e = .met ↔ fulfilled check_79cf5b887d7a_36 e :=
  met_iff check_79cf5b887d7a_36 e
example : tests check_79cf5b887d7a_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十一条（节选）　财政部门与有关部门之间、财会监督与其他监督之间应当加强监督结果共享；
加强工作力度核对
-/
def check_1dc403572e10_21 : Rule := ⟨"财政部门与有关部门之间、财会监督与其他监督之间", .strengthen, "加强", "监督结果共享"⟩
theorem rule_1dc403572e10_21 (e : Evidence) :
    review check_1dc403572e10_21 e = .met ↔ fulfilled check_1dc403572e10_21 e :=
  met_iff check_1dc403572e10_21 e
example : tests check_1dc403572e10_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第五十四条（节选）　市、县级人民政府应当组织农村生活垃圾收集、运输、无害化处理。
组织职责核对
-/
def check_219ff7648ca9_54 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "农村生活垃圾收集、运输、无害化处理"⟩
theorem rule_219ff7648ca9_54 (e : Evidence) :
    review check_219ff7648ca9_54 e = .met ↔ fulfilled check_219ff7648ca9_54 e :=
  met_iff check_219ff7648ca9_54 e
example : tests check_219ff7648ca9_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四条（节选）　铁路沿线乡（镇）人民政府、街道办事处应当协助有关部门和单位做好铁路沿线安全管理工作，
协助职责核对
-/
def check_72b5d14dd88c_4 : Rule := ⟨"铁路沿线乡（镇）人民政府、街道办事处", .assistance, "协助", "有关部门和单位做好铁路沿线安全管理工作"⟩
theorem rule_72b5d14dd88c_4 (e : Evidence) :
    review check_72b5d14dd88c_4 e = .met ↔ fulfilled check_72b5d14dd88c_4 e :=
  met_iff check_72b5d14dd88c_4 e
example : tests check_72b5d14dd88c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第五十条（节选）　县级以上人民政府地震、住房城乡建设、交通、水利、电力等部门，应当加强对建设工程强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查。
加强工作力度核对
-/
def check_2d817a16367d_50 : Rule := ⟨"县级以上人民政府地震、住房城乡建设、交通、水利、电力等部门，", .strengthen, "加强", "对建设工程强制性标准、抗震设防要求执行情况和地震安全性评价工作的监督检查"⟩
theorem rule_2d817a16367d_50 (e : Evidence) :
    review check_2d817a16367d_50 e = .met ↔ fulfilled check_2d817a16367d_50 e :=
  met_iff check_2d817a16367d_50 e
example : tests check_2d817a16367d_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十条（节选）　县级以上人民政府文化主管部门应当鼓励和支持传承人开展传承和传播活动；
鼓励支持职责核对
-/
def check_fbe185460fad_20 : Rule := ⟨"县级以上人民政府文化主管部门", .combined, "鼓励和支持", "传承人开展传承和传播活动"⟩
theorem rule_fbe185460fad_20 (e : Evidence) :
    review check_fbe185460fad_20 e = .met ↔ fulfilled check_fbe185460fad_20 e :=
  met_iff check_fbe185460fad_20 e
example : tests check_fbe185460fad_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
