import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十五条（节选）　历史城区外围区域应当支持历史城区的产业、交通、环境等的优化升级。
支持职责核对
-/
def check_f0485f73fb01_25 : Rule := ⟨"历史城区外围区域", .assistance, "支持", "历史城区的产业、交通、环境等的优化升级"⟩
theorem rule_f0485f73fb01_25 (e : Evidence) :
    review check_f0485f73fb01_25 e = .met ↔ fulfilled check_f0485f73fb01_25 e :=
  met_iff check_f0485f73fb01_25 e
example : tests check_f0485f73fb01_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第五条（节选）　本市各级人民政府和有关部门、单位，以及报刊、广播、电视、网络等媒体，应当加强学生心理健康宣传教育，
加强工作力度核对
-/
def check_fc0418839e1d_5 : Rule := ⟨"本市各级人民政府和有关部门、单位，以及报刊、广播、电视、网络等媒体，", .strengthen, "加强", "学生心理健康宣传教育"⟩
theorem rule_fc0418839e1d_5 (e : Evidence) :
    review check_fc0418839e1d_5 e = .met ↔ fulfilled check_fc0418839e1d_5 e :=
  met_iff check_fc0418839e1d_5 e
example : tests check_fc0418839e1d_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十四条（节选）　乡村设计由镇人民政府依法委托具有相应资质的单位编制，并应当听取村民意见。
听取职责核对
-/
def check_c2dd2bc45fb5_14 : Rule := ⟨"乡村设计由镇人民政府依法委托具有相应资质的单位编制，并", .procedure, "听取", "村民意见"⟩
theorem rule_c2dd2bc45fb5_14 (e : Evidence) :
    review check_c2dd2bc45fb5_14 e = .met ↔ fulfilled check_c2dd2bc45fb5_14 e :=
  met_iff check_c2dd2bc45fb5_14 e
example : tests check_c2dd2bc45fb5_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十七条（节选）　发展和改革、工业和信息化等部门应当推动低空经济产业链融入现代化产业体系，
推动职责核对
-/
def check_5960372a926a_17 : Rule := ⟨"发展和改革、工业和信息化等部门", .promotion, "推动", "低空经济产业链融入现代化产业体系"⟩
theorem rule_5960372a926a_17 (e : Evidence) :
    review check_5960372a926a_17 e = .met ↔ fulfilled check_5960372a926a_17 e :=
  met_iff check_5960372a926a_17 e
example : tests check_5960372a926a_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十五条（节选）　市、县级市（区）人民政府及其有关部门应当推动低空航空器在交通疏导、调查测绘、巡查巡检、文物保护、医疗转运和配送、气象监测和作业、应急救援、国防动员等领域的应用。
推动职责核对
-/
def check_5960372a926a_35 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .promotion, "推动", "低空航空器在交通疏导、调查测绘、巡查巡检、文物保护、医疗转运和配送、气象监测和作业、应急救援、国防动员等领域的应用"⟩
theorem rule_5960372a926a_35 (e : Evidence) :
    review check_5960372a926a_35 e = .met ↔ fulfilled check_5960372a926a_35 e :=
  met_iff check_5960372a926a_35 e
example : tests check_5960372a926a_35 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第二十条（节选）　递补后缺额人数仍超过业主委员会成员半数的，镇人民政府（街道办事处）应当组织召开业主大会会议，
组织职责核对
-/
def check_fe2ad679a073_20 : Rule := ⟨"递补后缺额人数仍超过业主委员会成员半数的，镇人民政府（街道办事处）", .coordination, "组织", "召开业主大会会议"⟩
theorem rule_fe2ad679a073_20 (e : Evidence) :
    review check_fe2ad679a073_20 e = .met ↔ fulfilled check_fe2ad679a073_20 e :=
  met_iff check_fe2ad679a073_20 e
example : tests check_fe2ad679a073_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第六条（节选）　市、县级市（区）人民政府应当促进市域公交一体化发展，
促进职责核对
-/
def check_b348a4d7de94_6 : Rule := ⟨"市、县级市（区）人民政府", .promotion, "促进", "市域公交一体化发展"⟩
theorem rule_b348a4d7de94_6 (e : Evidence) :
    review check_b348a4d7de94_6 e = .met ↔ fulfilled check_b348a4d7de94_6 e :=
  met_iff check_b348a4d7de94_6 e
example : tests check_b348a4d7de94_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第三十三条（节选）　经营者应当加强对从业人员的管理，
加强工作力度核对
-/
def check_b348a4d7de94_33 : Rule := ⟨"经营者", .strengthen, "加强", "对从业人员的管理"⟩
theorem rule_b348a4d7de94_33 (e : Evidence) :
    review check_b348a4d7de94_33 e = .met ↔ fulfilled check_b348a4d7de94_33 e :=
  met_iff check_b348a4d7de94_33 e
example : tests check_b348a4d7de94_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十条（节选）　规划、建设航道，应当统筹规划和建设锚地、水上服务区、监控设施、系泊设施、内河通航标志等设施，
统筹职责核对
-/
def check_633b3e8c3d07_30 : Rule := ⟨"规划、建设航道，", .coordination, "统筹", "规划和建设锚地、水上服务区、监控设施、系泊设施、内河通航标志等设施"⟩
theorem rule_633b3e8c3d07_30 (e : Evidence) :
    review check_633b3e8c3d07_30 e = .met ↔ fulfilled check_633b3e8c3d07_30 e :=
  met_iff check_633b3e8c3d07_30 e
example : tests check_633b3e8c3d07_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十条（节选）　立法应当推动政府通过招标、拍卖、采购等公平竞争方式实现公共资源的有效配置；
推动职责核对
-/
def check_7b2fa61a8f39_10 : Rule := ⟨"立法", .promotion, "推动", "政府通过招标、拍卖、采购等公平竞争方式实现公共资源的有效配置"⟩
theorem rule_7b2fa61a8f39_10 (e : Evidence) :
    review check_7b2fa61a8f39_10 e = .met ↔ fulfilled check_7b2fa61a8f39_10 e :=
  met_iff check_7b2fa61a8f39_10 e
example : tests check_7b2fa61a8f39_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第十九条（节选）　法制工作委员会应当会同有关的专门委员会、常务委员会工作机构督促立法规划和立法计划的落实。
会同职责核对
-/
def check_7b2fa61a8f39_19 : Rule := ⟨"法制工作委员会", .coordination, "会同", "有关的专门委员会、常务委员会工作机构督促立法规划和立法计划的落实"⟩
theorem rule_7b2fa61a8f39_19 (e : Evidence) :
    review check_7b2fa61a8f39_19 e = .met ↔ fulfilled check_7b2fa61a8f39_19 e :=
  met_iff check_7b2fa61a8f39_19 e
example : tests check_7b2fa61a8f39_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案，提案人应当派人听取意见，
派员职责核对
-/
def check_7b2fa61a8f39_40 : Rule := ⟨"常务委员会会议审议地方性法规案，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_7b2fa61a8f39_40 (e : Evidence) :
    review check_7b2fa61a8f39_40 e = .met ↔ fulfilled check_7b2fa61a8f39_40 e :=
  met_iff check_7b2fa61a8f39_40 e
example : tests check_7b2fa61a8f39_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人民代表大会代表列席会议。
邀请职责核对
-/
def check_7b2fa61a8f39_41 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人民代表大会代表列席会议"⟩
theorem rule_7b2fa61a8f39_41 (e : Evidence) :
    review check_7b2fa61a8f39_41 e = .met ↔ fulfilled check_7b2fa61a8f39_41 e :=
  met_iff check_7b2fa61a8f39_41 e
example : tests check_7b2fa61a8f39_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第十条（节选）　市、县级市（区）人民政府应当组织住房和城乡建设、自然资源和规划等部门定期开展城市体检工作，
组织职责核对
-/
def check_58fa8103b34b_10 : Rule := ⟨"市、县级市（区）人民政府", .coordination, "组织", "住房和城乡建设、自然资源和规划等部门定期开展城市体检工作"⟩
theorem rule_58fa8103b34b_10 (e : Evidence) :
    review check_58fa8103b34b_10 e = .met ↔ fulfilled check_58fa8103b34b_10 e :=
  met_iff check_58fa8103b34b_10 e
example : tests check_58fa8103b34b_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十条（节选）　市、县级市（区）人民政府应当统筹利用各级各类资金支持城市更新项目建设，
统筹职责核对
-/
def check_58fa8103b34b_20 : Rule := ⟨"市、县级市（区）人民政府", .coordination, "统筹", "利用各级各类资金支持城市更新项目建设"⟩
theorem rule_58fa8103b34b_20 (e : Evidence) :
    review check_58fa8103b34b_20 e = .met ↔ fulfilled check_58fa8103b34b_20 e :=
  met_iff check_58fa8103b34b_20 e
example : tests check_58fa8103b34b_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十五条（节选）　对既有建筑密度较高等无法达到现行标准和规范的城市更新区域，自然资源和规划部门应当会同有关部门在征得规划范围内利害关系人同意的前提下，
会同职责核对
-/
def check_58fa8103b34b_25 : Rule := ⟨"对既有建筑密度较高等无法达到现行标准和规范的城市更新区域，自然资源和规划部门", .coordination, "会同有关部门", "在征得规划范围内利害关系人同意的前提下"⟩
theorem rule_58fa8103b34b_25 (e : Evidence) :
    review check_58fa8103b34b_25 e = .met ↔ fulfilled check_58fa8103b34b_25 e :=
  met_iff check_58fa8103b34b_25 e
example : tests check_58fa8103b34b_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十一条（节选）　县级市、区人民政府有关部门，以及镇人民政府、街道办事处应当指导村（居）民委员会推进村（社区）法治建设，
指导职责核对
-/
def check_e1b40d7d1d8a_21 : Rule := ⟨"县级市、区人民政府有关部门，以及镇人民政府、街道办事处", .assistance, "指导", "村（居）民委员会推进村（社区）法治建设"⟩
theorem rule_e1b40d7d1d8a_21 (e : Evidence) :
    review check_e1b40d7d1d8a_21 e = .met ↔ fulfilled check_e1b40d7d1d8a_21 e :=
  met_iff check_e1b40d7d1d8a_21 e
example : tests check_e1b40d7d1d8a_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十二条（节选）　县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处应当推进社会公德、职业道德建设，
推进职责核对
-/
def check_e1b40d7d1d8a_22 : Rule := ⟨"县级市、区人民政府及其有关部门，以及镇人民政府、街道办事处", .promotion, "推进", "社会公德、职业道德建设"⟩
theorem rule_e1b40d7d1d8a_22 (e : Evidence) :
    review check_e1b40d7d1d8a_22 e = .met ↔ fulfilled check_e1b40d7d1d8a_22 e :=
  met_iff check_e1b40d7d1d8a_22 e
example : tests check_e1b40d7d1d8a_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十四条（节选）　县级市、区人民政府和镇人民政府、街道办事处应当推动法治文化与传统文化、红色文化、地方文化、行业文化等融合发展。
推动职责核对
-/
def check_e1b40d7d1d8a_34 : Rule := ⟨"县级市、区人民政府和镇人民政府、街道办事处", .promotion, "推动", "法治文化与传统文化、红色文化、地方文化、行业文化等融合发展"⟩
theorem rule_e1b40d7d1d8a_34 (e : Evidence) :
    review check_e1b40d7d1d8a_34 e = .met ↔ fulfilled check_e1b40d7d1d8a_34 e :=
  met_iff check_e1b40d7d1d8a_34 e
example : tests check_e1b40d7d1d8a_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十四条（节选）　市、区人民政府及其文化广电和旅游（文物）等部门应当组织开展以大运河文化为主题的戏曲、文学、影视、书法、美术等领域的文艺精品创作、展演展播活动，
组织开展职责核对
-/
def check_f080900bd144_34 : Rule := ⟨"市、区人民政府及其文化广电和旅游（文物）等部门", .combined, "组织开展", "以大运河文化为主题的戏曲、文学、影视、书法、美术等领域的文艺精品创作、展演展播活动"⟩
theorem rule_f080900bd144_34 (e : Evidence) :
    review check_f080900bd144_34 e = .met ↔ fulfilled check_f080900bd144_34 e :=
  met_iff check_f080900bd144_34 e
example : tests check_f080900bd144_34 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三条（节选）　安全生产工作应当加强网格化、专业化、数字化、全员化、实体化、手册化建设，
加强工作力度核对
-/
def check_a9176b608e05_3 : Rule := ⟨"安全生产工作", .strengthen, "加强", "网格化、专业化、数字化、全员化、实体化、手册化建设"⟩
theorem rule_a9176b608e05_3 (e : Evidence) :
    review check_a9176b608e05_3 e = .met ↔ fulfilled check_a9176b608e05_3 e :=
  met_iff check_a9176b608e05_3 e
example : tests check_a9176b608e05_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当统筹推进安全生产数字化建设，
统筹推进职责核对
-/
def check_a9176b608e05_33 : Rule := ⟨"市、县级市（区）人民政府", .combined, "统筹推进", "安全生产数字化建设"⟩
theorem rule_a9176b608e05_33 (e : Evidence) :
    review check_a9176b608e05_33 e = .met ↔ fulfilled check_a9176b608e05_33 e :=
  met_iff check_a9176b608e05_33 e
example : tests check_a9176b608e05_33 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十一条（节选）　房屋使用人应当配合房屋使用安全责任人履行房屋使用安全义务。
配合职责核对
-/
def check_5d58f81c4c83_11 : Rule := ⟨"房屋使用人", .assistance, "配合", "房屋使用安全责任人履行房屋使用安全义务"⟩
theorem rule_5d58f81c4c83_11 (e : Evidence) :
    review check_5d58f81c4c83_11 e = .met ↔ fulfilled check_5d58f81c4c83_11 e :=
  met_iff check_5d58f81c4c83_11 e
example : tests check_5d58f81c4c83_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十四条（节选）　金融管理部门应当促进征信数据在金融领域合规运用，
促进职责核对
-/
def check_d4fabcc0b2f3_24 : Rule := ⟨"金融管理部门", .promotion, "促进", "征信数据在金融领域合规运用"⟩
theorem rule_d4fabcc0b2f3_24 (e : Evidence) :
    review check_d4fabcc0b2f3_24 e = .met ↔ fulfilled check_d4fabcc0b2f3_24 e :=
  met_iff check_d4fabcc0b2f3_24 e
example : tests check_d4fabcc0b2f3_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第二十六条（节选）　市、县级市（区）人民政府及其有关部门应当促进数字技术和政府管理、服务、运行深度融合，
促进职责核对
-/
def check_d4fabcc0b2f3_26 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .promotion, "促进", "数字技术和政府管理、服务、运行深度融合"⟩
theorem rule_d4fabcc0b2f3_26 (e : Evidence) :
    review check_d4fabcc0b2f3_26 e = .met ↔ fulfilled check_d4fabcc0b2f3_26 e :=
  met_iff check_d4fabcc0b2f3_26 e
example : tests check_d4fabcc0b2f3_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第三十七条（节选）　市人民政府及其有关部门应当组织制定数据交易价格评估导则和交易价格评估指标。
组织职责核对
-/
def check_d4fabcc0b2f3_37 : Rule := ⟨"市人民政府及其有关部门", .coordination, "组织", "制定数据交易价格评估导则和交易价格评估指标"⟩
theorem rule_d4fabcc0b2f3_37 (e : Evidence) :
    review check_d4fabcc0b2f3_37 e = .met ↔ fulfilled check_d4fabcc0b2f3_37 e :=
  met_iff check_d4fabcc0b2f3_37 e
example : tests check_d4fabcc0b2f3_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十九条（节选）　本市各级人民政府和有关部门，市、县级市（区）精神文明建设指导委员会及其办公室，应当推进新时代文明实践工作，
推进职责核对
-/
def check_92cac1c3cecb_29 : Rule := ⟨"本市各级人民政府和有关部门，市、县级市（区）精神文明建设指导委员会及其办公室，", .promotion, "推进", "新时代文明实践工作"⟩
theorem rule_92cac1c3cecb_29 (e : Evidence) :
    review check_92cac1c3cecb_29 e = .met ↔ fulfilled check_92cac1c3cecb_29 e :=
  met_iff check_92cac1c3cecb_29 e
example : tests check_92cac1c3cecb_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十一条（节选）　农业农村部门和镇人民政府、涉农街道办事处应当推动乡风文明建设，
推动职责核对
-/
def check_92cac1c3cecb_31 : Rule := ⟨"农业农村部门和镇人民政府、涉农街道办事处", .promotion, "推动", "乡风文明建设"⟩
theorem rule_92cac1c3cecb_31 (e : Evidence) :
    review check_92cac1c3cecb_31 e = .met ↔ fulfilled check_92cac1c3cecb_31 e :=
  met_iff check_92cac1c3cecb_31 e
example : tests check_92cac1c3cecb_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十一条（节选）　利用环古城河、金鸡湖、太湖等符合条件的水域，开发水上旅游线路及产品的，发展和改革、规划、交通运输、水利（水务）、旅游等部门应当协同推进水陆换乘服务站、泊船区等配套交通基础设施建设。
协同职责核对
-/
def check_9154d71e5356_21 : Rule := ⟨"利用环古城河、金鸡湖、太湖等符合条件的水域，开发水上旅游线路及产品的，发展和改革、规划、交通运输、水利（水务）、旅游等部门", .coordination, "协同", "推进水陆换乘服务站、泊船区等配套交通基础设施建设"⟩
theorem rule_9154d71e5356_21 (e : Evidence) :
    review check_9154d71e5356_21 e = .met ↔ fulfilled check_9154d71e5356_21 e :=
  met_iff check_9154d71e5356_21 e
example : tests check_9154d71e5356_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十四条（节选）　市、县级市（区）人民政府以及有关部门应当推进车联网基础设施建设与交通出行、交通管控、通信服务、地理信息等智慧城市基础设施建设相衔接、相融合，
推进职责核对
-/
def check_e722230d3549_24 : Rule := ⟨"市、县级市（区）人民政府以及有关部门", .promotion, "推进", "车联网基础设施建设与交通出行、交通管控、通信服务、地理信息等智慧城市基础设施建设相衔接、相融合"⟩
theorem rule_e722230d3549_24 (e : Evidence) :
    review check_e722230d3549_24 e = .met ↔ fulfilled check_e722230d3549_24 e :=
  met_iff check_e722230d3549_24 e
example : tests check_e722230d3549_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十九条（节选）　综合档案馆应当加强爱国主义教育基地建设，
加强工作力度核对
-/
def check_3bcc3d766935_39 : Rule := ⟨"综合档案馆", .strengthen, "加强", "爱国主义教育基地建设"⟩
theorem rule_3bcc3d766935_39 (e : Evidence) :
    review check_3bcc3d766935_39 e = .met ↔ fulfilled check_3bcc3d766935_39 e :=
  met_iff check_3bcc3d766935_39 e
example : tests check_3bcc3d766935_39 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第十一条（节选）　市、县级市（区）总河长应当推动建立部门监督管理和执法联动机制。
推动职责核对
-/
def check_11feb2690c8f_11 : Rule := ⟨"市、县级市（区）总河长", .promotion, "推动", "建立部门监督管理和执法联动机制"⟩
theorem rule_11feb2690c8f_11 (e : Evidence) :
    review check_11feb2690c8f_11 e = .met ↔ fulfilled check_11feb2690c8f_11 e :=
  met_iff check_11feb2690c8f_11 e
example : tests check_11feb2690c8f_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第十九条（节选）　农业农村、文化广电和旅游等部门应当支持洞庭山碧螺春茶产业与特色旅游、休闲度假、健康养生等产业融合发展，
支持职责核对
-/
def check_00c0b51e63f3_19 : Rule := ⟨"农业农村、文化广电和旅游等部门", .assistance, "支持", "洞庭山碧螺春茶产业与特色旅游、休闲度假、健康养生等产业融合发展"⟩
theorem rule_00c0b51e63f3_19 (e : Evidence) :
    review check_00c0b51e63f3_19 e = .met ↔ fulfilled check_00c0b51e63f3_19 e :=
  met_iff check_00c0b51e63f3_19 e
example : tests check_00c0b51e63f3_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第九条（节选）　电梯相关行业协会、商会应当加强行业自律，
加强工作力度核对
-/
def check_e4260a4354b5_9 : Rule := ⟨"电梯相关行业协会、商会", .strengthen, "加强", "行业自律"⟩
theorem rule_e4260a4354b5_9 (e : Evidence) :
    review check_e4260a4354b5_9 e = .met ↔ fulfilled check_e4260a4354b5_9 e :=
  met_iff check_e4260a4354b5_9 e
example : tests check_e4260a4354b5_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第十八条（节选）　负有知识产权管理职责的部门应当会同数据部门推动建立与数据相关的知识产权保护机制，
会同职责核对
-/
def check_8b84fdd07b63_18 : Rule := ⟨"负有知识产权管理职责的部门", .coordination, "会同", "数据部门推动建立与数据相关的知识产权保护机制"⟩
theorem rule_8b84fdd07b63_18 (e : Evidence) :
    review check_8b84fdd07b63_18 e = .met ↔ fulfilled check_8b84fdd07b63_18 e :=
  met_iff check_8b84fdd07b63_18 e
example : tests check_8b84fdd07b63_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十四条（节选）　市、县级市（区）人民政府应当强化项目分类管理，
加强工作力度核对
-/
def check_89dce6e46fe9_14 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "强化", "项目分类管理"⟩
theorem rule_89dce6e46fe9_14 (e : Evidence) :
    review check_89dce6e46fe9_14 e = .met ↔ fulfilled check_89dce6e46fe9_14 e :=
  met_iff check_89dce6e46fe9_14 e
example : tests check_89dce6e46fe9_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四十二条（节选）　市人民政府应当推进建立关于私募基金类科技创新投资企业综合研判会商机制，
推进职责核对
-/
def check_89dce6e46fe9_42 : Rule := ⟨"市人民政府", .promotion, "推进", "建立关于私募基金类科技创新投资企业综合研判会商机制"⟩
theorem rule_89dce6e46fe9_42 (e : Evidence) :
    review check_89dce6e46fe9_42 e = .met ↔ fulfilled check_89dce6e46fe9_42 e :=
  met_iff check_89dce6e46fe9_42 e
example : tests check_89dce6e46fe9_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第三十八条（节选）　市、县级市（区）人民政府应当组织民政、卫生健康、残疾人联合会等部门和组织，
组织职责核对
-/
def check_d5bf01dbb330_38 : Rule := ⟨"市、县级市（区）人民政府", .coordination, "组织", "民政、卫生健康、残疾人联合会等部门和组织"⟩
theorem rule_d5bf01dbb330_38 (e : Evidence) :
    review check_d5bf01dbb330_38 e = .met ↔ fulfilled check_d5bf01dbb330_38 e :=
  met_iff check_d5bf01dbb330_38 e
example : tests check_d5bf01dbb330_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第十八条（节选）　市、县级市（区）人民政府应当推动开放大学举办老年开放大学。
推动职责核对
-/
def check_20e22f94e454_18 : Rule := ⟨"市、县级市（区）人民政府", .promotion, "推动", "开放大学举办老年开放大学"⟩
theorem rule_20e22f94e454_18 (e : Evidence) :
    review check_20e22f94e454_18 e = .met ↔ fulfilled check_20e22f94e454_18 e :=
  met_iff check_20e22f94e454_18 e
example : tests check_20e22f94e454_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十一条（节选）　教育、人力资源和社会保障、市场监督管理、交通运输、农业农村等部门，应当组织开展失业人员、新就业形态劳动者、农民等教育培训。
组织开展职责核对
-/
def check_20e22f94e454_21 : Rule := ⟨"教育、人力资源和社会保障、市场监督管理、交通运输、农业农村等部门，", .combined, "组织开展", "失业人员、新就业形态劳动者、农民等教育培训"⟩
theorem rule_20e22f94e454_21 (e : Evidence) :
    review check_20e22f94e454_21 e = .met ↔ fulfilled check_20e22f94e454_21 e :=
  met_iff check_20e22f94e454_21 e
example : tests check_20e22f94e454_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第二十八条（节选）　污水处理厂应当加强再生水利用系统管理，
加强工作力度核对
-/
def check_768ada05973f_28 : Rule := ⟨"污水处理厂", .strengthen, "加强", "再生水利用系统管理"⟩
theorem rule_768ada05973f_28 (e : Evidence) :
    review check_768ada05973f_28 e = .met ↔ fulfilled check_768ada05973f_28 e :=
  met_iff check_768ada05973f_28 e
example : tests check_768ada05973f_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三十二条（节选）　市人民政府、相关政府应当组织生态环境、水务、卫生健康等部门至少每季度向社会公开一次阳澄湖水源地的饮用水安全状况信息。
组织职责核对
-/
def check_82c769c05924_32 : Rule := ⟨"市人民政府、相关政府", .coordination, "组织", "生态环境、水务、卫生健康等部门至少每季度向社会公开一次阳澄湖水源地的饮用水安全状况信息"⟩
theorem rule_82c769c05924_32 (e : Evidence) :
    review check_82c769c05924_32 e = .met ↔ fulfilled check_82c769c05924_32 e :=
  met_iff check_82c769c05924_32 e
example : tests check_82c769c05924_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十八条（节选）　市、县级市（区）和镇人民政府应当加强对与非物质文化遗产代表性项目密切相关的珍稀矿产、动物、植物等天然原材料的保护。
加强工作力度核对
-/
def check_188240b1d970_18 : Rule := ⟨"市、县级市（区）和镇人民政府", .strengthen, "加强", "对与非物质文化遗产代表性项目密切相关的珍稀矿产、动物、植物等天然原材料的保护"⟩
theorem rule_188240b1d970_18 (e : Evidence) :
    review check_188240b1d970_18 e = .met ↔ fulfilled check_188240b1d970_18 e :=
  met_iff check_188240b1d970_18 e
example : tests check_188240b1d970_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
