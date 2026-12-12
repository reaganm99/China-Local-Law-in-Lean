import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第五条（节选）　报刊、广播、电视、网络等有关媒体应当加强对专利知识的宣传，
加强工作力度核对
-/
def check_a0df11f840b3_5 : Rule := ⟨"报刊、广播、电视、网络等有关媒体", .strengthen, "加强", "对专利知识的宣传"⟩
theorem rule_a0df11f840b3_5 (e : Evidence) :
    review check_a0df11f840b3_5 e = .met ↔ fulfilled check_a0df11f840b3_5 e :=
  met_iff check_a0df11f840b3_5 e
example : tests check_a0df11f840b3_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第三十条（节选）　负责专利执法的部门应当加强对生产、流通环节的专利产品的监督管理，
加强工作力度核对
-/
def check_a0df11f840b3_30 : Rule := ⟨"负责专利执法的部门", .strengthen, "加强", "对生产、流通环节的专利产品的监督管理"⟩
theorem rule_a0df11f840b3_30 (e : Evidence) :
    review check_a0df11f840b3_30 e = .met ↔ fulfilled check_a0df11f840b3_30 e :=
  met_iff check_a0df11f840b3_30 e
example : tests check_a0df11f840b3_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十二条（节选）　省人民政府应当统筹规定各级人民政府承担义务教育经费投入的责任和相关措施，
统筹职责核对
-/
def check_2df52d3c7884_52 : Rule := ⟨"省人民政府", .coordination, "统筹", "规定各级人民政府承担义务教育经费投入的责任和相关措施"⟩
theorem rule_2df52d3c7884_52 (e : Evidence) :
    review check_2df52d3c7884_52 e = .met ↔ fulfilled check_2df52d3c7884_52 e :=
  met_iff check_2df52d3c7884_52 e
example : tests check_2df52d3c7884_52 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第二十五条（节选）　企业工会应当加强对职工的思想政治引领，
加强工作力度核对
-/
def check_12f2dd1ceadb_25 : Rule := ⟨"企业工会", .strengthen, "加强", "对职工的思想政治引领"⟩
theorem rule_12f2dd1ceadb_25 (e : Evidence) :
    review check_12f2dd1ceadb_25 e = .met ↔ fulfilled check_12f2dd1ceadb_25 e :=
  met_iff check_12f2dd1ceadb_25 e
example : tests check_12f2dd1ceadb_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三十八条（节选）　乡级、村级林长、河长、湖长应当加强对网格管理责任区域的候鸟保护巡查管理工作，
加强工作力度核对
-/
def check_8654a3aeaf9c_38 : Rule := ⟨"乡级、村级林长、河长、湖长", .strengthen, "加强", "对网格管理责任区域的候鸟保护巡查管理工作"⟩
theorem rule_8654a3aeaf9c_38 (e : Evidence) :
    review check_8654a3aeaf9c_38 e = .met ↔ fulfilled check_8654a3aeaf9c_38 e :=
  met_iff check_8654a3aeaf9c_38 e
example : tests check_8654a3aeaf9c_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第十七条（节选）　县级以上人民政府及有关部门应当支持电力、市政公用服务、运输等企业提升服务质量和效率，
支持职责核对
-/
def check_826a7469f3cf_17 : Rule := ⟨"县级以上人民政府及有关部门", .assistance, "支持", "电力、市政公用服务、运输等企业提升服务质量和效率"⟩
theorem rule_826a7469f3cf_17 (e : Evidence) :
    review check_826a7469f3cf_17 e = .met ↔ fulfilled check_826a7469f3cf_17 e :=
  met_iff check_826a7469f3cf_17 e
example : tests check_826a7469f3cf_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第十九条（节选）　省、设区的市以及有条件的县级人民政府应当统筹用好资金，
统筹职责核对
-/
def check_826a7469f3cf_19 : Rule := ⟨"省、设区的市以及有条件的县级人民政府", .coordination, "统筹", "用好资金"⟩
theorem rule_826a7469f3cf_19 (e : Evidence) :
    review check_826a7469f3cf_19 e = .met ↔ fulfilled check_826a7469f3cf_19 e :=
  met_iff check_826a7469f3cf_19 e
example : tests check_826a7469f3cf_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十九条（节选）　在紧急防汛期，农业机械所有者、使用者必须参加当地防汛指挥机构组织的防洪抢险，
参加职责核对
-/
def check_da1a1e9ed21e_19 : Rule := ⟨"在紧急防汛期，农业机械所有者、使用者", .procedure, "参加", "当地防汛指挥机构组织的防洪抢险"⟩
theorem rule_da1a1e9ed21e_19 (e : Evidence) :
    review check_da1a1e9ed21e_19 e = .met ↔ fulfilled check_da1a1e9ed21e_19 e :=
  met_iff check_da1a1e9ed21e_19 e
example : tests check_da1a1e9ed21e_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十二条（节选）　农民专业合作社应当加强对成员的培训，
加强工作力度核对
-/
def check_b3e0c991adfe_22 : Rule := ⟨"农民专业合作社", .strengthen, "加强", "对成员的培训"⟩
theorem rule_b3e0c991adfe_22 (e : Evidence) :
    review check_b3e0c991adfe_22 e = .met ↔ fulfilled check_b3e0c991adfe_22 e :=
  met_iff check_b3e0c991adfe_22 e
example : tests check_b3e0c991adfe_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第十条（节选）　编制设区的市、县级农田水利规划，应当征求乡镇人民政府和村民委员会、村民小组、农民专业合作社、农民用水合作组织、基层水利工程管理机构等组织，
征求职责核对
-/
def check_be3134af0827_10 : Rule := ⟨"编制设区的市、县级农田水利规划，", .procedure, "征求", "乡镇人民政府和村民委员会、村民小组、农民专业合作社、农民用水合作组织、基层水利工程管理机构等组织"⟩
theorem rule_be3134af0827_10 (e : Evidence) :
    review check_be3134af0827_10 e = .met ↔ fulfilled check_be3134af0827_10 e :=
  met_iff check_be3134af0827_10 e
example : tests check_be3134af0827_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第十六条（节选）　南昌市的总体规划、详细规划应当统筹考虑省直机关用地布局和空间安排的需要。
统筹职责核对
-/
def check_e1b3cf9d3cad_16 : Rule := ⟨"南昌市的总体规划、详细规划", .coordination, "统筹", "考虑省直机关用地布局和空间安排的需要"⟩
theorem rule_e1b3cf9d3cad_16 (e : Evidence) :
    review check_e1b3cf9d3cad_16 e = .met ↔ fulfilled check_e1b3cf9d3cad_16 e :=
  met_iff check_e1b3cf9d3cad_16 e
example : tests check_e1b3cf9d3cad_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十条（节选）　县级以上人民政府有关主管部门组织编制的交通、水利、消防、电力、电信、邮政、能源、林业、生态环境保护、人防、防灾减灾等专业规划涉及城乡规划的，应当征求同级人民政府城乡规划主管部门意见，
征求职责核对
-/
def check_e1b3cf9d3cad_30 : Rule := ⟨"县级以上人民政府有关主管部门组织编制的交通、水利、消防、电力、电信、邮政、能源、林业、生态环境保护、人防、防灾减灾等专业规划涉及城乡规划的，", .procedure, "征求", "同级人民政府城乡规划主管部门意见"⟩
theorem rule_e1b3cf9d3cad_30 (e : Evidence) :
    review check_e1b3cf9d3cad_30 e = .met ↔ fulfilled check_e1b3cf9d3cad_30 e :=
  met_iff check_e1b3cf9d3cad_30 e
example : tests check_e1b3cf9d3cad_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十二条（节选）　实施城镇老旧房屋改造，应当加强老旧房屋定期体检维护、安全管理、改建扩建和拆除管理；
加强工作力度核对
-/
def check_17ff11528cde_22 : Rule := ⟨"实施城镇老旧房屋改造，", .strengthen, "加强", "老旧房屋定期体检维护、安全管理、改建扩建和拆除管理"⟩
theorem rule_17ff11528cde_22 (e : Evidence) :
    review check_17ff11528cde_22 e = .met ↔ fulfilled check_17ff11528cde_22 e :=
  met_iff check_17ff11528cde_22 e
example : tests check_17ff11528cde_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十五条（节选）　实施城镇老旧厂（园）区改造，应当加强工业遗产保护和活化利用，
加强工作力度核对
-/
def check_17ff11528cde_25 : Rule := ⟨"实施城镇老旧厂（园）区改造，", .strengthen, "加强", "工业遗产保护和活化利用"⟩
theorem rule_17ff11528cde_25 (e : Evidence) :
    review check_17ff11528cde_25 e = .met ↔ fulfilled check_17ff11528cde_25 e :=
  met_iff check_17ff11528cde_25 e
example : tests check_17ff11528cde_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十一条（节选）　农业技术推广机构、农业科研单位、有关学校以及科技人员向农业劳动者推广农业技术时，应当组织农业劳动者学习有关农业科技知识，
组织职责核对
-/
def check_87477599c5d5_21 : Rule := ⟨"农业技术推广机构、农业科研单位、有关学校以及科技人员向农业劳动者推广农业技术时，", .coordination, "组织", "农业劳动者学习有关农业科技知识"⟩
theorem rule_87477599c5d5_21 (e : Evidence) :
    review check_87477599c5d5_21 e = .met ↔ fulfilled check_87477599c5d5_21 e :=
  met_iff check_87477599c5d5_21 e
example : tests check_87477599c5d5_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十二条（节选）　有关部门在拟订征收补偿方案时应当征求台湾同胞投资者的意见。
征求职责核对
-/
def check_287fae14f6aa_22 : Rule := ⟨"有关部门在拟订征收补偿方案时", .procedure, "征求", "台湾同胞投资者的意见"⟩
theorem rule_287fae14f6aa_22 (e : Evidence) :
    review check_287fae14f6aa_22 e = .met ↔ fulfilled check_287fae14f6aa_22 e :=
  met_iff check_287fae14f6aa_22 e
example : tests check_287fae14f6aa_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第六条（节选）　每年九月第三周为本省推广普通话和推行规范汉字宣传周，县级以上人民政府语言文字工作委员会应当组织开展宣传活动。
组织开展职责核对
-/
def check_5347b250296c_6 : Rule := ⟨"每年九月第三周为本省推广普通话和推行规范汉字宣传周，县级以上人民政府语言文字工作委员会", .combined, "组织开展", "宣传活动"⟩
theorem rule_5347b250296c_6 (e : Evidence) :
    review check_5347b250296c_6 e = .met ↔ fulfilled check_5347b250296c_6 e :=
  met_iff check_5347b250296c_6 e
example : tests check_5347b250296c_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第九条（节选）　省人民政府负责妇女儿童工作的机构应当会同有关部门定期发布社会性别统计报告，
会同职责核对
-/
def check_59500a935225_9 : Rule := ⟨"省人民政府负责妇女儿童工作的机构", .coordination, "会同有关部门", "定期发布社会性别统计报告"⟩
theorem rule_59500a935225_9 (e : Evidence) :
    review check_59500a935225_9 e = .met ↔ fulfilled check_59500a935225_9 e :=
  met_iff check_59500a935225_9 e
example : tests check_59500a935225_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二条（节选）　国家机关、企业、事业单位应当支持工会依法开展工作。
支持职责核对
-/
def check_3d0fd4af6e80_2 : Rule := ⟨"国家机关、企业、事业单位", .assistance, "支持", "工会依法开展工作"⟩
theorem rule_3d0fd4af6e80_2 (e : Evidence) :
    review check_3d0fd4af6e80_2 e = .met ↔ fulfilled check_3d0fd4af6e80_2 e :=
  met_iff check_3d0fd4af6e80_2 e
example : tests check_3d0fd4af6e80_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十二条（节选）　工会应当督促所在企业、事业单位，
督促职责核对
-/
def check_3d0fd4af6e80_22 : Rule := ⟨"工会", .procedure, "督促", "所在企业、事业单位"⟩
theorem rule_3d0fd4af6e80_22 (e : Evidence) :
    review check_3d0fd4af6e80_22 e = .met ↔ fulfilled check_3d0fd4af6e80_22 e :=
  met_iff check_3d0fd4af6e80_22 e
example : tests check_3d0fd4af6e80_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十五条（节选）　机关工会应当协助行政领导加强民主制度建设、推行政务公开、改善职工生活，
协助职责核对
-/
def check_3d0fd4af6e80_25 : Rule := ⟨"机关工会", .assistance, "协助", "行政领导加强民主制度建设、推行政务公开、改善职工生活"⟩
theorem rule_3d0fd4af6e80_25 (e : Evidence) :
    review check_3d0fd4af6e80_25 e = .met ↔ fulfilled check_3d0fd4af6e80_25 e :=
  met_iff check_3d0fd4af6e80_25 e
example : tests check_3d0fd4af6e80_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十条（节选）　工会应当协助人民政府有关部门、企业、事业单位做好离休、退休职工的管理服务工作。
协助职责核对
-/
def check_3d0fd4af6e80_30 : Rule := ⟨"工会", .assistance, "协助", "人民政府有关部门、企业、事业单位做好离休、退休职工的管理服务工作"⟩
theorem rule_3d0fd4af6e80_30 (e : Evidence) :
    review check_3d0fd4af6e80_30 e = .met ↔ fulfilled check_3d0fd4af6e80_30 e :=
  met_iff check_3d0fd4af6e80_30 e
example : tests check_3d0fd4af6e80_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十四条（节选）　煤矿企业所在地的人民政府及其煤炭管理部门主要负责人，应当加强对煤矿安全生产工作的领导，
加强工作力度核对
-/
def check_837e4969f6ce_14 : Rule := ⟨"煤矿企业所在地的人民政府及其煤炭管理部门主要负责人，", .strengthen, "加强", "对煤矿安全生产工作的领导"⟩
theorem rule_837e4969f6ce_14 (e : Evidence) :
    review check_837e4969f6ce_14 e = .met ↔ fulfilled check_837e4969f6ce_14 e :=
  met_iff check_837e4969f6ce_14 e
example : tests check_837e4969f6ce_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二十六条（节选）　市、县级人民政府应当统筹财政资金，
统筹职责核对
-/
def check_87b30ca91a15_26 : Rule := ⟨"市、县级人民政府", .coordination, "统筹", "财政资金"⟩
theorem rule_87b30ca91a15_26 (e : Evidence) :
    review check_87b30ca91a15_26 e = .met ↔ fulfilled check_87b30ca91a15_26 e :=
  met_iff check_87b30ca91a15_26 e
example : tests check_87b30ca91a15_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第四十四条（节选）　从事家庭教育服务的机构和组织应当加强行业自律，
加强工作力度核对
-/
def check_54b4d3be4eb1_44 : Rule := ⟨"从事家庭教育服务的机构和组织", .strengthen, "加强", "行业自律"⟩
theorem rule_54b4d3be4eb1_44 (e : Evidence) :
    review check_54b4d3be4eb1_44 e = .met ↔ fulfilled check_54b4d3be4eb1_44 e :=
  met_iff check_54b4d3be4eb1_44 e
example : tests check_54b4d3be4eb1_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十一条（节选）　广播电台、电视台应当加强播放技术管理，
加强工作力度核对
-/
def check_3c7c0a43d31e_31 : Rule := ⟨"广播电台、电视台", .strengthen, "加强", "播放技术管理"⟩
theorem rule_3c7c0a43d31e_31 (e : Evidence) :
    review check_3c7c0a43d31e_31 e = .met ↔ fulfilled check_3c7c0a43d31e_31 e :=
  met_iff check_3c7c0a43d31e_31 e
example : tests check_3c7c0a43d31e_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第三十条（节选）　风景区管理机构应当督促相关运营单位定期对交通、游览设施进行检查和维护，
督促职责核对
-/
def check_7ccb75805a56_30 : Rule := ⟨"风景区管理机构", .procedure, "督促", "相关运营单位定期对交通、游览设施进行检查和维护"⟩
theorem rule_7ccb75805a56_30 (e : Evidence) :
    review check_7ccb75805a56_30 e = .met ↔ fulfilled check_7ccb75805a56_30 e :=
  met_iff check_7ccb75805a56_30 e
example : tests check_7ccb75805a56_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十一条（节选）　开发区应当统筹地上地下有序开发，
统筹职责核对
-/
def check_6acfc96cd556_11 : Rule := ⟨"开发区", .coordination, "统筹", "地上地下有序开发"⟩
theorem rule_6acfc96cd556_11 (e : Evidence) :
    review check_6acfc96cd556_11 e = .met ↔ fulfilled check_6acfc96cd556_11 e :=
  met_iff check_6acfc96cd556_11 e
example : tests check_6acfc96cd556_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十四条（节选）　开发区应当推动循环化改造和资源循环利用，
推动职责核对
-/
def check_6acfc96cd556_14 : Rule := ⟨"开发区", .promotion, "推动", "循环化改造和资源循环利用"⟩
theorem rule_6acfc96cd556_14 (e : Evidence) :
    review check_6acfc96cd556_14 e = .met ↔ fulfilled check_6acfc96cd556_14 e :=
  met_iff check_6acfc96cd556_14 e
example : tests check_6acfc96cd556_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十九条（节选）　在紧急抗旱期，县级以上人民政府防汛抗旱指挥机构应当组织动员本行政区域有关单位和个人投入抗旱工作；
组织职责核对
-/
def check_71cb889bf1d7_29 : Rule := ⟨"在紧急抗旱期，县级以上人民政府防汛抗旱指挥机构", .coordination, "组织", "动员本行政区域有关单位和个人投入抗旱工作"⟩
theorem rule_71cb889bf1d7_29 (e : Evidence) :
    review check_71cb889bf1d7_29 e = .met ↔ fulfilled check_71cb889bf1d7_29 e :=
  met_iff check_71cb889bf1d7_29 e
example : tests check_71cb889bf1d7_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十三条（节选）　发生干旱灾害，县级以上人民政府环境保护和水行政主管部门应当加强水质监测，
加强工作力度核对
-/
def check_71cb889bf1d7_33 : Rule := ⟨"发生干旱灾害，县级以上人民政府环境保护和水行政主管部门", .strengthen, "加强", "水质监测"⟩
theorem rule_71cb889bf1d7_33 (e : Evidence) :
    review check_71cb889bf1d7_33 e = .met ↔ fulfilled check_71cb889bf1d7_33 e :=
  met_iff check_71cb889bf1d7_33 e
example : tests check_71cb889bf1d7_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十六条（节选）　省人民政府统计主管部门应当会同有关部门探索建立反映数据要素的数字经济统计指标体系，
会同职责核对
-/
def check_bd71bb2d39e5_26 : Rule := ⟨"省人民政府统计主管部门", .coordination, "会同有关部门", "探索建立反映数据要素的数字经济统计指标体系"⟩
theorem rule_bd71bb2d39e5_26 (e : Evidence) :
    review check_bd71bb2d39e5_26 e = .met ↔ fulfilled check_bd71bb2d39e5_26 e :=
  met_iff check_bd71bb2d39e5_26 e
example : tests check_bd71bb2d39e5_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第二十九条（节选）　市场主体开展数据收集、存储、使用、加工等活动，应当加强数据质量管理，
加强工作力度核对
-/
def check_bd71bb2d39e5_29 : Rule := ⟨"市场主体开展数据收集、存储、使用、加工等活动，", .strengthen, "加强", "数据质量管理"⟩
theorem rule_bd71bb2d39e5_29 (e : Evidence) :
    review check_bd71bb2d39e5_29 e = .met ↔ fulfilled check_bd71bb2d39e5_29 e :=
  met_iff check_bd71bb2d39e5_29 e
example : tests check_bd71bb2d39e5_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第七条（节选）　民间收藏的近现代文物、古陶瓷、古青铜器等珍贵文物，国有文物收藏单位应当加强征集和收藏工作。
加强工作力度核对
-/
def check_bd47c9e6c64a_7 : Rule := ⟨"民间收藏的近现代文物、古陶瓷、古青铜器等珍贵文物，国有文物收藏单位", .strengthen, "加强", "征集和收藏工作"⟩
theorem rule_bd47c9e6c64a_7 (e : Evidence) :
    review check_bd47c9e6c64a_7 e = .met ↔ fulfilled check_bd47c9e6c64a_7 e :=
  met_iff check_bd47c9e6c64a_7 e
example : tests check_bd47c9e6c64a_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第四十条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_83579ad42747_40 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_83579ad42747_40 (e : Evidence) :
    review check_83579ad42747_40 e = .met ↔ fulfilled check_83579ad42747_40 e :=
  met_iff check_83579ad42747_40 e
example : tests check_83579ad42747_40 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第六条（节选）　县级以上人民政府及其有关部门和新闻媒体应当加强机动车排气污染防治工作的宣传。
加强工作力度核对
-/
def check_3ba297b75882_6 : Rule := ⟨"县级以上人民政府及其有关部门和新闻媒体", .strengthen, "加强", "机动车排气污染防治工作的宣传"⟩
theorem rule_3ba297b75882_6 (e : Evidence) :
    review check_3ba297b75882_6 e = .met ↔ fulfilled check_3ba297b75882_6 e :=
  met_iff check_3ba297b75882_6 e
example : tests check_3ba297b75882_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第三十九条（节选）　档案馆应当加强对散存民间的文献、手稿、书信、声像资料、实物等红色档案的征集，
加强工作力度核对
-/
def check_df63097d177b_39 : Rule := ⟨"档案馆", .strengthen, "加强", "对散存民间的文献、手稿、书信、声像资料、实物等红色档案的征集"⟩
theorem rule_df63097d177b_39 (e : Evidence) :
    review check_df63097d177b_39 e = .met ↔ fulfilled check_df63097d177b_39 e :=
  met_iff check_df63097d177b_39 e
example : tests check_df63097d177b_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十五条（节选）　省级森林公园自批准设立之日起十八个月内，设区的市人民政府林业主管部门应当组织编制完成森林公园总体规划。
组织职责核对
-/
def check_afc61c98027f_15 : Rule := ⟨"省级森林公园自批准设立之日起十八个月内，设区的市人民政府林业主管部门", .coordination, "组织", "编制完成森林公园总体规划"⟩
theorem rule_afc61c98027f_15 (e : Evidence) :
    review check_afc61c98027f_15 e = .met ↔ fulfilled check_afc61c98027f_15 e :=
  met_iff check_afc61c98027f_15 e
example : tests check_afc61c98027f_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第三十五条（节选）　武夷山国家公园内的建设应当统筹保护与发展的关系，
统筹职责核对
-/
def check_48e7f3ed55fa_35 : Rule := ⟨"武夷山国家公园内的建设", .coordination, "统筹", "保护与发展的关系"⟩
theorem rule_48e7f3ed55fa_35 (e : Evidence) :
    review check_48e7f3ed55fa_35 e = .met ↔ fulfilled check_48e7f3ed55fa_35 e :=
  met_iff check_48e7f3ed55fa_35 e
example : tests check_48e7f3ed55fa_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十六条（节选）　气象灾害应急预案启动后，县级以上气象主管机构应当组织所属气象台站对气象灾害进行跟踪监测，
组织职责核对
-/
def check_161f3c56700e_36 : Rule := ⟨"气象灾害应急预案启动后，县级以上气象主管机构", .coordination, "组织", "所属气象台站对气象灾害进行跟踪监测"⟩
theorem rule_161f3c56700e_36 (e : Evidence) :
    review check_161f3c56700e_36 e = .met ↔ fulfilled check_161f3c56700e_36 e :=
  met_iff check_161f3c56700e_36 e
example : tests check_161f3c56700e_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十四条（节选）　有关部门在规划、审批可能影响已建的永久性测量标志、卫星导航定位基准站、仪器检定场专用测量标志使用土地和使用效能的项目前，应当征求省人民政府自然资源主管部门的意见。
征求职责核对
-/
def check_7233263cad29_34 : Rule := ⟨"有关部门在规划、审批可能影响已建的永久性测量标志、卫星导航定位基准站、仪器检定场专用测量标志使用土地和使用效能的项目前，", .procedure, "征求", "省人民政府自然资源主管部门的意见"⟩
theorem rule_7233263cad29_34 (e : Evidence) :
    review check_7233263cad29_34 e = .met ↔ fulfilled check_7233263cad29_34 e :=
  met_iff check_7233263cad29_34 e
example : tests check_7233263cad29_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十九条（节选）　发生火灾的单位和相关人员应当配合事故调查，
配合职责核对
-/
def check_af7a4912421b_59 : Rule := ⟨"发生火灾的单位和相关人员", .assistance, "配合", "事故调查"⟩
theorem rule_af7a4912421b_59 (e : Evidence) :
    review check_af7a4912421b_59 e = .met ↔ fulfilled check_af7a4912421b_59 e :=
  met_iff check_af7a4912421b_59 e
example : tests check_af7a4912421b_59 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十七条（节选）　省爱卫会应当督促有关部门落实爱国卫生相关工作任务；
督促职责核对
-/
def check_980be898e706_37 : Rule := ⟨"省爱卫会", .procedure, "督促", "有关部门落实爱国卫生相关工作任务"⟩
theorem rule_980be898e706_37 (e : Evidence) :
    review check_980be898e706_37 e = .met ↔ fulfilled check_980be898e706_37 e :=
  met_iff check_980be898e706_37 e
example : tests check_980be898e706_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第六条（节选）　企业采取承包、租赁和其他方式经营的，其环境污染防治责任由经营者承担，发包人和出租人应当督促经营者落实环境污染防治措施。
督促职责核对
-/
def check_d9d8aef24565_6 : Rule := ⟨"企业采取承包、租赁和其他方式经营的，其环境污染防治责任由经营者承担，发包人和出租人", .procedure, "督促", "经营者落实环境污染防治措施"⟩
theorem rule_d9d8aef24565_6 (e : Evidence) :
    review check_d9d8aef24565_6 e = .met ↔ fulfilled check_d9d8aef24565_6 e :=
  met_iff check_d9d8aef24565_6 e
example : tests check_d9d8aef24565_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第四十六条（节选）　设区的市、县（市、区）人民政府及相关部门、乡（镇）人民政府、街道办事处应当鼓励和支持志愿者、志愿服务组织和其他组织开展生活垃圾分类的宣传、示范、监督等活动，
鼓励支持职责核对
-/
def check_65e1f07e5d9b_46 : Rule := ⟨"设区的市、县（市、区）人民政府及相关部门、乡（镇）人民政府、街道办事处", .combined, "鼓励和支持", "志愿者、志愿服务组织和其他组织开展生活垃圾分类的宣传、示范、监督等活动"⟩
theorem rule_65e1f07e5d9b_46 (e : Evidence) :
    review check_65e1f07e5d9b_46 e = .met ↔ fulfilled check_65e1f07e5d9b_46 e :=
  met_iff check_65e1f07e5d9b_46 e
example : tests check_65e1f07e5d9b_46 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第四十三条（节选）　县（市、区）、乡镇（街道）、村（社区）综治中心应当加强纠纷多元化解综合性服务平台建设，
加强工作力度核对
-/
def check_0c592052d1b8_43 : Rule := ⟨"县（市、区）、乡镇（街道）、村（社区）综治中心", .strengthen, "加强", "纠纷多元化解综合性服务平台建设"⟩
theorem rule_0c592052d1b8_43 (e : Evidence) :
    review check_0c592052d1b8_43 e = .met ↔ fulfilled check_0c592052d1b8_43 e :=
  met_iff check_0c592052d1b8_43 e
example : tests check_0c592052d1b8_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第五十二条（节选）　开采矿产资源，采矿权人应当加强对矿石损失、贫化的管理，
加强工作力度核对
-/
def check_bf45389dc0e3_52 : Rule := ⟨"开采矿产资源，采矿权人", .strengthen, "加强", "对矿石损失、贫化的管理"⟩
theorem rule_bf45389dc0e3_52 (e : Evidence) :
    review check_bf45389dc0e3_52 e = .met ↔ fulfilled check_bf45389dc0e3_52 e :=
  met_iff check_bf45389dc0e3_52 e
example : tests check_bf45389dc0e3_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第十八条（节选）　社会各界都应当组织参加各类科普活动。
组织职责核对
-/
def check_3e9b7ef3c1a1_18 : Rule := ⟨"社会各界都", .coordination, "组织", "参加各类科普活动"⟩
theorem rule_3e9b7ef3c1a1_18 (e : Evidence) :
    review check_3e9b7ef3c1a1_18 e = .met ↔ fulfilled check_3e9b7ef3c1a1_18 e :=
  met_iff check_3e9b7ef3c1a1_18 e
example : tests check_3e9b7ef3c1a1_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十五条（节选）　常务委员会法制工作机构编制立法规划和拟订年度立法计划时，应当会同省人民代表大会专门委员会、常务委员会工作机构、省人民政府承担法制工作的部门进行研究论证，
会同职责核对
-/
def check_797d3d25c0f4_15 : Rule := ⟨"常务委员会法制工作机构编制立法规划和拟订年度立法计划时，", .coordination, "会同", "省人民代表大会专门委员会、常务委员会工作机构、省人民政府承担法制工作的部门进行研究论证"⟩
theorem rule_797d3d25c0f4_15 (e : Evidence) :
    review check_797d3d25c0f4_15 e = .met ↔ fulfilled check_797d3d25c0f4_15 e :=
  met_iff check_797d3d25c0f4_15 e
example : tests check_797d3d25c0f4_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十八条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_797d3d25c0f4_28 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_797d3d25c0f4_28 (e : Evidence) :
    review check_797d3d25c0f4_28 e = .met ↔ fulfilled check_797d3d25c0f4_28 e :=
  met_iff check_797d3d25c0f4_28 e
example : tests check_797d3d25c0f4_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十六条（节选）　常务委员会会议审议法规案时，应当邀请有关的省人民代表大会代表列席会议，
邀请职责核对
-/
def check_797d3d25c0f4_46 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的省人民代表大会代表列席会议"⟩
theorem rule_797d3d25c0f4_46 (e : Evidence) :
    review check_797d3d25c0f4_46 e = .met ↔ fulfilled check_797d3d25c0f4_46 e :=
  met_iff check_797d3d25c0f4_46 e
example : tests check_797d3d25c0f4_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十条（节选）　报请批准机关应当派人列席分组会议听取意见，
派员职责核对
-/
def check_797d3d25c0f4_60 : Rule := ⟨"报请批准机关", .delegation, "派人", "列席分组会议听取意见"⟩
theorem rule_797d3d25c0f4_60 (e : Evidence) :
    review check_797d3d25c0f4_60 e = .met ↔ fulfilled check_797d3d25c0f4_60 e :=
  met_iff check_797d3d25c0f4_60 e
example : tests check_797d3d25c0f4_60 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第五条（节选）　县级以上人民政府有关部门和单位应当配合财政主管部门依法履行财政监督职责。
配合职责核对
-/
def check_423aa4a7cf33_5 : Rule := ⟨"县级以上人民政府有关部门和单位", .assistance, "配合", "财政主管部门依法履行财政监督职责"⟩
theorem rule_423aa4a7cf33_5 (e : Evidence) :
    review check_423aa4a7cf33_5 e = .met ↔ fulfilled check_423aa4a7cf33_5 e :=
  met_iff check_423aa4a7cf33_5 e
example : tests check_423aa4a7cf33_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十五条（节选）　省发展改革主管部门应当会同生态环境、交通运输、自然资源、水利等部门负责编制沿湖岸线资源保护与利用规划，
会同职责核对
-/
def check_ec50cc93b5b7_25 : Rule := ⟨"省发展改革主管部门", .coordination, "会同", "生态环境、交通运输、自然资源、水利等部门负责编制沿湖岸线资源保护与利用规划"⟩
theorem rule_ec50cc93b5b7_25 (e : Evidence) :
    review check_ec50cc93b5b7_25 e = .met ↔ fulfilled check_ec50cc93b5b7_25 e :=
  met_iff check_ec50cc93b5b7_25 e
example : tests check_ec50cc93b5b7_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十七条（节选）　在滨湖控制开发带内，各级人民政府应当加强坡耕地、沿湖沙山及交通沿线侧坡等水土流失重点预防区和治理区的治理。
加强工作力度核对
-/
def check_ec50cc93b5b7_27 : Rule := ⟨"在滨湖控制开发带内，各级人民政府", .strengthen, "加强", "坡耕地、沿湖沙山及交通沿线侧坡等水土流失重点预防区和治理区的治理"⟩
theorem rule_ec50cc93b5b7_27 (e : Evidence) :
    review check_ec50cc93b5b7_27 e = .met ↔ fulfilled check_ec50cc93b5b7_27 e :=
  met_iff check_ec50cc93b5b7_27 e
example : tests check_ec50cc93b5b7_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十三条（节选）　在鄱阳湖生态经济区内，县级以上人民政府应当统筹安排建设城镇污水集中处理设施及配套管网，
统筹职责核对
-/
def check_ec50cc93b5b7_43 : Rule := ⟨"在鄱阳湖生态经济区内，县级以上人民政府", .coordination, "统筹", "安排建设城镇污水集中处理设施及配套管网"⟩
theorem rule_ec50cc93b5b7_43 (e : Evidence) :
    review check_ec50cc93b5b7_43 e = .met ↔ fulfilled check_ec50cc93b5b7_43 e :=
  met_iff check_ec50cc93b5b7_43 e
example : tests check_ec50cc93b5b7_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
