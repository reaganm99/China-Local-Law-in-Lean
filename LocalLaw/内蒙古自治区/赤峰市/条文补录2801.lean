import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_68191288a642_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_68191288a642_15 (e : Evidence) :
    review check_68191288a642_15 e = .met ↔ fulfilled check_68191288a642_15 e :=
  met_iff check_68191288a642_15 e
example : tests check_68191288a642_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_68191288a642_26 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_68191288a642_26 (e : Evidence) :
    review check_68191288a642_26 e = .met ↔ fulfilled check_68191288a642_26 e :=
  met_iff check_68191288a642_26 e
example : tests check_68191288a642_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第十条（节选）　行业协会商会应当加强行业指导和自律管理，
加强工作力度核对
-/
def check_f5e52353b555_10 : Rule := ⟨"行业协会商会", .strengthen, "加强", "行业指导和自律管理"⟩
theorem rule_f5e52353b555_10 (e : Evidence) :
    review check_f5e52353b555_10 e = .met ↔ fulfilled check_f5e52353b555_10 e :=
  met_iff check_f5e52353b555_10 e
example : tests check_f5e52353b555_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第二十八条（节选）　市、旗县区人民政府应当统筹配置土地要素资源，
统筹职责核对
-/
def check_f5e52353b555_28 : Rule := ⟨"市、旗县区人民政府", .coordination, "统筹", "配置土地要素资源"⟩
theorem rule_f5e52353b555_28 (e : Evidence) :
    review check_f5e52353b555_28 e = .met ↔ fulfilled check_f5e52353b555_28 e :=
  met_iff check_f5e52353b555_28 e
example : tests check_f5e52353b555_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第十七条（节选）　市、旗县区人民政府应当引导小米种植、加工、销售主体优化和稳固利益联结机制，
引导职责核对
-/
def check_d2e50ce4c58f_17 : Rule := ⟨"市、旗县区人民政府", .promotion, "引导", "小米种植、加工、销售主体优化和稳固利益联结机制"⟩
theorem rule_d2e50ce4c58f_17 (e : Evidence) :
    review check_d2e50ce4c58f_17 e = .met ↔ fulfilled check_d2e50ce4c58f_17 e :=
  met_iff check_d2e50ce4c58f_17 e
example : tests check_d2e50ce4c58f_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第二十一条（节选）　市、旗县区人民政府应当统筹涉农资金，
统筹职责核对
-/
def check_d2e50ce4c58f_21 : Rule := ⟨"市、旗县区人民政府", .coordination, "统筹", "涉农资金"⟩
theorem rule_d2e50ce4c58f_21 (e : Evidence) :
    review check_d2e50ce4c58f_21 e = .met ↔ fulfilled check_d2e50ce4c58f_21 e :=
  met_iff check_d2e50ce4c58f_21 e
example : tests check_d2e50ce4c58f_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第八条（节选）　市、旗县区人民政府应当组织有关部门编制完善县域乡村建设规划，
组织职责核对
-/
def check_8447f03c27c9_8 : Rule := ⟨"市、旗县区人民政府", .coordination, "组织", "有关部门编制完善县域乡村建设规划"⟩
theorem rule_8447f03c27c9_8 (e : Evidence) :
    review check_8447f03c27c9_8 e = .met ↔ fulfilled check_8447f03c27c9_8 e :=
  met_iff check_8447f03c27c9_8 e
example : tests check_8447f03c27c9_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十八条（节选）　旗县区人民政府有关部门、苏木乡镇人民政府和街道办事处，应当加强厕所改造和建设施工监管，
加强工作力度核对
-/
def check_8447f03c27c9_28 : Rule := ⟨"旗县区人民政府有关部门、苏木乡镇人民政府和街道办事处，", .strengthen, "加强", "厕所改造和建设施工监管"⟩
theorem rule_8447f03c27c9_28 (e : Evidence) :
    review check_8447f03c27c9_28 e = .met ↔ fulfilled check_8447f03c27c9_28 e :=
  met_iff check_8447f03c27c9_28 e
example : tests check_8447f03c27c9_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十九条（节选）　旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，应当引导建立市场化运行体系，
引导职责核对
-/
def check_8447f03c27c9_29 : Rule := ⟨"旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，", .promotion, "引导", "建立市场化运行体系"⟩
theorem rule_8447f03c27c9_29 (e : Evidence) :
    review check_8447f03c27c9_29 e = .met ↔ fulfilled check_8447f03c27c9_29 e :=
  met_iff check_8447f03c27c9_29 e
example : tests check_8447f03c27c9_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第二十五条（节选）　市、旗县区人民政府水行政主管部门应当会同有关部门建设统一的地下水动态监测站网，
会同职责核对
-/
def check_793c0398bb33_25 : Rule := ⟨"市、旗县区人民政府水行政主管部门", .coordination, "会同有关部门", "建设统一的地下水动态监测站网"⟩
theorem rule_793c0398bb33_25 (e : Evidence) :
    review check_793c0398bb33_25 e = .met ↔ fulfilled check_793c0398bb33_25 e :=
  met_iff check_793c0398bb33_25 e
example : tests check_793c0398bb33_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十四条（节选）　市、旗县区精神文明建设委员会工作机构、人民政府应当推进新时代文明实践中心所站建设，
推进职责核对
-/
def check_ca1911cce052_34 : Rule := ⟨"市、旗县区精神文明建设委员会工作机构、人民政府", .promotion, "推进", "新时代文明实践中心所站建设"⟩
theorem rule_ca1911cce052_34 (e : Evidence) :
    review check_ca1911cce052_34 e = .met ↔ fulfilled check_ca1911cce052_34 e :=
  met_iff check_ca1911cce052_34 e
example : tests check_ca1911cce052_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第三十五条（节选）　市、旗县区精神文明建设委员会及其工作机构、人民政府及其有关部门，应当指导支持有关方面制定居民公约、行业规范和村规民约，
指导职责核对
-/
def check_ca1911cce052_35 : Rule := ⟨"市、旗县区精神文明建设委员会及其工作机构、人民政府及其有关部门，", .assistance, "指导", "支持有关方面制定居民公约、行业规范和村规民约"⟩
theorem rule_ca1911cce052_35 (e : Evidence) :
    review check_ca1911cce052_35 e = .met ↔ fulfilled check_ca1911cce052_35 e :=
  met_iff check_ca1911cce052_35 e
example : tests check_ca1911cce052_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十四条（节选）　市、旗县区人民政府有关部门应当指导监督相关行业组织根据行业成本监测、市场供需状况、产品和服务质量等级等因素，
指导职责核对
-/
def check_d778c271d5ab_14 : Rule := ⟨"市、旗县区人民政府有关部门", .assistance, "指导", "监督相关行业组织根据行业成本监测、市场供需状况、产品和服务质量等级等因素"⟩
theorem rule_d778c271d5ab_14 (e : Evidence) :
    review check_d778c271d5ab_14 e = .met ↔ fulfilled check_d778c271d5ab_14 e :=
  met_iff check_d778c271d5ab_14 e
example : tests check_d778c271d5ab_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十五条（节选）　市、旗县区人民政府应当引导辽代都城州城帝陵遗址保护范围内的耕地退耕、草地退牧，
引导职责核对
-/
def check_f4b4f5e90d3d_15 : Rule := ⟨"市、旗县区人民政府", .promotion, "引导", "辽代都城州城帝陵遗址保护范围内的耕地退耕、草地退牧"⟩
theorem rule_f4b4f5e90d3d_15 (e : Evidence) :
    review check_f4b4f5e90d3d_15 e = .met ↔ fulfilled check_f4b4f5e90d3d_15 e :=
  met_iff check_f4b4f5e90d3d_15 e
example : tests check_f4b4f5e90d3d_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十六条（节选）　辽代都城州城帝陵遗址建设控制地带内的基本建设项目，市、旗县区人民政府有关部门在立项前，应当征求同级文物主管部门的意见。
征求职责核对
-/
def check_f4b4f5e90d3d_16 : Rule := ⟨"辽代都城州城帝陵遗址建设控制地带内的基本建设项目，市、旗县区人民政府有关部门在立项前，", .procedure, "征求", "同级文物主管部门的意见"⟩
theorem rule_f4b4f5e90d3d_16 (e : Evidence) :
    review check_f4b4f5e90d3d_16 e = .met ↔ fulfilled check_f4b4f5e90d3d_16 e :=
  met_iff check_f4b4f5e90d3d_16 e
example : tests check_f4b4f5e90d3d_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第四条（节选）　长城所在地苏木乡镇人民政府、街道办事处应当配合上级人民政府及有关部门做好长城保护相关工作。
配合职责核对
-/
def check_f87695877851_4 : Rule := ⟨"长城所在地苏木乡镇人民政府、街道办事处", .assistance, "配合", "上级人民政府及有关部门做好长城保护相关工作"⟩
theorem rule_f87695877851_4 (e : Evidence) :
    review check_f87695877851_4 e = .met ↔ fulfilled check_f87695877851_4 e :=
  met_iff check_f87695877851_4 e
example : tests check_f87695877851_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十八条（节选）　在项目可行性研究阶段，建设单位应当征求文物主管部门意见，
征求职责核对
-/
def check_f87695877851_18 : Rule := ⟨"在项目可行性研究阶段，建设单位", .procedure, "征求", "文物主管部门意见"⟩
theorem rule_f87695877851_18 (e : Evidence) :
    review check_f87695877851_18 e = .met ↔ fulfilled check_f87695877851_18 e :=
  met_iff check_f87695877851_18 e
example : tests check_f87695877851_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
