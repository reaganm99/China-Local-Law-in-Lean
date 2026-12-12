import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十九条（节选）　市、区（市）人民政府及其有关部门，应当加强政务服务窗口服务力量配置和窗口工作人员业务培训，
加强工作力度核对
-/
def check_8fb5e13079f6_19 : Rule := ⟨"市、区（市）人民政府及其有关部门，", .strengthen, "加强", "政务服务窗口服务力量配置和窗口工作人员业务培训"⟩
theorem rule_8fb5e13079f6_19 (e : Evidence) :
    review check_8fb5e13079f6_19 e = .met ↔ fulfilled check_8fb5e13079f6_19 e :=
  met_iff check_8fb5e13079f6_19 e
example : tests check_8fb5e13079f6_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第二十二条（节选）　市、区（市）人民政府及其有关部门以及新闻媒体，应当加强优化营商环境的法律、法规、政策措施的宣传，
加强工作力度核对
-/
def check_8fb5e13079f6_22 : Rule := ⟨"市、区（市）人民政府及其有关部门以及新闻媒体，", .strengthen, "加强", "优化营商环境的法律、法规、政策措施的宣传"⟩
theorem rule_8fb5e13079f6_22 (e : Evidence) :
    review check_8fb5e13079f6_22 e = .met ↔ fulfilled check_8fb5e13079f6_22 e :=
  met_iff check_8fb5e13079f6_22 e
example : tests check_8fb5e13079f6_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第八条（节选）　市、区（市）人民政府应当加大公共交通基础设施建设，
加强工作力度核对
-/
def check_1bd7a1e7e2e0_8 : Rule := ⟨"市、区（市）人民政府", .strengthen, "加大", "公共交通基础设施建设"⟩
theorem rule_1bd7a1e7e2e0_8 (e : Evidence) :
    review check_1bd7a1e7e2e0_8 e = .met ↔ fulfilled check_1bd7a1e7e2e0_8 e :=
  met_iff check_1bd7a1e7e2e0_8 e
example : tests check_1bd7a1e7e2e0_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十八条（节选）　实施老旧住宅小区改造等城市更新活动，应当统筹停车场的建设、改造，
统筹职责核对
-/
def check_1bd7a1e7e2e0_18 : Rule := ⟨"实施老旧住宅小区改造等城市更新活动，", .coordination, "统筹", "停车场的建设、改造"⟩
theorem rule_1bd7a1e7e2e0_18 (e : Evidence) :
    review check_1bd7a1e7e2e0_18 e = .met ↔ fulfilled check_1bd7a1e7e2e0_18 e :=
  met_iff check_1bd7a1e7e2e0_18 e
example : tests check_1bd7a1e7e2e0_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第二十六条（节选）　政府投资建设的公共停车场、道路停车泊位收取停车服务费的，住房城乡建设部门应当会同相关部门依法实施使用权出（转）让，
会同职责核对
-/
def check_1bd7a1e7e2e0_26 : Rule := ⟨"政府投资建设的公共停车场、道路停车泊位收取停车服务费的，住房城乡建设部门", .coordination, "会同", "相关部门依法实施使用权出（转）让"⟩
theorem rule_1bd7a1e7e2e0_26 (e : Evidence) :
    review check_1bd7a1e7e2e0_26 e = .met ↔ fulfilled check_1bd7a1e7e2e0_26 e :=
  met_iff check_1bd7a1e7e2e0_26 e
example : tests check_1bd7a1e7e2e0_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第十五条（节选）　市、县（市、区）工会应当加强对职工书屋建设的指导与扶持力度，
加强工作力度核对
-/
def check_0c6c2b6f14c4_15 : Rule := ⟨"市、县（市、区）工会", .strengthen, "加强", "对职工书屋建设的指导与扶持力度"⟩
theorem rule_0c6c2b6f14c4_15 (e : Evidence) :
    review check_0c6c2b6f14c4_15 e = .met ↔ fulfilled check_0c6c2b6f14c4_15 e :=
  met_iff check_0c6c2b6f14c4_15 e
example : tests check_0c6c2b6f14c4_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加大对全民阅读促进工作的推广力度，
加强工作力度核对
-/
def check_0c6c2b6f14c4_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对全民阅读促进工作的推广力度"⟩
theorem rule_0c6c2b6f14c4_20 (e : Evidence) :
    review check_0c6c2b6f14c4_20 e = .met ↔ fulfilled check_0c6c2b6f14c4_20 e :=
  met_iff check_0c6c2b6f14c4_20 e
example : tests check_0c6c2b6f14c4_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十九条（节选）　市、县（市、区）人民政府教育主管部门应当指导幼儿园、中小学开展与少年儿童的年龄和心理状况相适应的阅读活动，
指导职责核对
-/
def check_0c6c2b6f14c4_29 : Rule := ⟨"市、县（市、区）人民政府教育主管部门", .assistance, "指导", "幼儿园、中小学开展与少年儿童的年龄和心理状况相适应的阅读活动"⟩
theorem rule_0c6c2b6f14c4_29 (e : Evidence) :
    review check_0c6c2b6f14c4_29 e = .met ↔ fulfilled check_0c6c2b6f14c4_29 e :=
  met_iff check_0c6c2b6f14c4_29 e
example : tests check_0c6c2b6f14c4_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四十一条（节选）　公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施的管理单位，应当加强对公共阅读设施的维护和管理，
加强工作力度核对
-/
def check_0c6c2b6f14c4_41 : Rule := ⟨"公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施的管理单位，", .strengthen, "加强", "对公共阅读设施的维护和管理"⟩
theorem rule_0c6c2b6f14c4_41 (e : Evidence) :
    review check_0c6c2b6f14c4_41 e = .met ↔ fulfilled check_0c6c2b6f14c4_41 e :=
  met_iff check_0c6c2b6f14c4_41 e
example : tests check_0c6c2b6f14c4_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二十二条（节选）　市、区（市）人民政府应当组织有关部门开展安全生产监督检查和重点行业、领域的专项整治，
组织职责核对
-/
def check_a3518b1c0700_22 : Rule := ⟨"市、区（市）人民政府", .coordination, "组织", "有关部门开展安全生产监督检查和重点行业、领域的专项整治"⟩
theorem rule_a3518b1c0700_22 (e : Evidence) :
    review check_a3518b1c0700_22 e = .met ↔ fulfilled check_a3518b1c0700_22 e :=
  met_iff check_a3518b1c0700_22 e
example : tests check_a3518b1c0700_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第十五条（节选）　市、区（市）人民政府及其有关部门应当鼓励和支持工业、农业、服务业等传统产业应用数字技术和数据资源进行数字化改造，
鼓励支持职责核对
-/
def check_2e22afbcfe0a_15 : Rule := ⟨"市、区（市）人民政府及其有关部门", .combined, "鼓励和支持", "工业、农业、服务业等传统产业应用数字技术和数据资源进行数字化改造"⟩
theorem rule_2e22afbcfe0a_15 (e : Evidence) :
    review check_2e22afbcfe0a_15 e = .met ↔ fulfilled check_2e22afbcfe0a_15 e :=
  met_iff check_2e22afbcfe0a_15 e
example : tests check_2e22afbcfe0a_15 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十四条（节选）　市、区（市）人民政府及其有关部门应当支持智慧养老和助残产业发展，
支持职责核对
-/
def check_2e22afbcfe0a_24 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "智慧养老和助残产业发展"⟩
theorem rule_2e22afbcfe0a_24 (e : Evidence) :
    review check_2e22afbcfe0a_24 e = .met ↔ fulfilled check_2e22afbcfe0a_24 e :=
  met_iff check_2e22afbcfe0a_24 e
example : tests check_2e22afbcfe0a_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十九条（节选）　市、区（市）人民政府及其有关部门应当鼓励自然人、法人和其他组织对依法收集、产生、持有的数据进行深度加工和增值使用，
鼓励职责核对
-/
def check_2e22afbcfe0a_29 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "鼓励", "自然人、法人和其他组织对依法收集、产生、持有的数据进行深度加工和增值使用"⟩
theorem rule_2e22afbcfe0a_29 (e : Evidence) :
    review check_2e22afbcfe0a_29 e = .met ↔ fulfilled check_2e22afbcfe0a_29 e :=
  met_iff check_2e22afbcfe0a_29 e
example : tests check_2e22afbcfe0a_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十条（节选）　市、区（市）人民政府应当推动数字技术在经济调节、市场监管、社会治理、公共服务、生态环境保护、政府自身运行等领域的应用，
推动职责核对
-/
def check_2e22afbcfe0a_30 : Rule := ⟨"市、区（市）人民政府", .promotion, "推动", "数字技术在经济调节、市场监管、社会治理、公共服务、生态环境保护、政府自身运行等领域的应用"⟩
theorem rule_2e22afbcfe0a_30 (e : Evidence) :
    review check_2e22afbcfe0a_30 e = .met ↔ fulfilled check_2e22afbcfe0a_30 e :=
  met_iff check_2e22afbcfe0a_30 e
example : tests check_2e22afbcfe0a_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三十七条（节选）　市、区（市）人民政府及其有关部门应当推动基层治理数字化，
推动职责核对
-/
def check_2e22afbcfe0a_37 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "推动", "基层治理数字化"⟩
theorem rule_2e22afbcfe0a_37 (e : Evidence) :
    review check_2e22afbcfe0a_37 e = .met ↔ fulfilled check_2e22afbcfe0a_37 e :=
  met_iff check_2e22afbcfe0a_37 e
example : tests check_2e22afbcfe0a_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十条（节选）　市、区（市）人民政府及其有关部门应当支持培育和引进数字化转型服务商，
支持职责核对
-/
def check_2e22afbcfe0a_40 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "培育和引进数字化转型服务商"⟩
theorem rule_2e22afbcfe0a_40 (e : Evidence) :
    review check_2e22afbcfe0a_40 e = .met ↔ fulfilled check_2e22afbcfe0a_40 e :=
  met_iff check_2e22afbcfe0a_40 e
example : tests check_2e22afbcfe0a_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十一条（节选）　市、区（市）人民政府及其有关部门应当鼓励有条件的企业设立首席信息官制度，
鼓励职责核对
-/
def check_2e22afbcfe0a_41 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "鼓励", "有条件的企业设立首席信息官制度"⟩
theorem rule_2e22afbcfe0a_41 (e : Evidence) :
    review check_2e22afbcfe0a_41 e = .met ↔ fulfilled check_2e22afbcfe0a_41 e :=
  met_iff check_2e22afbcfe0a_41 e
example : tests check_2e22afbcfe0a_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十二条（节选）　市、区（市）人民政府及其有关部门应当鼓励行业龙头企业建立开放型数字化转型促进中心，
鼓励职责核对
-/
def check_2e22afbcfe0a_42 : Rule := ⟨"市、区（市）人民政府及其有关部门", .promotion, "鼓励", "行业龙头企业建立开放型数字化转型促进中心"⟩
theorem rule_2e22afbcfe0a_42 (e : Evidence) :
    review check_2e22afbcfe0a_42 e = .met ↔ fulfilled check_2e22afbcfe0a_42 e :=
  met_iff check_2e22afbcfe0a_42 e
example : tests check_2e22afbcfe0a_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第四十三条（节选）　市、区（市）人民政府及其有关部门应当支持开展数字经济发展相关理论研究，
支持职责核对
-/
def check_2e22afbcfe0a_43 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "开展数字经济发展相关理论研究"⟩
theorem rule_2e22afbcfe0a_43 (e : Evidence) :
    review check_2e22afbcfe0a_43 e = .met ↔ fulfilled check_2e22afbcfe0a_43 e :=
  met_iff check_2e22afbcfe0a_43 e
example : tests check_2e22afbcfe0a_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十六条（节选）　市、区（市）人民政府及其有关部门应当支持符合条件的数字经济相关企业通过多种渠道融资，
支持职责核对
-/
def check_2e22afbcfe0a_56 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "符合条件的数字经济相关企业通过多种渠道融资"⟩
theorem rule_2e22afbcfe0a_56 (e : Evidence) :
    review check_2e22afbcfe0a_56 e = .met ↔ fulfilled check_2e22afbcfe0a_56 e :=
  met_iff check_2e22afbcfe0a_56 e
example : tests check_2e22afbcfe0a_56 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五十七条（节选）　市、区（市）人民政府及其有关部门应当支持数字经济领域技术研发、应用示范等项目优先列入重点项目清单；
支持职责核对
-/
def check_2e22afbcfe0a_57 : Rule := ⟨"市、区（市）人民政府及其有关部门", .assistance, "支持", "数字经济领域技术研发、应用示范等项目优先列入重点项目清单"⟩
theorem rule_2e22afbcfe0a_57 (e : Evidence) :
    review check_2e22afbcfe0a_57 e = .met ↔ fulfilled check_2e22afbcfe0a_57 e :=
  met_iff check_2e22afbcfe0a_57 e
example : tests check_2e22afbcfe0a_57 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第四条（节选）　市、区（市）应当统筹推进文明行为促进工作。
统筹推进职责核对
-/
def check_b4325cb4e769_4 : Rule := ⟨"市、区（市）", .combined, "统筹推进", "文明行为促进工作"⟩
theorem rule_b4325cb4e769_4 (e : Evidence) :
    review check_b4325cb4e769_4 e = .met ↔ fulfilled check_b4325cb4e769_4 e :=
  met_iff check_b4325cb4e769_4 e
example : tests check_b4325cb4e769_4 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十六条（节选）　学校和家庭应当加强青少年的文明行为习惯养成教育。
加强工作力度核对
-/
def check_b4325cb4e769_26 : Rule := ⟨"学校和家庭", .strengthen, "加强", "青少年的文明行为习惯养成教育"⟩
theorem rule_b4325cb4e769_26 (e : Evidence) :
    review check_b4325cb4e769_26 e = .met ↔ fulfilled check_b4325cb4e769_26 e :=
  met_iff check_b4325cb4e769_26 e
example : tests check_b4325cb4e769_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当支持众创空间等孵化器的发展，
支持职责核对
-/
def check_e5b0635233d0_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "众创空间等孵化器的发展"⟩
theorem rule_e5b0635233d0_20 (e : Evidence) :
    review check_e5b0635233d0_20 e = .met ↔ fulfilled check_e5b0635233d0_20 e :=
  met_iff check_e5b0635233d0_20 e
example : tests check_e5b0635233d0_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第六条（节选）　市、沿海县(市、区)人民政府及其有关部门，乡镇人民政府、街道办事处应当加强海岸带保护的宣传教育，
加强工作力度核对
-/
def check_3b89890049c7_6 : Rule := ⟨"市、沿海县(市、区)人民政府及其有关部门，乡镇人民政府、街道办事处", .strengthen, "加强", "海岸带保护的宣传教育"⟩
theorem rule_3b89890049c7_6 (e : Evidence) :
    review check_3b89890049c7_6 e = .met ↔ fulfilled check_3b89890049c7_6 e :=
  met_iff check_3b89890049c7_6 e
example : tests check_3b89890049c7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十二条（节选）　市、沿海区（市）人民政府应当组织有关部门对本行政区域的入海排污口进行排查溯源、分类整治和日常管理等监督管理工作。
组织职责核对
-/
def check_e4c982dcb40d_22 : Rule := ⟨"市、沿海区（市）人民政府", .coordination, "组织", "有关部门对本行政区域的入海排污口进行排查溯源、分类整治和日常管理等监督管理工作"⟩
theorem rule_e4c982dcb40d_22 (e : Evidence) :
    review check_e4c982dcb40d_22 e = .met ↔ fulfilled check_e4c982dcb40d_22 e :=
  met_iff check_e4c982dcb40d_22 e
example : tests check_e4c982dcb40d_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十四条（节选）　市、区（市）人民政府有关部门应当引导科学技术研究开发机构、高等学校、企业和其他组织共同推进重大技术创新产品、服务标准的研究、制定；
引导职责核对
-/
def check_fe5095ff7cc8_24 : Rule := ⟨"市、区（市）人民政府有关部门", .promotion, "引导", "科学技术研究开发机构、高等学校、企业和其他组织共同推进重大技术创新产品、服务标准的研究、制定"⟩
theorem rule_fe5095ff7cc8_24 (e : Evidence) :
    review check_fe5095ff7cc8_24 e = .met ↔ fulfilled check_fe5095ff7cc8_24 e :=
  met_iff check_fe5095ff7cc8_24 e
example : tests check_fe5095ff7cc8_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三十九条（节选）　市、区（市）人民政府应当统筹人才发展政策，
统筹职责核对
-/
def check_fe5095ff7cc8_39 : Rule := ⟨"市、区（市）人民政府", .coordination, "统筹", "人才发展政策"⟩
theorem rule_fe5095ff7cc8_39 (e : Evidence) :
    review check_fe5095ff7cc8_39 e = .met ↔ fulfilled check_fe5095ff7cc8_39 e :=
  met_iff check_fe5095ff7cc8_39 e
example : tests check_fe5095ff7cc8_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十七条（节选）　市、有关区（市）人民政府应当强化开发区科技创新经费投入和政策供给，
加强工作力度核对
-/
def check_fe5095ff7cc8_47 : Rule := ⟨"市、有关区（市）人民政府", .strengthen, "强化", "开发区科技创新经费投入和政策供给"⟩
theorem rule_fe5095ff7cc8_47 (e : Evidence) :
    review check_fe5095ff7cc8_47 e = .met ↔ fulfilled check_fe5095ff7cc8_47 e :=
  met_iff check_fe5095ff7cc8_47 e
example : tests check_fe5095ff7cc8_47 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第六条（节选）　市、区（市）人民政府及其有关部门、乡镇人民政府、街道办事处应当加强节约用水的宣传教育，
加强工作力度核对
-/
def check_6401d47f0ce9_6 : Rule := ⟨"市、区（市）人民政府及其有关部门、乡镇人民政府、街道办事处", .strengthen, "加强", "节约用水的宣传教育"⟩
theorem rule_6401d47f0ce9_6 (e : Evidence) :
    review check_6401d47f0ce9_6 e = .met ↔ fulfilled check_6401d47f0ce9_6 e :=
  met_iff check_6401d47f0ce9_6 e
example : tests check_6401d47f0ce9_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十八条（节选）　市、区（市）人民政府应当推进海绵城市建设，
推进职责核对
-/
def check_6401d47f0ce9_18 : Rule := ⟨"市、区（市）人民政府", .promotion, "推进", "海绵城市建设"⟩
theorem rule_6401d47f0ce9_18 (e : Evidence) :
    review check_6401d47f0ce9_18 e = .met ↔ fulfilled check_6401d47f0ce9_18 e :=
  met_iff check_6401d47f0ce9_18 e
example : tests check_6401d47f0ce9_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
