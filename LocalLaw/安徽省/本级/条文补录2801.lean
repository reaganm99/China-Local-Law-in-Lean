import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十三条（节选）　省、片区所在地的市应当推动自贸试验区片区与海关特殊监管区域统筹发展，
推动职责核对
-/
def check_9698b9dfea35_13 : Rule := ⟨"省、片区所在地的市", .promotion, "推动", "自贸试验区片区与海关特殊监管区域统筹发展"⟩
theorem rule_9698b9dfea35_13 (e : Evidence) :
    review check_9698b9dfea35_13 e = .met ↔ fulfilled check_9698b9dfea35_13 e :=
  met_iff check_9698b9dfea35_13 e
example : tests check_9698b9dfea35_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十三条（节选）　省、片区所在地的市应当支持自贸试验区开展前瞻性基础研究和多学科交叉前沿研究，
支持职责核对
-/
def check_9698b9dfea35_33 : Rule := ⟨"省、片区所在地的市", .assistance, "支持", "自贸试验区开展前瞻性基础研究和多学科交叉前沿研究"⟩
theorem rule_9698b9dfea35_33 (e : Evidence) :
    review check_9698b9dfea35_33 e = .met ↔ fulfilled check_9698b9dfea35_33 e :=
  met_iff check_9698b9dfea35_33 e
example : tests check_9698b9dfea35_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第二十七条（节选）　常务委员会会议审议法规案时，提案人应当派人到会听取审议意见，
派员职责核对
-/
def check_f6f074ff7291_27 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "到会听取审议意见"⟩
theorem rule_f6f074ff7291_27 (e : Evidence) :
    review check_f6f074ff7291_27 e = .met ↔ fulfilled check_f6f074ff7291_27 e :=
  met_iff check_f6f074ff7291_27 e
example : tests check_f6f074ff7291_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第三十四条（节选）　常务委员会会议审议法规案，应当邀请有关的省人民代表大会代表列席会议。
邀请职责核对
-/
def check_f6f074ff7291_34 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的省人民代表大会代表列席会议"⟩
theorem rule_f6f074ff7291_34 (e : Evidence) :
    review check_f6f074ff7291_34 e = .met ↔ fulfilled check_f6f074ff7291_34 e :=
  met_iff check_f6f074ff7291_34 e
example : tests check_f6f074ff7291_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第七条（节选）　省人大常委会会议审议法规案，省人大常委会有关机构应当邀请有关的省人大代表和设区的市及县（市、区）人大常委会负责同志列席会议。
邀请职责核对
-/
def check_b4219dd11694_7 : Rule := ⟨"省人大常委会会议审议法规案，省人大常委会有关机构", .procedure, "邀请", "有关的省人大代表和设区的市及县（市、区）人大常委会负责同志列席会议"⟩
theorem rule_b4219dd11694_7 (e : Evidence) :
    review check_b4219dd11694_7 e = .met ↔ fulfilled check_b4219dd11694_7 e :=
  met_iff check_b4219dd11694_7 e
example : tests check_b4219dd11694_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十五条（节选）　省人大常委会讨论、决定重大事项，应当邀请有关的省人大代表列席会议。
邀请职责核对
-/
def check_5e3c62c7c5ba_15 : Rule := ⟨"省人大常委会讨论、决定重大事项，", .procedure, "邀请", "有关的省人大代表列席会议"⟩
theorem rule_5e3c62c7c5ba_15 (e : Evidence) :
    review check_5e3c62c7c5ba_15 e = .met ↔ fulfilled check_5e3c62c7c5ba_15 e :=
  met_iff check_5e3c62c7c5ba_15 e
example : tests check_5e3c62c7c5ba_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第十条（节选）　省人民代表大会会议举行前，代表应当参加统一组织的视察、专题调研等活动，
参加职责核对
-/
def check_718df954bca4_10 : Rule := ⟨"省人民代表大会会议举行前，代表", .procedure, "参加", "统一组织的视察、专题调研等活动"⟩
theorem rule_718df954bca4_10 (e : Evidence) :
    review check_718df954bca4_10 e = .met ↔ fulfilled check_718df954bca4_10 e :=
  met_iff check_718df954bca4_10 e
example : tests check_718df954bca4_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十八条（节选）　有关专门委员会审议议案时，应当邀请提案人、有关方面的代表列席会议，
邀请职责核对
-/
def check_718df954bca4_38 : Rule := ⟨"有关专门委员会审议议案时，", .procedure, "邀请", "提案人、有关方面的代表列席会议"⟩
theorem rule_718df954bca4_38 (e : Evidence) :
    review check_718df954bca4_38 e = .met ↔ fulfilled check_718df954bca4_38 e :=
  met_iff check_718df954bca4_38 e
example : tests check_718df954bca4_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十条（节选）　县级以上人民政府市场监督管理部门，应当加强价格监督检查工作，
加强工作力度核对
-/
def check_5ab207dc2548_20 : Rule := ⟨"县级以上人民政府市场监督管理部门，", .strengthen, "加强", "价格监督检查工作"⟩
theorem rule_5ab207dc2548_20 (e : Evidence) :
    review check_5ab207dc2548_20 e = .met ↔ fulfilled check_5ab207dc2548_20 e :=
  met_iff check_5ab207dc2548_20 e
example : tests check_5ab207dc2548_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第九条（节选）　技术改造实施应当推进应用工业互联网、云计算、大数据、人工智能、虚拟现实、区块链等新一代信息技术与生产经营全过程、全要素深度融合，
推进职责核对
-/
def check_df579f29d354_9 : Rule := ⟨"技术改造实施", .promotion, "推进", "应用工业互联网、云计算、大数据、人工智能、虚拟现实、区块链等新一代信息技术与生产经营全过程、全要素深度融合"⟩
theorem rule_df579f29d354_9 (e : Evidence) :
    review check_df579f29d354_9 e = .met ↔ fulfilled check_df579f29d354_9 e :=
  met_iff check_df579f29d354_9 e
example : tests check_df579f29d354_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第四条（节选）　企业工会应当引导职工热爱企业、关心企业发展，
引导职责核对
-/
def check_a57eea822575_4 : Rule := ⟨"企业工会", .promotion, "引导", "职工热爱企业、关心企业发展"⟩
theorem rule_a57eea822575_4 (e : Evidence) :
    review check_a57eea822575_4 e = .met ↔ fulfilled check_a57eea822575_4 e :=
  met_iff check_a57eea822575_4 e
example : tests check_a57eea822575_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第三十八条（节选）　职工董事、职工监事应当听取职工意见，
听取职责核对
-/
def check_a57eea822575_38 : Rule := ⟨"职工董事、职工监事", .procedure, "听取", "职工意见"⟩
theorem rule_a57eea822575_38 (e : Evidence) :
    review check_a57eea822575_38 e = .met ↔ fulfilled check_a57eea822575_38 e :=
  met_iff check_a57eea822575_38 e
example : tests check_a57eea822575_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第六条（节选）　省、设区的市人民政府应当组织制定战略性新兴产业发展规划，
组织职责核对
-/
def check_7e7f5cd456b2_6 : Rule := ⟨"省、设区的市人民政府", .coordination, "组织", "制定战略性新兴产业发展规划"⟩
theorem rule_7e7f5cd456b2_6 (e : Evidence) :
    review check_7e7f5cd456b2_6 e = .met ↔ fulfilled check_7e7f5cd456b2_6 e :=
  met_iff check_7e7f5cd456b2_6 e
example : tests check_7e7f5cd456b2_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第九条（节选）　战略性新兴产业发展规划和实施方案应当加强产业集聚区域的基础设施、公共设施和其他配套设施的统筹布局，
加强工作力度核对
-/
def check_7e7f5cd456b2_9 : Rule := ⟨"战略性新兴产业发展规划和实施方案", .strengthen, "加强", "产业集聚区域的基础设施、公共设施和其他配套设施的统筹布局"⟩
theorem rule_7e7f5cd456b2_9 (e : Evidence) :
    review check_7e7f5cd456b2_9 e = .met ↔ fulfilled check_7e7f5cd456b2_9 e :=
  met_iff check_7e7f5cd456b2_9 e
example : tests check_7e7f5cd456b2_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十七条（节选）　县级以上人民政府应当支持银行业金融机构在科技资源集聚区设立科技支行；
支持职责核对
-/
def check_b856d81d772a_27 : Rule := ⟨"县级以上人民政府", .assistance, "支持", "银行业金融机构在科技资源集聚区设立科技支行"⟩
theorem rule_b856d81d772a_27 (e : Evidence) :
    review check_b856d81d772a_27 e = .met ↔ fulfilled check_b856d81d772a_27 e :=
  met_iff check_b856d81d772a_27 e
example : tests check_b856d81d772a_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第二十九条（节选）　省及茶叶产区设区的市、县级人民政府应当鼓励建立茶叶企业牵头，
鼓励职责核对
-/
def check_0bfba7b0e29b_29 : Rule := ⟨"省及茶叶产区设区的市、县级人民政府", .promotion, "鼓励", "建立茶叶企业牵头"⟩
theorem rule_0bfba7b0e29b_29 (e : Evidence) :
    review check_0bfba7b0e29b_29 e = .met ↔ fulfilled check_0bfba7b0e29b_29 e :=
  met_iff check_0bfba7b0e29b_29 e
example : tests check_0bfba7b0e29b_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十一条（节选）　省人民政府应当统筹制定台湾工业园、台湾农民创业园和台湾青年创业园在土地使用、基础设施等方面的支持政策。
统筹职责核对
-/
def check_e4eaec802e44_11 : Rule := ⟨"省人民政府", .coordination, "统筹", "制定台湾工业园、台湾农民创业园和台湾青年创业园在土地使用、基础设施等方面的支持政策"⟩
theorem rule_e4eaec802e44_11 (e : Evidence) :
    review check_e4eaec802e44_11 e = .met ↔ fulfilled check_e4eaec802e44_11 e :=
  met_iff check_e4eaec802e44_11 e
example : tests check_e4eaec802e44_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十条（节选）　政府有关部门在拟订征收补偿方案时应当征求台湾同胞投资者的意见。
征求职责核对
-/
def check_e4eaec802e44_20 : Rule := ⟨"政府有关部门在拟订征收补偿方案时", .procedure, "征求", "台湾同胞投资者的意见"⟩
theorem rule_e4eaec802e44_20 (e : Evidence) :
    review check_e4eaec802e44_20 e = .met ↔ fulfilled check_e4eaec802e44_20 e :=
  met_iff check_e4eaec802e44_20 e
example : tests check_e4eaec802e44_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第二十条（节选）　省、设区的市人民政府应当推进物联网技术研究和发展，
推进职责核对
-/
def check_37bd207a107a_20 : Rule := ⟨"省、设区的市人民政府", .promotion, "推进", "物联网技术研究和发展"⟩
theorem rule_37bd207a107a_20 (e : Evidence) :
    review check_37bd207a107a_20 e = .met ↔ fulfilled check_37bd207a107a_20 e :=
  met_iff check_37bd207a107a_20 e
example : tests check_37bd207a107a_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第五条（节选）　县级人民政府是本行政区域内农村公路规划、建设、养护和管理的责任主体，应当组织有关部门做好农村公路工作。
组织职责核对
-/
def check_77511b143c63_5 : Rule := ⟨"县级人民政府是本行政区域内农村公路规划、建设、养护和管理的责任主体，", .coordination, "组织", "有关部门做好农村公路工作"⟩
theorem rule_77511b143c63_5 (e : Evidence) :
    review check_77511b143c63_5 e = .met ↔ fulfilled check_77511b143c63_5 e :=
  met_iff check_77511b143c63_5 e
example : tests check_77511b143c63_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省商会条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdad744254e60
原文节选
第十六条（节选）　县级以上人民政府及其有关部门、工商联应当支持商会人才队伍建设，
支持职责核对
-/
def check_9a2f85d84462_16 : Rule := ⟨"县级以上人民政府及其有关部门、工商联", .assistance, "支持", "商会人才队伍建设"⟩
theorem rule_9a2f85d84462_16 (e : Evidence) :
    review check_9a2f85d84462_16 e = .met ↔ fulfilled check_9a2f85d84462_16 e :=
  met_iff check_9a2f85d84462_16 e
example : tests check_9a2f85d84462_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十条（节选）　编制燃气发展规划应当统筹城镇燃气设施建设，
统筹职责核对
-/
def check_5a97323663a8_10 : Rule := ⟨"编制燃气发展规划", .coordination, "统筹", "城镇燃气设施建设"⟩
theorem rule_5a97323663a8_10 (e : Evidence) :
    review check_5a97323663a8_10 e = .met ↔ fulfilled check_5a97323663a8_10 e :=
  met_iff check_5a97323663a8_10 e
example : tests check_5a97323663a8_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十七条（节选）　人民政府有关部门、人民法院、人民检察院、仲裁机构、公证机构和调解组织等应当加强协调配合，
加强工作力度核对
-/
def check_45e59abc919f_37 : Rule := ⟨"人民政府有关部门、人民法院、人民检察院、仲裁机构、公证机构和调解组织等", .strengthen, "加强", "协调配合"⟩
theorem rule_45e59abc919f_37 (e : Evidence) :
    review check_45e59abc919f_37 e = .met ↔ fulfilled check_45e59abc919f_37 e :=
  met_iff check_45e59abc919f_37 e
example : tests check_45e59abc919f_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十五条（节选）　年检应当征求家长和社会公众意见，
征求职责核对
-/
def check_4a2203e96636_15 : Rule := ⟨"年检", .procedure, "征求", "家长和社会公众意见"⟩
theorem rule_4a2203e96636_15 (e : Evidence) :
    review check_4a2203e96636_15 e = .met ↔ fulfilled check_4a2203e96636_15 e :=
  met_iff check_4a2203e96636_15 e
example : tests check_4a2203e96636_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十三条（节选）　县级人民政府应当统筹处置中小学闲置校舍和其他富余公共资源，
统筹职责核对
-/
def check_4a2203e96636_43 : Rule := ⟨"县级人民政府", .coordination, "统筹", "处置中小学闲置校舍和其他富余公共资源"⟩
theorem rule_4a2203e96636_43 (e : Evidence) :
    review check_4a2203e96636_43 e = .met ↔ fulfilled check_4a2203e96636_43 e :=
  met_iff check_4a2203e96636_43 e
example : tests check_4a2203e96636_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第三十四条（节选）　各级体育总会应当加强自身建设，
加强工作力度核对
-/
def check_e178674ad6ff_34 : Rule := ⟨"各级体育总会", .strengthen, "加强", "自身建设"⟩
theorem rule_e178674ad6ff_34 (e : Evidence) :
    review check_e178674ad6ff_34 e = .met ↔ fulfilled check_e178674ad6ff_34 e :=
  met_iff check_e178674ad6ff_34 e
example : tests check_e178674ad6ff_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十六条（节选）　县（市）、乡镇人民政府应当组织农村集体经济组织，
组织职责核对
-/
def check_9f8569187095_26 : Rule := ⟨"县（市）、乡镇人民政府", .coordination, "组织", "农村集体经济组织"⟩
theorem rule_9f8569187095_26 (e : Evidence) :
    review check_9f8569187095_26 e = .met ↔ fulfilled check_9f8569187095_26 e :=
  met_iff check_9f8569187095_26 e
example : tests check_9f8569187095_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十四条（节选）　机关、团体、部队、企业事业单位应当支持所在地的居民委员会的工作。
支持职责核对
-/
def check_207c37535c43_24 : Rule := ⟨"机关、团体、部队、企业事业单位", .assistance, "支持", "所在地的居民委员会的工作"⟩
theorem rule_207c37535c43_24 (e : Evidence) :
    review check_207c37535c43_24 e = .met ↔ fulfilled check_207c37535c43_24 e :=
  met_iff check_207c37535c43_24 e
example : tests check_207c37535c43_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十二条（节选）　县级以上人民政府及其有关部门对由其提供土地、资金及政策扶持的建设项目，应当统筹考虑扩大就业、增加就业岗位等因素，
统筹职责核对
-/
def check_f70dffa541a2_12 : Rule := ⟨"县级以上人民政府及其有关部门对由其提供土地、资金及政策扶持的建设项目，", .coordination, "统筹", "考虑扩大就业、增加就业岗位等因素"⟩
theorem rule_f70dffa541a2_12 (e : Evidence) :
    review check_f70dffa541a2_12 e = .met ↔ fulfilled check_f70dffa541a2_12 e :=
  met_iff check_f70dffa541a2_12 e
example : tests check_f70dffa541a2_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十三条（节选）　用人单位和劳动者应当配合公共就业服务机构做好就业登记和失业登记工作。
配合职责核对
-/
def check_f70dffa541a2_33 : Rule := ⟨"用人单位和劳动者", .assistance, "配合", "公共就业服务机构做好就业登记和失业登记工作"⟩
theorem rule_f70dffa541a2_33 (e : Evidence) :
    review check_f70dffa541a2_33 e = .met ↔ fulfilled check_f70dffa541a2_33 e :=
  met_iff check_f70dffa541a2_33 e
example : tests check_f70dffa541a2_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五十四条（节选）　新闻媒体应当加强宣传、引导和监督，
加强工作力度核对
-/
def check_f70dffa541a2_54 : Rule := ⟨"新闻媒体", .strengthen, "加强", "宣传、引导和监督"⟩
theorem rule_f70dffa541a2_54 (e : Evidence) :
    review check_f70dffa541a2_54 e = .met ↔ fulfilled check_f70dffa541a2_54 e :=
  met_iff check_f70dffa541a2_54 e
example : tests check_f70dffa541a2_54 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十六条（节选）　工会应当协助政府和企业、事业单位做好下岗职工再就业和困难职工帮扶工作，
协助职责核对
-/
def check_62a0a78be093_26 : Rule := ⟨"工会", .assistance, "协助", "政府和企业、事业单位做好下岗职工再就业和困难职工帮扶工作"⟩
theorem rule_62a0a78be093_26 (e : Evidence) :
    review check_62a0a78be093_26 e = .met ↔ fulfilled check_62a0a78be093_26 e :=
  met_iff check_62a0a78be093_26 e
example : tests check_62a0a78be093_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第三十二条（节选）　企业、事业单位研究经营管理和发展的重大问题应当听取工会的意见；
听取职责核对
-/
def check_62a0a78be093_32 : Rule := ⟨"企业、事业单位研究经营管理和发展的重大问题", .procedure, "听取", "工会的意见"⟩
theorem rule_62a0a78be093_32 (e : Evidence) :
    review check_62a0a78be093_32 e = .met ↔ fulfilled check_62a0a78be093_32 e :=
  met_iff check_62a0a78be093_32 e
example : tests check_62a0a78be093_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第二十五条（节选）　国有博物馆、纪念馆应当加强公共开放空间的无障碍、适老化、适幼化建设，
加强工作力度核对
-/
def check_13b2d9a92c3e_25 : Rule := ⟨"国有博物馆、纪念馆", .strengthen, "加强", "公共开放空间的无障碍、适老化、适幼化建设"⟩
theorem rule_13b2d9a92c3e_25 (e : Evidence) :
    review check_13b2d9a92c3e_25 e = .met ↔ fulfilled check_13b2d9a92c3e_25 e :=
  met_iff check_13b2d9a92c3e_25 e
example : tests check_13b2d9a92c3e_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十条（节选）　机关、团体、企业事业单位和其他组织应当加强经济、政治、文化、社会、生态文明等活动直接形成的各类专业档案的管理。
加强工作力度核对
-/
def check_2e0a6486a30a_20 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .strengthen, "加强", "经济、政治、文化、社会、生态文明等活动直接形成的各类专业档案的管理"⟩
theorem rule_2e0a6486a30a_20 (e : Evidence) :
    review check_2e0a6486a30a_20 e = .met ↔ fulfilled check_2e0a6486a30a_20 e :=
  met_iff check_2e0a6486a30a_20 e
example : tests check_2e0a6486a30a_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十七条（节选）　档案馆应当加强馆藏档案的研究整理，
加强工作力度核对
-/
def check_2e0a6486a30a_27 : Rule := ⟨"档案馆", .strengthen, "加强", "馆藏档案的研究整理"⟩
theorem rule_2e0a6486a30a_27 (e : Evidence) :
    review check_2e0a6486a30a_27 e = .met ↔ fulfilled check_2e0a6486a30a_27 e :=
  met_iff check_2e0a6486a30a_27 e
example : tests check_2e0a6486a30a_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二十七条（节选）　对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业主管部门应当会同有关部门约谈该地区人民政府主要负责人。
会同职责核对
-/
def check_cfc8f1578083_27 : Rule := ⟨"对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业主管部门", .coordination, "会同有关部门", "约谈该地区人民政府主要负责人"⟩
theorem rule_cfc8f1578083_27 (e : Evidence) :
    review check_cfc8f1578083_27 e = .met ↔ fulfilled check_cfc8f1578083_27 e :=
  met_iff check_cfc8f1578083_27 e
example : tests check_cfc8f1578083_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第九条（节选）　县级以上人民政府、电网企业应当推进建设长三角特高压电力枢纽，
推进职责核对
-/
def check_b06286f3bb1d_9 : Rule := ⟨"县级以上人民政府、电网企业", .promotion, "推进", "建设长三角特高压电力枢纽"⟩
theorem rule_b06286f3bb1d_9 (e : Evidence) :
    review check_b06286f3bb1d_9 e = .met ↔ fulfilled check_b06286f3bb1d_9 e :=
  met_iff check_b06286f3bb1d_9 e
example : tests check_b06286f3bb1d_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第三十三条（节选）　设区的市、县级人民政府应当推进城乡居家养老服务信息化建设，
推进职责核对
-/
def check_c7d8836680aa_33 : Rule := ⟨"设区的市、县级人民政府", .promotion, "推进", "城乡居家养老服务信息化建设"⟩
theorem rule_c7d8836680aa_33 (e : Evidence) :
    review check_c7d8836680aa_33 e = .met ↔ fulfilled check_c7d8836680aa_33 e :=
  met_iff check_c7d8836680aa_33 e
example : tests check_c7d8836680aa_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第五十七条（节选）　编制乡镇国土空间规划和村庄规划应当统筹考虑适合老年人的公共基础设施、生活服务设施、医疗卫生设施、文化体育设施和学习活动场所。
统筹职责核对
-/
def check_c7d8836680aa_57 : Rule := ⟨"编制乡镇国土空间规划和村庄规划", .coordination, "统筹", "考虑适合老年人的公共基础设施、生活服务设施、医疗卫生设施、文化体育设施和学习活动场所"⟩
theorem rule_c7d8836680aa_57 (e : Evidence) :
    review check_c7d8836680aa_57 e = .met ↔ fulfilled check_c7d8836680aa_57 e :=
  met_iff check_c7d8836680aa_57 e
example : tests check_c7d8836680aa_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第六十三条（节选）　各级人民政府、基层群众性自治组织以及有关社会组织，应当鼓励老年人在自愿、量力的情况下参与传统教育、关心下一代、基层民主监督、移风易俗、纠纷化解、公益慈善等方面活动。
鼓励职责核对
-/
def check_c7d8836680aa_63 : Rule := ⟨"各级人民政府、基层群众性自治组织以及有关社会组织，", .promotion, "鼓励", "老年人在自愿、量力的情况下参与传统教育、关心下一代、基层民主监督、移风易俗、纠纷化解、公益慈善等方面活动"⟩
theorem rule_c7d8836680aa_63 (e : Evidence) :
    review check_c7d8836680aa_63 e = .met ↔ fulfilled check_c7d8836680aa_63 e :=
  met_iff check_c7d8836680aa_63 e
example : tests check_c7d8836680aa_63 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第三十三条（节选）　各级人民政府应当支持举办面向农村的职业教育，
支持职责核对
-/
def check_43547675e9f6_33 : Rule := ⟨"各级人民政府", .assistance, "支持", "举办面向农村的职业教育"⟩
theorem rule_43547675e9f6_33 (e : Evidence) :
    review check_43547675e9f6_33 e = .met ↔ fulfilled check_43547675e9f6_33 e :=
  met_iff check_43547675e9f6_33 e
example : tests check_43547675e9f6_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十八条（节选）　确需压缩工期的，发包方应当组织专家进行技术和质量安全论证；
组织职责核对
-/
def check_49976b2cb930_18 : Rule := ⟨"确需压缩工期的，发包方", .coordination, "组织", "专家进行技术和质量安全论证"⟩
theorem rule_49976b2cb930_18 (e : Evidence) :
    review check_49976b2cb930_18 e = .met ↔ fulfilled check_49976b2cb930_18 e :=
  met_iff check_49976b2cb930_18 e
example : tests check_49976b2cb930_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十三条（节选）　引江济淮工程沿线有关设区的市需要调增、调减年度水资源配置指标的，有关设区的市人民政府应当会同引江济淮工程建设运营单位向省人民政府水行政主管部门提出，
会同职责核对
-/
def check_69948308459d_23 : Rule := ⟨"引江济淮工程沿线有关设区的市需要调增、调减年度水资源配置指标的，有关设区的市人民政府", .coordination, "会同", "引江济淮工程建设运营单位向省人民政府水行政主管部门提出"⟩
theorem rule_69948308459d_23 (e : Evidence) :
    review check_69948308459d_23 e = .met ↔ fulfilled check_69948308459d_23 e :=
  met_iff check_69948308459d_23 e
example : tests check_69948308459d_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十四条（节选）　省人民政府水行政、交通运输和生态环境主管部门应当会同有关设区的市人民政府和引江济淮工程建设运营单位制定引江济淮工程水量调度应急预案，
会同职责核对
-/
def check_69948308459d_24 : Rule := ⟨"省人民政府水行政、交通运输和生态环境主管部门", .coordination, "会同", "有关设区的市人民政府和引江济淮工程建设运营单位制定引江济淮工程水量调度应急预案"⟩
theorem rule_69948308459d_24 (e : Evidence) :
    review check_69948308459d_24 e = .met ↔ fulfilled check_69948308459d_24 e :=
  met_iff check_69948308459d_24 e
example : tests check_69948308459d_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十一条（节选）　引江济淮工程沿线设区的市、县级人民政府应当统筹规划建设船舶污染物、废弃物的接收、转运及处理处置设施。
统筹职责核对
-/
def check_69948308459d_41 : Rule := ⟨"引江济淮工程沿线设区的市、县级人民政府", .coordination, "统筹", "规划建设船舶污染物、废弃物的接收、转运及处理处置设施"⟩
theorem rule_69948308459d_41 (e : Evidence) :
    review check_69948308459d_41 e = .met ↔ fulfilled check_69948308459d_41 e :=
  met_iff check_69948308459d_41 e
example : tests check_69948308459d_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十一条（节选）　体检开始前，县级以上人民政府征兵办公室应当组织体检业务培训。
组织职责核对
-/
def check_57076d6f3e8a_21 : Rule := ⟨"体检开始前，县级以上人民政府征兵办公室", .coordination, "组织", "体检业务培训"⟩
theorem rule_57076d6f3e8a_21 (e : Evidence) :
    review check_57076d6f3e8a_21 e = .met ↔ fulfilled check_57076d6f3e8a_21 e :=
  met_iff check_57076d6f3e8a_21 e
example : tests check_57076d6f3e8a_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十五条（节选）　县级人民政府征兵办公室应当组织召开会议集体审定新兵，
组织职责核对
-/
def check_57076d6f3e8a_25 : Rule := ⟨"县级人民政府征兵办公室", .coordination, "组织", "召开会议集体审定新兵"⟩
theorem rule_57076d6f3e8a_25 (e : Evidence) :
    review check_57076d6f3e8a_25 e = .met ↔ fulfilled check_57076d6f3e8a_25 e :=
  met_iff check_57076d6f3e8a_25 e
example : tests check_57076d6f3e8a_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第四条（节选）　全社会应当支持新就业形态劳动者创业创新创造，
支持职责核对
-/
def check_e09639a590d7_4 : Rule := ⟨"全社会", .assistance, "支持", "新就业形态劳动者创业创新创造"⟩
theorem rule_e09639a590d7_4 (e : Evidence) :
    review check_e09639a590d7_4 e = .met ↔ fulfilled check_e09639a590d7_4 e :=
  met_iff check_e09639a590d7_4 e
example : tests check_e09639a590d7_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第四十条（节选）　省、设区的市人民政府应当组织建立电磁环境保障应急机制和城市应急指挥无线电通信网络。
组织职责核对
-/
def check_679c8df46a00_40 : Rule := ⟨"省、设区的市人民政府", .coordination, "组织", "建立电磁环境保障应急机制和城市应急指挥无线电通信网络"⟩
theorem rule_679c8df46a00_40 (e : Evidence) :
    review check_679c8df46a00_40 e = .met ↔ fulfilled check_679c8df46a00_40 e :=
  met_iff check_679c8df46a00_40 e
example : tests check_679c8df46a00_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十八条（节选）　广播、电视、报刊、网络等媒体应当加强未成年人保护公益宣传，
加强工作力度核对
-/
def check_c64f875be52e_28 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "未成年人保护公益宣传"⟩
theorem rule_c64f875be52e_28 (e : Evidence) :
    review check_c64f875be52e_28 e = .met ↔ fulfilled check_c64f875be52e_28 e :=
  met_iff check_c64f875be52e_28 e
example : tests check_c64f875be52e_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第九条（节选）　县级以上气象主管机构应当组织所属的气象台站对大气成分进行监测，
组织职责核对
-/
def check_5c471251fbd6_9 : Rule := ⟨"县级以上气象主管机构", .coordination, "组织", "所属的气象台站对大气成分进行监测"⟩
theorem rule_5c471251fbd6_9 (e : Evidence) :
    review check_5c471251fbd6_9 e = .met ↔ fulfilled check_5c471251fbd6_9 e :=
  met_iff check_5c471251fbd6_9 e
example : tests check_5c471251fbd6_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十二条（节选）　雨雪景观、云雾景观、雨雾凇景观、物候景观以及避暑气候地等特色旅游气候资源丰富的地区，县级以上人民政府应当加强宣传推介，
加强工作力度核对
-/
def check_5c471251fbd6_22 : Rule := ⟨"雨雪景观、云雾景观、雨雾凇景观、物候景观以及避暑气候地等特色旅游气候资源丰富的地区，县级以上人民政府", .strengthen, "加强", "宣传推介"⟩
theorem rule_5c471251fbd6_22 (e : Evidence) :
    review check_5c471251fbd6_22 e = .met ↔ fulfilled check_5c471251fbd6_22 e :=
  met_iff check_5c471251fbd6_22 e
example : tests check_5c471251fbd6_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十九条（节选）　重大气象灾害发生过程中，气象主管机构应当组织所属气象台站加强对灾害性天气的跟踪监测，
组织职责核对
-/
def check_bbd810c42320_29 : Rule := ⟨"重大气象灾害发生过程中，气象主管机构", .coordination, "组织", "所属气象台站加强对灾害性天气的跟踪监测"⟩
theorem rule_bbd810c42320_29 (e : Evidence) :
    review check_bbd810c42320_29 e = .met ↔ fulfilled check_bbd810c42320_29 e :=
  met_iff check_bbd810c42320_29 e
example : tests check_bbd810c42320_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第八条（节选）　县级以上人民政府编制土地利用总体规划、城乡规划，应当统筹考虑水路运输建设项目的空间布局和用地需求。
统筹职责核对
-/
def check_ecdabc431c35_8 : Rule := ⟨"县级以上人民政府编制土地利用总体规划、城乡规划，", .coordination, "统筹", "考虑水路运输建设项目的空间布局和用地需求"⟩
theorem rule_ecdabc431c35_8 (e : Evidence) :
    review check_ecdabc431c35_8 e = .met ↔ fulfilled check_ecdabc431c35_8 e :=
  met_iff check_ecdabc431c35_8 e
example : tests check_ecdabc431c35_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十二条（节选）　工会、共青团、妇联等组织应当引导职工、青少年、妇女依法维护自身合法权益，
引导职责核对
-/
def check_2c3c4f340eb3_22 : Rule := ⟨"工会、共青团、妇联等组织", .promotion, "引导", "职工、青少年、妇女依法维护自身合法权益"⟩
theorem rule_2c3c4f340eb3_22 (e : Evidence) :
    review check_2c3c4f340eb3_22 e = .met ↔ fulfilled check_2c3c4f340eb3_22 e :=
  met_iff check_2c3c4f340eb3_22 e
example : tests check_2c3c4f340eb3_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第四十条（节选）　起草、制定与消费者合法权益保护有关的地方性法规、政府规章、政策措施，应当听取消费者权益保护委员会、其他消费者组织和消费者代表的意见。
听取职责核对
-/
def check_eb3019d1c5c5_40 : Rule := ⟨"起草、制定与消费者合法权益保护有关的地方性法规、政府规章、政策措施，", .procedure, "听取", "消费者权益保护委员会、其他消费者组织和消费者代表的意见"⟩
theorem rule_eb3019d1c5c5_40 (e : Evidence) :
    review check_eb3019d1c5c5_40 e = .met ↔ fulfilled check_eb3019d1c5c5_40 e :=
  met_iff check_eb3019d1c5c5_40 e
example : tests check_eb3019d1c5c5_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十八条（节选）　国家综合性消防救援队、专职消防队应当加强自身队伍建设，
加强工作力度核对
-/
def check_797aea3f5e44_48 : Rule := ⟨"国家综合性消防救援队、专职消防队", .strengthen, "加强", "自身队伍建设"⟩
theorem rule_797aea3f5e44_48 (e : Evidence) :
    review check_797aea3f5e44_48 e = .met ↔ fulfilled check_797aea3f5e44_48 e :=
  met_iff check_797aea3f5e44_48 e
example : tests check_797aea3f5e44_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十四条（节选）　在淮河流域可能发生水污染事故的季节，应当加强水质、水量的动态监测。
加强工作力度核对
-/
def check_4cf22a455649_34 : Rule := ⟨"在淮河流域可能发生水污染事故的季节，", .strengthen, "加强", "水质、水量的动态监测"⟩
theorem rule_4cf22a455649_34 (e : Evidence) :
    review check_4cf22a455649_34 e = .met ↔ fulfilled check_4cf22a455649_34 e :=
  met_iff check_4cf22a455649_34 e
example : tests check_4cf22a455649_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第六条（节选）　各级人民政府及其有关部门，应当鼓励和支持湖泊保护的科学研究和技术创新，
鼓励支持职责核对
-/
def check_859254ef0180_6 : Rule := ⟨"各级人民政府及其有关部门，", .combined, "鼓励和支持", "湖泊保护的科学研究和技术创新"⟩
theorem rule_859254ef0180_6 (e : Evidence) :
    review check_859254ef0180_6 e = .met ↔ fulfilled check_859254ef0180_6 e :=
  met_iff check_859254ef0180_6 e
example : tests check_859254ef0180_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十五条（节选）　业主对电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造方案和资金分摊不能达成一致意见的，所在地街道办事处（乡镇人民政府）应当组织业主协商处理。
组织职责核对
-/
def check_4e5abe519af4_95 : Rule := ⟨"业主对电梯、屋顶、外墙、无障碍设施等共有部分的维修、更新和改造方案和资金分摊不能达成一致意见的，所在地街道办事处（乡镇人民政府）", .coordination, "组织", "业主协商处理"⟩
theorem rule_4e5abe519af4_95 (e : Evidence) :
    review check_4e5abe519af4_95 e = .met ↔ fulfilled check_4e5abe519af4_95 e :=
  met_iff check_4e5abe519af4_95 e
example : tests check_4e5abe519af4_95 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第四十六条（节选）　畜禽散养密集区所在地县、乡级人民政府应当组织对畜禽粪便污水进行分户收集、集中处理利用。
组织职责核对
-/
def check_9818ce7a0287_46 : Rule := ⟨"畜禽散养密集区所在地县、乡级人民政府", .coordination, "组织", "对畜禽粪便污水进行分户收集、集中处理利用"⟩
theorem rule_9818ce7a0287_46 (e : Evidence) :
    review check_9818ce7a0287_46 e = .met ↔ fulfilled check_9818ce7a0287_46 e :=
  met_iff check_9818ce7a0287_46 e
example : tests check_9818ce7a0287_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十一条（节选）　科协应当协助人民政府及有关部门引导农民按市场需求进行农业产业结构调整，
协助职责核对
-/
def check_ac090430a75e_11 : Rule := ⟨"科协", .assistance, "协助", "人民政府及有关部门引导农民按市场需求进行农业产业结构调整"⟩
theorem rule_ac090430a75e_11 (e : Evidence) :
    review check_ac090430a75e_11 e = .met ↔ fulfilled check_ac090430a75e_11 e :=
  met_iff check_ac090430a75e_11 e
example : tests check_ac090430a75e_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第十二条（节选）　科协应当推进所属科学技术团体与企业的科学技术协作，
推进职责核对
-/
def check_ac090430a75e_12 : Rule := ⟨"科协", .promotion, "推进", "所属科学技术团体与企业的科学技术协作"⟩
theorem rule_ac090430a75e_12 (e : Evidence) :
    review check_ac090430a75e_12 e = .met ↔ fulfilled check_ac090430a75e_12 e :=
  met_iff check_ac090430a75e_12 e
example : tests check_ac090430a75e_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十七条（节选）　宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高等院校等机构以及红色资源相关单位应当强化研究规划，
加强工作力度核对
-/
def check_e62c607305a7_27 : Rule := ⟨"宣传、党史研究、档案等部门和社科研究、党校（行政学院）、高等院校等机构以及红色资源相关单位", .strengthen, "强化", "研究规划"⟩
theorem rule_e62c607305a7_27 (e : Evidence) :
    review check_e62c607305a7_27 e = .met ↔ fulfilled check_e62c607305a7_27 e :=
  met_iff check_e62c607305a7_27 e
example : tests check_e62c607305a7_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第三十条（节选）　新闻出版等部门应当支持红色资源研究成果、红色主题出版物的出版发行和宣传推广。
支持职责核对
-/
def check_e62c607305a7_30 : Rule := ⟨"新闻出版等部门", .assistance, "支持", "红色资源研究成果、红色主题出版物的出版发行和宣传推广"⟩
theorem rule_e62c607305a7_30 (e : Evidence) :
    review check_e62c607305a7_30 e = .met ↔ fulfilled check_e62c607305a7_30 e :=
  met_iff check_e62c607305a7_30 e
example : tests check_e62c607305a7_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十条（节选）　省、设区的市人民政府教育行政部门应当支持省内高等院校兴办老年大学，
支持职责核对
-/
def check_43e4e6395104_10 : Rule := ⟨"省、设区的市人民政府教育行政部门", .assistance, "支持", "省内高等院校兴办老年大学"⟩
theorem rule_43e4e6395104_10 (e : Evidence) :
    review check_43e4e6395104_10 e = .met ↔ fulfilled check_43e4e6395104_10 e :=
  met_iff check_43e4e6395104_10 e
example : tests check_43e4e6395104_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第十一条（节选）　企业事业单位、社会团体及其他社会组织、居民委员会、村民委员会，应当支持老年教育事业。
支持职责核对
-/
def check_43e4e6395104_11 : Rule := ⟨"企业事业单位、社会团体及其他社会组织、居民委员会、村民委员会，", .assistance, "支持", "老年教育事业"⟩
theorem rule_43e4e6395104_11 (e : Evidence) :
    review check_43e4e6395104_11 e = .met ↔ fulfilled check_43e4e6395104_11 e :=
  met_iff check_43e4e6395104_11 e
example : tests check_43e4e6395104_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三十三条（节选）　供水单位、用水设施产权单位，应当加强对供水、用水和节水设施的维护管理，
加强工作力度核对
-/
def check_bbd6fd231906_33 : Rule := ⟨"供水单位、用水设施产权单位，", .strengthen, "加强", "对供水、用水和节水设施的维护管理"⟩
theorem rule_bbd6fd231906_33 (e : Evidence) :
    review check_bbd6fd231906_33 e = .met ↔ fulfilled check_bbd6fd231906_33 e :=
  met_iff check_bbd6fd231906_33 e
example : tests check_bbd6fd231906_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第十二条（节选）　街道人大工委应当加强自身建设，
加强工作力度核对
-/
def check_ec58fb61238f_12 : Rule := ⟨"街道人大工委", .strengthen, "加强", "自身建设"⟩
theorem rule_ec58fb61238f_12 (e : Evidence) :
    review check_ec58fb61238f_12 e = .met ↔ fulfilled check_ec58fb61238f_12 e :=
  met_iff check_ec58fb61238f_12 e
example : tests check_ec58fb61238f_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十条（节选）　在铁路线路安全保护区建造建筑物、构筑物等设施，县级以上人民政府自然资源行政主管部门在审批前应当征求铁路运输企业的意见，
征求职责核对
-/
def check_312269b9ddcc_20 : Rule := ⟨"在铁路线路安全保护区建造建筑物、构筑物等设施，县级以上人民政府自然资源行政主管部门在审批前", .procedure, "征求", "铁路运输企业的意见"⟩
theorem rule_312269b9ddcc_20 (e : Evidence) :
    review check_312269b9ddcc_20 e = .met ↔ fulfilled check_312269b9ddcc_20 e :=
  met_iff check_312269b9ddcc_20 e
example : tests check_312269b9ddcc_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第五十三条（节选）　编制涉及长三角区域其他省（市）的地方铁路建设规划，编制部门应当征求相关省（市）人民政府有关部门的意见。
征求职责核对
-/
def check_312269b9ddcc_53 : Rule := ⟨"编制涉及长三角区域其他省（市）的地方铁路建设规划，编制部门", .procedure, "征求", "相关省（市）人民政府有关部门的意见"⟩
theorem rule_312269b9ddcc_53 (e : Evidence) :
    review check_312269b9ddcc_53 e = .met ↔ fulfilled check_312269b9ddcc_53 e :=
  met_iff check_312269b9ddcc_53 e
example : tests check_312269b9ddcc_53 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十三条（节选）　沿江设区的市、县（市、区）人民政府应当统筹规划建设船舶污染物的接收、转运和处置设施，
统筹职责核对
-/
def check_a0207cd7bf41_13 : Rule := ⟨"沿江设区的市、县（市、区）人民政府", .coordination, "统筹", "规划建设船舶污染物的接收、转运和处置设施"⟩
theorem rule_a0207cd7bf41_13 (e : Evidence) :
    review check_a0207cd7bf41_13 e = .met ↔ fulfilled check_a0207cd7bf41_13 e :=
  met_iff check_a0207cd7bf41_13 e
example : tests check_a0207cd7bf41_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第二十五条（节选）　报刊、广播电视、互联网等媒体应当加强非物质文化遗产保护的宣传，
加强工作力度核对
-/
def check_68013b865e6c_25 : Rule := ⟨"报刊、广播电视、互联网等媒体", .strengthen, "加强", "非物质文化遗产保护的宣传"⟩
theorem rule_68013b865e6c_25 (e : Evidence) :
    review check_68013b865e6c_25 e = .met ↔ fulfilled check_68013b865e6c_25 e :=
  met_iff check_68013b865e6c_25 e
example : tests check_68013b865e6c_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第七条（节选）　各级人民政府以及有关部门、人民团体、社会组织、学校、新闻媒体等社会各方面应当加强食品安全法律、法规和食品安全、公共卫生安全知识的宣传教育，
加强工作力度核对
-/
def check_fc44524b33ec_7 : Rule := ⟨"各级人民政府以及有关部门、人民团体、社会组织、学校、新闻媒体等社会各方面", .strengthen, "加强", "食品安全法律、法规和食品安全、公共卫生安全知识的宣传教育"⟩
theorem rule_fc44524b33ec_7 (e : Evidence) :
    review check_fc44524b33ec_7 e = .met ↔ fulfilled check_fc44524b33ec_7 e :=
  met_iff check_fc44524b33ec_7 e
example : tests check_fc44524b33ec_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第四十一条（节选）　设区的市、县级人民政府应当统筹规划建设港口、码头、装卸站和船舶修造厂的船舶污染物、废弃物的接收、转运及处理处置设施。
统筹职责核对
-/
def check_f2a9deaf6849_41 : Rule := ⟨"设区的市、县级人民政府", .coordination, "统筹", "规划建设港口、码头、装卸站和船舶修造厂的船舶污染物、废弃物的接收、转运及处理处置设施"⟩
theorem rule_f2a9deaf6849_41 (e : Evidence) :
    review check_f2a9deaf6849_41 e = .met ↔ fulfilled check_f2a9deaf6849_41 e :=
  met_iff check_f2a9deaf6849_41 e
example : tests check_f2a9deaf6849_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
