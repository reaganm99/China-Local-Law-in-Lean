import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第七条（节选）　新闻媒体应当加强对义务植树和国土绿化的宣传，
加强工作力度核对
-/
def check_8070c128766c_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对义务植树和国土绿化的宣传"⟩
theorem rule_8070c128766c_7 (e : Evidence) :
    review check_8070c128766c_7 e = .met ↔ fulfilled check_8070c128766c_7 e :=
  met_iff check_8070c128766c_7 e
example : tests check_8070c128766c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区乌海市及周边地区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b2e3513225
原文节选
第十条（节选）　中小产能矿山开采企业集中的区域在编制矿区环境治理规划时，应当统筹部署矿山开采企业的排土场、临时排矸场和道路建设，
统筹职责核对
-/
def check_53686dbd0bf8_10 : Rule := ⟨"中小产能矿山开采企业集中的区域在编制矿区环境治理规划时，", .coordination, "统筹", "部署矿山开采企业的排土场、临时排矸场和道路建设"⟩
theorem rule_53686dbd0bf8_10 (e : Evidence) :
    review check_53686dbd0bf8_10 e = .met ↔ fulfilled check_53686dbd0bf8_10 e :=
  met_iff check_53686dbd0bf8_10 e
example : tests check_53686dbd0bf8_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第三十一条（节选）　常务委员会代表工作委员会应当推进重点督促办理代表建议、批评和意见持续办理落实，
推进职责核对
-/
def check_9fc243516b90_31 : Rule := ⟨"常务委员会代表工作委员会", .promotion, "推进", "重点督促办理代表建议、批评和意见持续办理落实"⟩
theorem rule_9fc243516b90_31 (e : Evidence) :
    review check_9fc243516b90_31 e = .met ↔ fulfilled check_9fc243516b90_31 e :=
  met_iff check_9fc243516b90_31 e
example : tests check_9fc243516b90_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_da16ed88b4cb_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_da16ed88b4cb_21 (e : Evidence) :
    review check_da16ed88b4cb_21 e = .met ↔ fulfilled check_da16ed88b4cb_21 e :=
  met_iff check_da16ed88b4cb_21 e
example : tests check_da16ed88b4cb_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第三十五条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_da16ed88b4cb_35 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_da16ed88b4cb_35 (e : Evidence) :
    review check_da16ed88b4cb_35 e = .met ↔ fulfilled check_da16ed88b4cb_35 e :=
  met_iff check_da16ed88b4cb_35 e
example : tests check_da16ed88b4cb_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第五十四条（节选）　常务委员会分组会议审查报请批准的地方性法规、自治条例和单行条例时，报请机关应当派人到会听取意见，
派员职责核对
-/
def check_da16ed88b4cb_54 : Rule := ⟨"常务委员会分组会议审查报请批准的地方性法规、自治条例和单行条例时，报请机关", .delegation, "派人", "到会听取意见"⟩
theorem rule_da16ed88b4cb_54 (e : Evidence) :
    review check_da16ed88b4cb_54 e = .met ↔ fulfilled check_da16ed88b4cb_54 e :=
  met_iff check_da16ed88b4cb_54 e
example : tests check_da16ed88b4cb_54 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第五十条（节选）　常务委员会应当听取代表对各方面工作提出的建议、批评和意见，
听取职责核对
-/
def check_3f6593e7d9cb_50 : Rule := ⟨"常务委员会", .procedure, "听取", "代表对各方面工作提出的建议、批评和意见"⟩
theorem rule_3f6593e7d9cb_50 (e : Evidence) :
    review check_3f6593e7d9cb_50 e = .met ↔ fulfilled check_3f6593e7d9cb_50 e :=
  met_iff check_3f6593e7d9cb_50 e
example : tests check_3f6593e7d9cb_50 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第十条（节选）　自治区级、盟和设区的市级供销合作社联合社应当加强本行政区域内供销合作社的行业管理、政策协调、资产监管、教育培训。
加强工作力度核对
-/
def check_a4a016223cd9_10 : Rule := ⟨"自治区级、盟和设区的市级供销合作社联合社", .strengthen, "加强", "本行政区域内供销合作社的行业管理、政策协调、资产监管、教育培训"⟩
theorem rule_a4a016223cd9_10 (e : Evidence) :
    review check_a4a016223cd9_10 e = .met ↔ fulfilled check_a4a016223cd9_10 e :=
  met_iff check_a4a016223cd9_10 e
example : tests check_a4a016223cd9_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十条（节选）　旗县级供销合作社联合社应当统筹本行政区域内供销合作社资源，
统筹职责核对
-/
def check_a4a016223cd9_20 : Rule := ⟨"旗县级供销合作社联合社", .coordination, "统筹", "本行政区域内供销合作社资源"⟩
theorem rule_a4a016223cd9_20 (e : Evidence) :
    review check_a4a016223cd9_20 e = .met ↔ fulfilled check_a4a016223cd9_20 e :=
  met_iff check_a4a016223cd9_20 e
example : tests check_a4a016223cd9_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第二十八条（节选）　旗县级以上人民政府及其发展改革、商务等部门应当支持边境地区加快城乡物流基础设施建设，
支持职责核对
-/
def check_03e33d7493e5_28 : Rule := ⟨"旗县级以上人民政府及其发展改革、商务等部门", .assistance, "支持", "边境地区加快城乡物流基础设施建设"⟩
theorem rule_03e33d7493e5_28 (e : Evidence) :
    review check_03e33d7493e5_28 e = .met ↔ fulfilled check_03e33d7493e5_28 e :=
  met_iff check_03e33d7493e5_28 e
example : tests check_03e33d7493e5_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第四十三条（节选）　自治区人民政府及其有关部门应当统筹边境地区产业、贸易、通道和平台建设，
统筹职责核对
-/
def check_03e33d7493e5_43 : Rule := ⟨"自治区人民政府及其有关部门", .coordination, "统筹", "边境地区产业、贸易、通道和平台建设"⟩
theorem rule_03e33d7493e5_43 (e : Evidence) :
    review check_03e33d7493e5_43 e = .met ↔ fulfilled check_03e33d7493e5_43 e :=
  met_iff check_03e33d7493e5_43 e
example : tests check_03e33d7493e5_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区促进边境地区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae274c8475a4
原文节选
第五十条（节选）　旗县级以上人民政府应当推进边境地区建设产业聚集、商贸流通、生态宜居的中心城镇；
推进职责核对
-/
def check_03e33d7493e5_50 : Rule := ⟨"旗县级以上人民政府", .promotion, "推进", "边境地区建设产业聚集、商贸流通、生态宜居的中心城镇"⟩
theorem rule_03e33d7493e5_50 (e : Evidence) :
    review check_03e33d7493e5_50 e = .met ↔ fulfilled check_03e33d7493e5_50 e :=
  met_iff check_03e33d7493e5_50 e
example : tests check_03e33d7493e5_50 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第四条（节选）　苏木乡镇人民政府、街道办事处应当加强对拖欠农民工工资矛盾的排查和调处工作，
加强工作力度核对
-/
def check_fc13c1e6f29c_4 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .strengthen, "加强", "对拖欠农民工工资矛盾的排查和调处工作"⟩
theorem rule_fc13c1e6f29c_4 (e : Evidence) :
    review check_fc13c1e6f29c_4 e = .met ↔ fulfilled check_fc13c1e6f29c_4 e :=
  met_iff check_fc13c1e6f29c_4 e
example : tests check_fc13c1e6f29c_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第二十九条（节选）　自治区人民政府、盟行政公署和设区的市人民政府国有资产监督管理机构以及旗县级人民政府确定的履行出资人职责的机构，应当加强对所属国有企业农民工用工管理的指导和监督，
加强工作力度核对
-/
def check_fc13c1e6f29c_29 : Rule := ⟨"自治区人民政府、盟行政公署和设区的市人民政府国有资产监督管理机构以及旗县级人民政府确定的履行出资人职责的机构，", .strengthen, "加强", "对所属国有企业农民工用工管理的指导和监督"⟩
theorem rule_fc13c1e6f29c_29 (e : Evidence) :
    review check_fc13c1e6f29c_29 e = .met ↔ fulfilled check_fc13c1e6f29c_29 e :=
  met_iff check_fc13c1e6f29c_29 e
example : tests check_fc13c1e6f29c_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十二条（节选）　人力资源社会保障、司法行政、信访等部门以及相关行业工程建设主管部门应当支持农民工依法通过和解、调解等方式维护合法权益。
支持职责核对
-/
def check_fc13c1e6f29c_32 : Rule := ⟨"人力资源社会保障、司法行政、信访等部门以及相关行业工程建设主管部门", .assistance, "支持", "农民工依法通过和解、调解等方式维护合法权益"⟩
theorem rule_fc13c1e6f29c_32 (e : Evidence) :
    review check_fc13c1e6f29c_32 e = .met ↔ fulfilled check_fc13c1e6f29c_32 e :=
  met_iff check_fc13c1e6f29c_32 e
example : tests check_fc13c1e6f29c_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第十五条（节选）　工会、共青团、妇联、残联等社会团体，应当加强相应人群的体育健身组织建设，
加强工作力度核对
-/
def check_1ed447b22618_15 : Rule := ⟨"工会、共青团、妇联、残联等社会团体，", .strengthen, "加强", "相应人群的体育健身组织建设"⟩
theorem rule_1ed447b22618_15 (e : Evidence) :
    review check_1ed447b22618_15 e = .met ↔ fulfilled check_1ed447b22618_15 e :=
  met_iff check_1ed447b22618_15 e
example : tests check_1ed447b22618_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二十三条（节选）　苏木乡级人民政府和街道办事处应当加强体育健身站点的建设与管理工作，
加强工作力度核对
-/
def check_1ed447b22618_23 : Rule := ⟨"苏木乡级人民政府和街道办事处", .strengthen, "加强", "体育健身站点的建设与管理工作"⟩
theorem rule_1ed447b22618_23 (e : Evidence) :
    review check_1ed447b22618_23 e = .met ↔ fulfilled check_1ed447b22618_23 e :=
  met_iff check_1ed447b22618_23 e
example : tests check_1ed447b22618_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强养老服务的公益宣传。
加强工作力度核对
-/
def check_91f81fe3da07_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "养老服务的公益宣传"⟩
theorem rule_91f81fe3da07_8 (e : Evidence) :
    review check_91f81fe3da07_8 e = .met ↔ fulfilled check_91f81fe3da07_8 e :=
  met_iff check_91f81fe3da07_8 e
example : tests check_91f81fe3da07_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第四条（节选）　劳动保障行政部门在劳动保障监察工作中应当听取工会组织的意见和建议。
听取职责核对
-/
def check_84d842b52e57_4 : Rule := ⟨"劳动保障行政部门在劳动保障监察工作中", .procedure, "听取", "工会组织的意见和建议"⟩
theorem rule_84d842b52e57_4 (e : Evidence) :
    review check_84d842b52e57_4 e = .met ↔ fulfilled check_84d842b52e57_4 e :=
  met_iff check_84d842b52e57_4 e
example : tests check_84d842b52e57_4 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第十五条（节选）　苏木乡镇人民政府、街道办事处应当指导居民委员会、嘎查村民委员会开展反家庭暴力宣传教育。
指导职责核对
-/
def check_ac0b4c0a419e_15 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .assistance, "指导", "居民委员会、嘎查村民委员会开展反家庭暴力宣传教育"⟩
theorem rule_ac0b4c0a419e_15 (e : Evidence) :
    review check_ac0b4c0a419e_15 e = .met ↔ fulfilled check_ac0b4c0a419e_15 e :=
  met_iff check_ac0b4c0a419e_15 e
example : tests check_ac0b4c0a419e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十一条（节选）　因公路、城市道路和城市轨道交通运行排放噪声造成严重污染的，盟行政公署、设区的市人民政府、旗县级人民政府应当组织生态环境、自然资源、住房城乡建设、交通运输等有关部门和其他有关单位对噪声污染情况进行调查评估和责任认定，
组织职责核对
-/
def check_66d365ca3cf3_21 : Rule := ⟨"因公路、城市道路和城市轨道交通运行排放噪声造成严重污染的，盟行政公署、设区的市人民政府、旗县级人民政府", .coordination, "组织", "生态环境、自然资源、住房城乡建设、交通运输等有关部门和其他有关单位对噪声污染情况进行调查评估和责任认定"⟩
theorem rule_66d365ca3cf3_21 (e : Evidence) :
    review check_66d365ca3cf3_21 e = .met ↔ fulfilled check_66d365ca3cf3_21 e :=
  met_iff check_66d365ca3cf3_21 e
example : tests check_66d365ca3cf3_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十五条（节选）　作出房屋征收决定前，设区的市人民政府、旗县级人民政府应当组织召开社会稳定风险评估论证会，
组织职责核对
-/
def check_ffa789dfe62e_15 : Rule := ⟨"作出房屋征收决定前，设区的市人民政府、旗县级人民政府", .coordination, "组织", "召开社会稳定风险评估论证会"⟩
theorem rule_ffa789dfe62e_15 (e : Evidence) :
    review check_ffa789dfe62e_15 e = .met ↔ fulfilled check_ffa789dfe62e_15 e :=
  met_iff check_ffa789dfe62e_15 e
example : tests check_ffa789dfe62e_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b495ebbd6187b
原文节选
第四条（节选）　苏木乡镇人民政府、街道办事处应当配合做好地方病防治有关工作。
配合职责核对
-/
def check_d67b3554f5c8_4 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .assistance, "配合", "做好地方病防治有关工作"⟩
theorem rule_d67b3554f5c8_4 (e : Evidence) :
    review check_d67b3554f5c8_4 e = .met ↔ fulfilled check_d67b3554f5c8_4 e :=
  met_iff check_d67b3554f5c8_4 e
example : tests check_d67b3554f5c8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二十七条（节选）　历史文化名城、名镇、名村依法批准公布后，城市、旗县人民政府应当组织编制历史文化名城、名镇、名村保护规划，
组织职责核对
-/
def check_cb61adabdd67_27 : Rule := ⟨"历史文化名城、名镇、名村依法批准公布后，城市、旗县人民政府", .coordination, "组织", "编制历史文化名城、名镇、名村保护规划"⟩
theorem rule_cb61adabdd67_27 (e : Evidence) :
    review check_cb61adabdd67_27 e = .met ↔ fulfilled check_cb61adabdd67_27 e :=
  met_iff check_cb61adabdd67_27 e
example : tests check_cb61adabdd67_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第十条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位及其职工、个体工商户及其从业人员，应当参加职工基本医疗保险。
参加职责核对
-/
def check_0900a18a86fb_10 : Rule := ⟨"国家机关、社会团体、企业事业单位、民办非企业单位及其职工、个体工商户及其从业人员，", .procedure, "参加", "职工基本医疗保险"⟩
theorem rule_0900a18a86fb_10 (e : Evidence) :
    review check_0900a18a86fb_10 e = .met ↔ fulfilled check_0900a18a86fb_10 e :=
  met_iff check_0900a18a86fb_10 e
example : tests check_0900a18a86fb_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第四十二条（节选）　旗县级以上人民政府应当推进城中村、棚户区改造，
推进职责核对
-/
def check_d4b55fb3a4a9_42 : Rule := ⟨"旗县级以上人民政府", .promotion, "推进", "城中村、棚户区改造"⟩
theorem rule_d4b55fb3a4a9_42 (e : Evidence) :
    review check_d4b55fb3a4a9_42 e = .met ↔ fulfilled check_d4b55fb3a4a9_42 e :=
  met_iff check_d4b55fb3a4a9_42 e
example : tests check_d4b55fb3a4a9_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018541f6ac170ee1
原文节选
第三十二条（节选）　供水、排水、污水处理、供电、供气、供热、垃圾处理、通信等市政基础设施的运行管理单位和轨道交通运营单位、管线施工和运营单位，应当加强设备、设施日常维护和施工现场安全管理，
加强工作力度核对
-/
def check_fafc701849f9_32 : Rule := ⟨"供水、排水、污水处理、供电、供气、供热、垃圾处理、通信等市政基础设施的运行管理单位和轨道交通运营单位、管线施工和运营单位，", .strengthen, "加强", "设备、设施日常维护和施工现场安全管理"⟩
theorem rule_fafc701849f9_32 (e : Evidence) :
    review check_fafc701849f9_32 e = .met ↔ fulfilled check_fafc701849f9_32 e :=
  met_iff check_fafc701849f9_32 e
example : tests check_fafc701849f9_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第十一条（节选）　自治区应当加强农牧业基础设施建设，
加强工作力度核对
-/
def check_fdeaff023468_11 : Rule := ⟨"自治区", .strengthen, "加强", "农牧业基础设施建设"⟩
theorem rule_fdeaff023468_11 (e : Evidence) :
    review check_fdeaff023468_11 e = .met ↔ fulfilled check_fdeaff023468_11 e :=
  met_iff check_fdeaff023468_11 e
example : tests check_fdeaff023468_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第四十条（节选）　各级人民政府应当推进法治乡村建设，
推进职责核对
-/
def check_fdeaff023468_40 : Rule := ⟨"各级人民政府", .promotion, "推进", "法治乡村建设"⟩
theorem rule_fdeaff023468_40 (e : Evidence) :
    review check_fdeaff023468_40 e = .met ↔ fulfilled check_fdeaff023468_40 e :=
  met_iff check_fdeaff023468_40 e
example : tests check_fdeaff023468_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第八条（节选）　广播、电视、报刊、网络等新闻媒体应当加强体育文化宣传，
加强工作力度核对
-/
def check_35eaa63dfc74_8 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .strengthen, "加强", "体育文化宣传"⟩
theorem rule_35eaa63dfc74_8 (e : Evidence) :
    review check_35eaa63dfc74_8 e = .met ↔ fulfilled check_35eaa63dfc74_8 e :=
  met_iff check_35eaa63dfc74_8 e
example : tests check_35eaa63dfc74_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第五条（节选）　国家机关及其所属部门，企业、事业单位和社会组织应当支持工会依法开展工作。
支持职责核对
-/
def check_f543a1a9dfc6_5 : Rule := ⟨"国家机关及其所属部门，企业、事业单位和社会组织", .assistance, "支持", "工会依法开展工作"⟩
theorem rule_f543a1a9dfc6_5 (e : Evidence) :
    review check_f543a1a9dfc6_5 e = .met ↔ fulfilled check_f543a1a9dfc6_5 e :=
  met_iff check_f543a1a9dfc6_5 e
example : tests check_f543a1a9dfc6_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第七条（节选）　工会应当加强职工思想政治引领，
加强工作力度核对
-/
def check_f543a1a9dfc6_7 : Rule := ⟨"工会", .strengthen, "加强", "职工思想政治引领"⟩
theorem rule_f543a1a9dfc6_7 (e : Evidence) :
    review check_f543a1a9dfc6_7 e = .met ↔ fulfilled check_f543a1a9dfc6_7 e :=
  met_iff check_f543a1a9dfc6_7 e
example : tests check_f543a1a9dfc6_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第三十七条（节选）　企业、事业单位、社会组织研究经营管理和发展的重大问题时应当听取工会的意见；
听取职责核对
-/
def check_f543a1a9dfc6_37 : Rule := ⟨"企业、事业单位、社会组织研究经营管理和发展的重大问题时", .procedure, "听取", "工会的意见"⟩
theorem rule_f543a1a9dfc6_37 (e : Evidence) :
    review check_f543a1a9dfc6_37 e = .met ↔ fulfilled check_f543a1a9dfc6_37 e :=
  met_iff check_f543a1a9dfc6_37 e
example : tests check_f543a1a9dfc6_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十三条（节选）　因公共利益需要征收工会办公和开展活动的场地、设施等不动产的，作出征收决定的人民政府应当组织对不动产价值依法进行评估，
组织职责核对
-/
def check_f543a1a9dfc6_43 : Rule := ⟨"因公共利益需要征收工会办公和开展活动的场地、设施等不动产的，作出征收决定的人民政府", .coordination, "组织", "对不动产价值依法进行评估"⟩
theorem rule_f543a1a9dfc6_43 (e : Evidence) :
    review check_f543a1a9dfc6_43 e = .met ↔ fulfilled check_f543a1a9dfc6_43 e :=
  met_iff check_f543a1a9dfc6_43 e
example : tests check_f543a1a9dfc6_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第五条（节选）　嘎查村民委员会应当协助苏木、乡、民族乡、镇人民政府开展工作。
协助职责核对
-/
def check_701d4899eb57_5 : Rule := ⟨"嘎查村民委员会", .assistance, "协助", "苏木、乡、民族乡、镇人民政府开展工作"⟩
theorem rule_701d4899eb57_5 (e : Evidence) :
    review check_701d4899eb57_5 e = .met ↔ fulfilled check_701d4899eb57_5 e :=
  met_iff check_701d4899eb57_5 e
example : tests check_701d4899eb57_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第八条（节选）　旗县级以上人民政府及其有关部门和残疾人联合会应当加强工作联动，
加强工作力度核对
-/
def check_19b0aed66228_8 : Rule := ⟨"旗县级以上人民政府及其有关部门和残疾人联合会", .strengthen, "加强", "工作联动"⟩
theorem rule_19b0aed66228_8 (e : Evidence) :
    review check_19b0aed66228_8 e = .met ↔ fulfilled check_19b0aed66228_8 e :=
  met_iff check_19b0aed66228_8 e
example : tests check_19b0aed66228_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第二十七条（节选）　旗县级以上人民政府人力资源和社会保障部门以及残疾人联合会应当加大残疾人职业技能培训力度，
加强工作力度核对
-/
def check_19b0aed66228_27 : Rule := ⟨"旗县级以上人民政府人力资源和社会保障部门以及残疾人联合会", .strengthen, "加大", "残疾人职业技能培训力度"⟩
theorem rule_19b0aed66228_27 (e : Evidence) :
    review check_19b0aed66228_27 e = .met ↔ fulfilled check_19b0aed66228_27 e :=
  met_iff check_19b0aed66228_27 e
example : tests check_19b0aed66228_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第六条（节选）　苏木乡镇人民政府、街道办事处应当协助有关部门做好本辖区的节能监督管理工作。
协助职责核对
-/
def check_bba3928a378a_6 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .assistance, "协助", "有关部门做好本辖区的节能监督管理工作"⟩
theorem rule_bba3928a378a_6 (e : Evidence) :
    review check_bba3928a378a_6 e = .met ↔ fulfilled check_bba3928a378a_6 e :=
  met_iff check_bba3928a378a_6 e
example : tests check_bba3928a378a_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第八条（节选）　旗县级以上人民政府及其部门、新闻媒体、学校、企业事业单位、社区等应当加强节能宣传教育，
加强工作力度核对
-/
def check_bba3928a378a_8 : Rule := ⟨"旗县级以上人民政府及其部门、新闻媒体、学校、企业事业单位、社区等", .strengthen, "加强", "节能宣传教育"⟩
theorem rule_bba3928a378a_8 (e : Evidence) :
    review check_bba3928a378a_8 e = .met ↔ fulfilled check_bba3928a378a_8 e :=
  met_iff check_bba3928a378a_8 e
example : tests check_bba3928a378a_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十条（节选）　经批准的防洪规划，各级人民政府应当组织有关部门和地区分级、分步实施，
组织职责核对
-/
def check_0f110ce352aa_10 : Rule := ⟨"经批准的防洪规划，各级人民政府", .coordination, "组织", "有关部门和地区分级、分步实施"⟩
theorem rule_0f110ce352aa_10 (e : Evidence) :
    review check_0f110ce352aa_10 e = .met ↔ fulfilled check_0f110ce352aa_10 e :=
  met_iff check_0f110ce352aa_10 e
example : tests check_0f110ce352aa_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第二十八条（节选）　各级人民政府应当组织有关部门做好防汛物资的储备工作，
组织职责核对
-/
def check_0f110ce352aa_28 : Rule := ⟨"各级人民政府", .coordination, "组织", "有关部门做好防汛物资的储备工作"⟩
theorem rule_0f110ce352aa_28 (e : Evidence) :
    review check_0f110ce352aa_28 e = .met ↔ fulfilled check_0f110ce352aa_28 e :=
  met_iff check_0f110ce352aa_28 e
example : tests check_0f110ce352aa_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十三条（节选）　妇女联合会应当推进城乡社区家长学校建设，
推进职责核对
-/
def check_96cd3e3aa08c_33 : Rule := ⟨"妇女联合会", .promotion, "推进", "城乡社区家长学校建设"⟩
theorem rule_96cd3e3aa08c_33 (e : Evidence) :
    review check_96cd3e3aa08c_33 e = .met ↔ fulfilled check_96cd3e3aa08c_33 e :=
  met_iff check_96cd3e3aa08c_33 e
example : tests check_96cd3e3aa08c_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第三十九条（节选）　中小学校、幼儿园应当引导家长主动与学校加强联系，
引导职责核对
-/
def check_96cd3e3aa08c_39 : Rule := ⟨"中小学校、幼儿园", .promotion, "引导", "家长主动与学校加强联系"⟩
theorem rule_96cd3e3aa08c_39 (e : Evidence) :
    review check_96cd3e3aa08c_39 e = .met ↔ fulfilled check_96cd3e3aa08c_39 e :=
  met_iff check_96cd3e3aa08c_39 e
example : tests check_96cd3e3aa08c_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十二条（节选）　自治区人民政府、重点专业口岸所在地盟行政公署和设区的市人民政府应当推进重点专业口岸扩能改造，
推进职责核对
-/
def check_2f8fc2b24433_12 : Rule := ⟨"自治区人民政府、重点专业口岸所在地盟行政公署和设区的市人民政府", .promotion, "推进", "重点专业口岸扩能改造"⟩
theorem rule_2f8fc2b24433_12 (e : Evidence) :
    review check_2f8fc2b24433_12 e = .met ↔ fulfilled check_2f8fc2b24433_12 e :=
  met_iff check_2f8fc2b24433_12 e
example : tests check_2f8fc2b24433_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十三条（节选）　自治区人民政府、普通口岸所在地盟行政公署和设区的市人民政府应当推动普通口岸差异化协同发展，
推动职责核对
-/
def check_2f8fc2b24433_13 : Rule := ⟨"自治区人民政府、普通口岸所在地盟行政公署和设区的市人民政府", .promotion, "推动", "普通口岸差异化协同发展"⟩
theorem rule_2f8fc2b24433_13 (e : Evidence) :
    review check_2f8fc2b24433_13 e = .met ↔ fulfilled check_2f8fc2b24433_13 e :=
  met_iff check_2f8fc2b24433_13 e
example : tests check_2f8fc2b24433_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第十六条（节选）　旗县级以上人民政府及交通运输、发展改革、商务、铁路、民航等部门和单位应当推动多式联运发展，
推动职责核对
-/
def check_2f8fc2b24433_16 : Rule := ⟨"旗县级以上人民政府及交通运输、发展改革、商务、铁路、民航等部门和单位", .promotion, "推动", "多式联运发展"⟩
theorem rule_2f8fc2b24433_16 (e : Evidence) :
    review check_2f8fc2b24433_16 e = .met ↔ fulfilled check_2f8fc2b24433_16 e :=
  met_iff check_2f8fc2b24433_16 e
example : tests check_2f8fc2b24433_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第三十一条（节选）　自治区人民政府、盟行政公署和设区的市人民政府应当推动东中西重点城市与口岸城市联动发展，
推动职责核对
-/
def check_2f8fc2b24433_31 : Rule := ⟨"自治区人民政府、盟行政公署和设区的市人民政府", .promotion, "推动", "东中西重点城市与口岸城市联动发展"⟩
theorem rule_2f8fc2b24433_31 (e : Evidence) :
    review check_2f8fc2b24433_31 e = .met ↔ fulfilled check_2f8fc2b24433_31 e :=
  met_iff check_2f8fc2b24433_31 e
example : tests check_2f8fc2b24433_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第五十八条（节选）　旗县级以上人民政府及发展改革、工业和信息化、科学技术、能源等部门应当推动制造业高端化、智能化、绿色化，
推动职责核对
-/
def check_2f8fc2b24433_58 : Rule := ⟨"旗县级以上人民政府及发展改革、工业和信息化、科学技术、能源等部门", .promotion, "推动", "制造业高端化、智能化、绿色化"⟩
theorem rule_2f8fc2b24433_58 (e : Evidence) :
    review check_2f8fc2b24433_58 e = .met ↔ fulfilled check_2f8fc2b24433_58 e :=
  met_iff check_2f8fc2b24433_58 e
example : tests check_2f8fc2b24433_58 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
原文节选
第七十八条（节选）　各地区应当加强招商引资队伍建设，
加强工作力度核对
-/
def check_2f8fc2b24433_78 : Rule := ⟨"各地区", .strengthen, "加强", "招商引资队伍建设"⟩
theorem rule_2f8fc2b24433_78 (e : Evidence) :
    review check_2f8fc2b24433_78 e = .met ↔ fulfilled check_2f8fc2b24433_78 e :=
  met_iff check_2f8fc2b24433_78 e
example : tests check_2f8fc2b24433_78 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第十条（节选）　建设国家重要农畜产品生产基地，应当强化农牧业资源保护利用，
加强工作力度核对
-/
def check_27724aaca072_10 : Rule := ⟨"建设国家重要农畜产品生产基地，", .strengthen, "强化", "农牧业资源保护利用"⟩
theorem rule_27724aaca072_10 (e : Evidence) :
    review check_27724aaca072_10 e = .met ↔ fulfilled check_27724aaca072_10 e :=
  met_iff check_27724aaca072_10 e
example : tests check_27724aaca072_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第八条（节选）　能源和战略资源开发利用应当强化落实安全生产主体责任，
加强工作力度核对
-/
def check_ef5c8663406c_8 : Rule := ⟨"能源和战略资源开发利用", .strengthen, "强化", "落实安全生产主体责任"⟩
theorem rule_ef5c8663406c_8 (e : Evidence) :
    review check_ef5c8663406c_8 e = .met ↔ fulfilled check_ef5c8663406c_8 e :=
  met_iff check_ef5c8663406c_8 e
example : tests check_ef5c8663406c_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区引绰济辽工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1957aee30cb
原文节选
第十五条（节选）　建设穿越、跨越、邻接引绰济辽工程的桥梁、公路、铁路、管道、缆线、取水、排水等工程设施，按照国家规定的基本建设程序审批、核准时，应当征求自治区人民政府水行政主管部门对拟建工程设施建设方案的意见。
征求职责核对
-/
def check_41255d3280e0_15 : Rule := ⟨"建设穿越、跨越、邻接引绰济辽工程的桥梁、公路、铁路、管道、缆线、取水、排水等工程设施，按照国家规定的基本建设程序审批、核准时，", .procedure, "征求", "自治区人民政府水行政主管部门对拟建工程设施建设方案的意见"⟩
theorem rule_41255d3280e0_15 (e : Evidence) :
    review check_41255d3280e0_15 e = .met ↔ fulfilled check_41255d3280e0_15 e :=
  met_iff check_41255d3280e0_15 e
example : tests check_41255d3280e0_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第四十条（节选）　全社会应当支持志愿者和志愿服务组织开展志愿服务活动，
支持职责核对
-/
def check_14c79919037a_40 : Rule := ⟨"全社会", .assistance, "支持", "志愿者和志愿服务组织开展志愿服务活动"⟩
theorem rule_14c79919037a_40 (e : Evidence) :
    review check_14c79919037a_40 e = .met ↔ fulfilled check_14c79919037a_40 e :=
  met_iff check_14c79919037a_40 e
example : tests check_14c79919037a_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十四条（节选）　实施义务教育应当强化学校的主阵地作用，
加强工作力度核对
-/
def check_b3f9693070ff_24 : Rule := ⟨"实施义务教育", .strengthen, "强化", "学校的主阵地作用"⟩
theorem rule_b3f9693070ff_24 (e : Evidence) :
    review check_b3f9693070ff_24 e = .met ↔ fulfilled check_b3f9693070ff_24 e :=
  met_iff check_b3f9693070ff_24 e
example : tests check_b3f9693070ff_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第二十二条（节选）　旗县级以上人民政府及有关部门应当推动数据资源全生命周期管理，
推动职责核对
-/
def check_dcd531c30732_22 : Rule := ⟨"旗县级以上人民政府及有关部门", .promotion, "推动", "数据资源全生命周期管理"⟩
theorem rule_dcd531c30732_22 (e : Evidence) :
    review check_dcd531c30732_22 e = .met ↔ fulfilled check_dcd531c30732_22 e :=
  met_iff check_dcd531c30732_22 e
example : tests check_dcd531c30732_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第四十三条（节选）　自治区人民政府及商务、工业和信息化、农牧、数据管理等有关部门应当推动发展数字商贸，
推动职责核对
-/
def check_dcd531c30732_43 : Rule := ⟨"自治区人民政府及商务、工业和信息化、农牧、数据管理等有关部门", .promotion, "推动", "发展数字商贸"⟩
theorem rule_dcd531c30732_43 (e : Evidence) :
    review check_dcd531c30732_43 e = .met ↔ fulfilled check_dcd531c30732_43 e :=
  met_iff check_dcd531c30732_43 e
example : tests check_dcd531c30732_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第五十二条（节选）　旗县级以上人民政府及有关部门应当推动数字技术与政府履职全面深度融合，
推动职责核对
-/
def check_dcd531c30732_52 : Rule := ⟨"旗县级以上人民政府及有关部门", .promotion, "推动", "数字技术与政府履职全面深度融合"⟩
theorem rule_dcd531c30732_52 (e : Evidence) :
    review check_dcd531c30732_52 e = .met ↔ fulfilled check_dcd531c30732_52 e :=
  met_iff check_dcd531c30732_52 e
example : tests check_dcd531c30732_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第八条（节选）　残疾人联合会应当推动残疾人服务机构的无障碍设施建设和残疾人家庭无障碍改造等工作，
推动职责核对
-/
def check_98fb0441b9e6_8 : Rule := ⟨"残疾人联合会", .promotion, "推动", "残疾人服务机构的无障碍设施建设和残疾人家庭无障碍改造等工作"⟩
theorem rule_98fb0441b9e6_8 (e : Evidence) :
    review check_98fb0441b9e6_8 e = .met ↔ fulfilled check_98fb0441b9e6_8 e :=
  met_iff check_98fb0441b9e6_8 e
example : tests check_98fb0441b9e6_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十二条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_061993441a02_42 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_061993441a02_42 (e : Evidence) :
    review check_061993441a02_42 e = .met ↔ fulfilled check_061993441a02_42 e :=
  met_iff check_061993441a02_42 e
example : tests check_061993441a02_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fd55ff1d72f8
原文节选
第八条（节选）　旗县级以上人民政府编制国土空间规划时应当统筹考虑机关用地布局和空间安排，
统筹职责核对
-/
def check_aee5d3896f66_8 : Rule := ⟨"旗县级以上人民政府编制国土空间规划时", .coordination, "统筹", "考虑机关用地布局和空间安排"⟩
theorem rule_aee5d3896f66_8 (e : Evidence) :
    review check_aee5d3896f66_8 e = .met ↔ fulfilled check_aee5d3896f66_8 e :=
  met_iff check_aee5d3896f66_8 e
example : tests check_aee5d3896f66_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第六条（节选）　河长湖长应当加强流域整体治理和河岸共同管理，
加强工作力度核对
-/
def check_1e405dbf05f4_6 : Rule := ⟨"河长湖长", .strengthen, "加强", "流域整体治理和河岸共同管理"⟩
theorem rule_1e405dbf05f4_6 (e : Evidence) :
    review check_1e405dbf05f4_6 e = .met ↔ fulfilled check_1e405dbf05f4_6 e :=
  met_iff check_1e405dbf05f4_6 e
example : tests check_1e405dbf05f4_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第四十条（节选）　旗县级以上人民政府应当推动农村牧区环境连片治理，
推动职责核对
-/
def check_1e405dbf05f4_40 : Rule := ⟨"旗县级以上人民政府", .promotion, "推动", "农村牧区环境连片治理"⟩
theorem rule_1e405dbf05f4_40 (e : Evidence) :
    review check_1e405dbf05f4_40 e = .met ↔ fulfilled check_1e405dbf05f4_40 e :=
  met_iff check_1e405dbf05f4_40 e
example : tests check_1e405dbf05f4_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第三十二条（节选）　使用财政资金的测绘项目和使用财政资金的建设工程测绘项目，有关部门在批准立项前应当征求本级人民政府测绘行政主管部门的意见，
征求职责核对
-/
def check_4b2772e0d3f8_32 : Rule := ⟨"使用财政资金的测绘项目和使用财政资金的建设工程测绘项目，有关部门在批准立项前", .procedure, "征求", "本级人民政府测绘行政主管部门的意见"⟩
theorem rule_4b2772e0d3f8_32 (e : Evidence) :
    review check_4b2772e0d3f8_32 e = .met ↔ fulfilled check_4b2772e0d3f8_32 e :=
  met_iff check_4b2772e0d3f8_32 e
example : tests check_4b2772e0d3f8_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第二十六条（节选）　工业园区应当统筹用水、能耗等要素发展煤基产业，
统筹职责核对
-/
def check_907ec407a9dd_26 : Rule := ⟨"工业园区", .coordination, "统筹", "用水、能耗等要素发展煤基产业"⟩
theorem rule_907ec407a9dd_26 (e : Evidence) :
    review check_907ec407a9dd_26 e = .met ↔ fulfilled check_907ec407a9dd_26 e :=
  met_iff check_907ec407a9dd_26 e
example : tests check_907ec407a9dd_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第五十二条（节选）　旗县级以上人民政府应当推进生态环境信息共享平台建设，
推进职责核对
-/
def check_9dc84a2dd00b_52 : Rule := ⟨"旗县级以上人民政府", .promotion, "推进", "生态环境信息共享平台建设"⟩
theorem rule_9dc84a2dd00b_52 (e : Evidence) :
    review check_9dc84a2dd00b_52 e = .met ↔ fulfilled check_9dc84a2dd00b_52 e :=
  met_iff check_9dc84a2dd00b_52 e
example : tests check_9dc84a2dd00b_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第二十四条（节选）　国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织按照各自职责开展矛盾纠纷日常排查、集中排查、专项排查、重点排查，发现矛盾纠纷以及风险隐患应当加强分析研判和预警，
加强工作力度核对
-/
def check_e2f459ca545e_24 : Rule := ⟨"国家机关、人民团体、企业事业单位、社会组织和基层群众性自治组织按照各自职责开展矛盾纠纷日常排查、集中排查、专项排查、重点排查，发现矛盾纠纷以及风险隐患", .strengthen, "加强", "分析研判和预警"⟩
theorem rule_e2f459ca545e_24 (e : Evidence) :
    review check_e2f459ca545e_24 e = .met ↔ fulfilled check_e2f459ca545e_24 e :=
  met_iff check_e2f459ca545e_24 e
example : tests check_e2f459ca545e_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第四十八条（节选）　各级人民政府和旗县级以上人民政府有关部门、人民法院、人民检察院等应当加强矛盾纠纷多元化解信息化建设，
加强工作力度核对
-/
def check_e2f459ca545e_48 : Rule := ⟨"各级人民政府和旗县级以上人民政府有关部门、人民法院、人民检察院等", .strengthen, "加强", "矛盾纠纷多元化解信息化建设"⟩
theorem rule_e2f459ca545e_48 (e : Evidence) :
    review check_e2f459ca545e_48 e = .met ↔ fulfilled check_e2f459ca545e_48 e :=
  met_iff check_e2f459ca545e_48 e
example : tests check_e2f459ca545e_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三十四条（节选）　旗县级以上人民政府应当组织有关部门加强闭坑的监督管理。
组织职责核对
-/
def check_4b2c6d067d90_34 : Rule := ⟨"旗县级以上人民政府", .coordination, "组织", "有关部门加强闭坑的监督管理"⟩
theorem rule_4b2c6d067d90_34 (e : Evidence) :
    review check_4b2c6d067d90_34 e = .met ↔ fulfilled check_4b2c6d067d90_34 e :=
  met_iff check_4b2c6d067d90_34 e
example : tests check_4b2c6d067d90_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019135ff4e892da4
原文节选
第二十二条（节选）　仲裁委员会、律师事务所、公证机构、基层法律服务所、司法鉴定机构等应当加强自身信用建设，
加强工作力度核对
-/
def check_e5e4a3629762_22 : Rule := ⟨"仲裁委员会、律师事务所、公证机构、基层法律服务所、司法鉴定机构等", .strengthen, "加强", "自身信用建设"⟩
theorem rule_e5e4a3629762_22 (e : Evidence) :
    review check_e5e4a3629762_22 e = .met ↔ fulfilled check_e5e4a3629762_22 e :=
  met_iff check_e5e4a3629762_22 e
example : tests check_e5e4a3629762_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十五条（节选）　科协应当协同学校及有关单位在青少年中开展适合其特点的科学技术活动，
协同职责核对
-/
def check_f5fc88e3f300_15 : Rule := ⟨"科协", .coordination, "协同", "学校及有关单位在青少年中开展适合其特点的科学技术活动"⟩
theorem rule_f5fc88e3f300_15 (e : Evidence) :
    review check_f5fc88e3f300_15 e = .met ↔ fulfilled check_f5fc88e3f300_15 e :=
  met_iff check_f5fc88e3f300_15 e
example : tests check_f5fc88e3f300_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十三条（节选）　加强社会治理应当统筹推进各类系统平台和应用终端建设，
统筹推进职责核对
-/
def check_18b607b76238_43 : Rule := ⟨"加强社会治理", .combined, "统筹推进", "各类系统平台和应用终端建设"⟩
theorem rule_18b607b76238_43 (e : Evidence) :
    review check_18b607b76238_43 e = .met ↔ fulfilled check_18b607b76238_43 e :=
  met_iff check_18b607b76238_43 e
example : tests check_18b607b76238_43 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十五条（节选）　巩固发展民族团结应当引导各族群众树立正确的国家观、历史观、民族观、文化观、宗教观，
引导职责核对
-/
def check_18b607b76238_45 : Rule := ⟨"巩固发展民族团结", .promotion, "引导", "各族群众树立正确的国家观、历史观、民族观、文化观、宗教观"⟩
theorem rule_18b607b76238_45 (e : Evidence) :
    review check_18b607b76238_45 e = .met ↔ fulfilled check_18b607b76238_45 e :=
  met_iff check_18b607b76238_45 e
example : tests check_18b607b76238_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第四十六条（节选）　巩固发展民族团结应当推进中华民族共同体建设，
推进职责核对
-/
def check_18b607b76238_46 : Rule := ⟨"巩固发展民族团结", .promotion, "推进", "中华民族共同体建设"⟩
theorem rule_18b607b76238_46 (e : Evidence) :
    review check_18b607b76238_46 e = .met ↔ fulfilled check_18b607b76238_46 e :=
  met_iff check_18b607b76238_46 e
example : tests check_18b607b76238_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十一条（节选）　巩固发展民族团结应当加强革命历史遗址和文物的保护，
加强工作力度核对
-/
def check_18b607b76238_51 : Rule := ⟨"巩固发展民族团结", .strengthen, "加强", "革命历史遗址和文物的保护"⟩
theorem rule_18b607b76238_51 (e : Evidence) :
    review check_18b607b76238_51 e = .met ↔ fulfilled check_18b607b76238_51 e :=
  met_iff check_18b607b76238_51 e
example : tests check_18b607b76238_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十五条（节选）　巩固发展民族团结应当统筹城乡建设布局规划和公共服务资源配置，
统筹职责核对
-/
def check_18b607b76238_55 : Rule := ⟨"巩固发展民族团结", .coordination, "统筹", "城乡建设布局规划和公共服务资源配置"⟩
theorem rule_18b607b76238_55 (e : Evidence) :
    review check_18b607b76238_55 e = .met ↔ fulfilled check_18b607b76238_55 e :=
  met_iff check_18b607b76238_55 e
example : tests check_18b607b76238_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第五十八条（节选）　合力强边固防应当强化统筹协调，
加强工作力度核对
-/
def check_18b607b76238_58 : Rule := ⟨"合力强边固防", .strengthen, "强化", "统筹协调"⟩
theorem rule_18b607b76238_58 (e : Evidence) :
    review check_18b607b76238_58 e = .met ↔ fulfilled check_18b607b76238_58 e :=
  met_iff check_18b607b76238_58 e
example : tests check_18b607b76238_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十五条（节选）　自治区人民政府和盟行政公署、设区的市人民政府应当加大边境地区财政转移支付力度和基础设施建设投入。
加强工作力度核对
-/
def check_18b607b76238_75 : Rule := ⟨"自治区人民政府和盟行政公署、设区的市人民政府", .strengthen, "加大", "边境地区财政转移支付力度和基础设施建设投入"⟩
theorem rule_18b607b76238_75 (e : Evidence) :
    review check_18b607b76238_75 e = .met ↔ fulfilled check_18b607b76238_75 e :=
  met_iff check_18b607b76238_75 e
example : tests check_18b607b76238_75 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第七十六条（节选）　各地区、各部门、各单位应当强化责任意识、风险意识，
加强工作力度核对
-/
def check_18b607b76238_76 : Rule := ⟨"各地区、各部门、各单位", .strengthen, "强化", "责任意识、风险意识"⟩
theorem rule_18b607b76238_76 (e : Evidence) :
    review check_18b607b76238_76 e = .met ↔ fulfilled check_18b607b76238_76 e :=
  met_iff check_18b607b76238_76 e
example : tests check_18b607b76238_76 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第三十条（节选）　旗县级以上人民政府发展改革、粮食和储备、财政、农牧、市场监督管理、交通运输等有关部门应当协同做好粮食收购保障工作。
协同职责核对
-/
def check_feef28811da8_30 : Rule := ⟨"旗县级以上人民政府发展改革、粮食和储备、财政、农牧、市场监督管理、交通运输等有关部门", .coordination, "协同", "做好粮食收购保障工作"⟩
theorem rule_feef28811da8_30 (e : Evidence) :
    review check_feef28811da8_30 e = .met ↔ fulfilled check_feef28811da8_30 e :=
  met_iff check_feef28811da8_30 e
example : tests check_feef28811da8_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
原文节选
第五十四条（节选）　餐饮服务经营者应当引导消费者合理消费，
引导职责核对
-/
def check_feef28811da8_54 : Rule := ⟨"餐饮服务经营者", .promotion, "引导", "消费者合理消费"⟩
theorem rule_feef28811da8_54 (e : Evidence) :
    review check_feef28811da8_54 e = .met ↔ fulfilled check_feef28811da8_54 e :=
  met_iff check_feef28811da8_54 e
example : tests check_feef28811da8_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第三十八条（节选）　医学院校应当加强精神医学的教学和研究，
加强工作力度核对
-/
def check_b498fa8ea938_38 : Rule := ⟨"医学院校", .strengthen, "加强", "精神医学的教学和研究"⟩
theorem rule_b498fa8ea938_38 (e : Evidence) :
    review check_b498fa8ea938_38 e = .met ↔ fulfilled check_b498fa8ea938_38 e :=
  met_iff check_b498fa8ea938_38 e
example : tests check_b498fa8ea938_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第十五条（节选）　旗县级以上红十字会应当推动社区、农村牧区、学校、机关、企业和事业单位开展红十字应急救护培训工作，
推动职责核对
-/
def check_6d56e5c5938b_15 : Rule := ⟨"旗县级以上红十字会", .promotion, "推动", "社区、农村牧区、学校、机关、企业和事业单位开展红十字应急救护培训工作"⟩
theorem rule_6d56e5c5938b_15 (e : Evidence) :
    review check_6d56e5c5938b_15 e = .met ↔ fulfilled check_6d56e5c5938b_15 e :=
  met_iff check_6d56e5c5938b_15 e
example : tests check_6d56e5c5938b_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二十条（节选）　旗县级以上红十字会应当组织红十字会会员和志愿者，
组织职责核对
-/
def check_6d56e5c5938b_20 : Rule := ⟨"旗县级以上红十字会", .coordination, "组织", "红十字会会员和志愿者"⟩
theorem rule_6d56e5c5938b_20 (e : Evidence) :
    review check_6d56e5c5938b_20 e = .met ↔ fulfilled check_6d56e5c5938b_20 e :=
  met_iff check_6d56e5c5938b_20 e
example : tests check_6d56e5c5938b_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第三十三条（节选）　旗县级以上人民政府应当推进老年人宜居住宅和步行路网适老化的建设和改造，
推进职责核对
-/
def check_bbafc62abd6b_33 : Rule := ⟨"旗县级以上人民政府", .promotion, "推进", "老年人宜居住宅和步行路网适老化的建设和改造"⟩
theorem rule_bbafc62abd6b_33 (e : Evidence) :
    review check_bbafc62abd6b_33 e = .met ↔ fulfilled check_bbafc62abd6b_33 e :=
  met_iff check_bbafc62abd6b_33 e
example : tests check_bbafc62abd6b_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第八条（节选）　旗县级以上人民政府及其有关部门、苏木乡镇人民政府、街道办事处应当组织开展多种形式的节水宣传教育和知识普及活动，
组织开展职责核对
-/
def check_ca4ab8dafed7_8 : Rule := ⟨"旗县级以上人民政府及其有关部门、苏木乡镇人民政府、街道办事处", .combined, "组织开展", "多种形式的节水宣传教育和知识普及活动"⟩
theorem rule_ca4ab8dafed7_8 (e : Evidence) :
    review check_ca4ab8dafed7_8 e = .met ↔ fulfilled check_ca4ab8dafed7_8 e :=
  met_iff check_ca4ab8dafed7_8 e
example : tests check_ca4ab8dafed7_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第十三条（节选）　编制防沙治沙规划应当征求社会公众和利益相关者的意见。
征求职责核对
-/
def check_25760ed43daa_13 : Rule := ⟨"编制防沙治沙规划", .procedure, "征求", "社会公众和利益相关者的意见"⟩
theorem rule_25760ed43daa_13 (e : Evidence) :
    review check_25760ed43daa_13 e = .met ↔ fulfilled check_25760ed43daa_13 e :=
  met_iff check_25760ed43daa_13 e
example : tests check_25760ed43daa_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文节选
第四十七条（节选）　重大、较大及一般地震灾害发生后，自治区人民政府发展和改革部门应当组织有关部门配合地震灾区的盟市，
组织职责核对
-/
def check_92768b507d8b_47 : Rule := ⟨"重大、较大及一般地震灾害发生后，自治区人民政府发展和改革部门", .coordination, "组织", "有关部门配合地震灾区的盟市"⟩
theorem rule_92768b507d8b_47 (e : Evidence) :
    review check_92768b507d8b_47 e = .met ↔ fulfilled check_92768b507d8b_47 e :=
  met_iff check_92768b507d8b_47 e
example : tests check_92768b507d8b_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十一条（节选）　旗县级以上人民政府文化和旅游、退役军人事务、广播电视等部门应当组织推出革命文物题材的舞台艺术、电影、广播、电视、美术、音乐作品以及群众文艺、网络文艺作品，
组织职责核对
-/
def check_2076cf565ee9_41 : Rule := ⟨"旗县级以上人民政府文化和旅游、退役军人事务、广播电视等部门", .coordination, "组织", "推出革命文物题材的舞台艺术、电影、广播、电视、美术、音乐作品以及群众文艺、网络文艺作品"⟩
theorem rule_2076cf565ee9_41 (e : Evidence) :
    review check_2076cf565ee9_41 e = .met ↔ fulfilled check_2076cf565ee9_41 e :=
  met_iff check_2076cf565ee9_41 e
example : tests check_2076cf565ee9_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第四十三条（节选）　国有博物馆、档案馆、纪念馆、展览馆等相关单位和机构，应当加强革命文物以及相关资料、实物的征集和研究，
加强工作力度核对
-/
def check_2076cf565ee9_43 : Rule := ⟨"国有博物馆、档案馆、纪念馆、展览馆等相关单位和机构，", .strengthen, "加强", "革命文物以及相关资料、实物的征集和研究"⟩
theorem rule_2076cf565ee9_43 (e : Evidence) :
    review check_2076cf565ee9_43 e = .met ↔ fulfilled check_2076cf565ee9_43 e :=
  met_iff check_2076cf565ee9_43 e
example : tests check_2076cf565ee9_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第二十六条（节选）　苏木乡级人民代表大会主席团应当组织本级人民代表大会代表，
组织职责核对
-/
def check_2d1d29bf5950_26 : Rule := ⟨"苏木乡级人民代表大会主席团", .coordination, "组织", "本级人民代表大会代表"⟩
theorem rule_2d1d29bf5950_26 (e : Evidence) :
    review check_2d1d29bf5950_26 e = .met ↔ fulfilled check_2d1d29bf5950_26 e :=
  met_iff check_2d1d29bf5950_26 e
example : tests check_2d1d29bf5950_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第六条（节选）　苏木乡镇人民政府、街道办事处应当协助食品安全监督管理部门做好食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全相关监督管理工作。
协助职责核对
-/
def check_0c1b0e5c5225_6 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .assistance, "协助", "食品安全监督管理部门做好食品小作坊、小餐饮店、小食杂店和食品摊贩的食品安全相关监督管理工作"⟩
theorem rule_0c1b0e5c5225_6 (e : Evidence) :
    review check_0c1b0e5c5225_6 e = .met ↔ fulfilled check_0c1b0e5c5225_6 e :=
  met_iff check_0c1b0e5c5225_6 e
example : tests check_0c1b0e5c5225_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文节选
第二十条（节选）　饮用水取水应当统筹安排地表水和地下水，
统筹职责核对
-/
def check_c8d78feeb680_20 : Rule := ⟨"饮用水取水", .coordination, "统筹", "安排地表水和地下水"⟩
theorem rule_c8d78feeb680_20 (e : Evidence) :
    review check_c8d78feeb680_20 e = .met ↔ fulfilled check_c8d78feeb680_20 e :=
  met_iff check_c8d78feeb680_20 e
example : tests check_c8d78feeb680_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
