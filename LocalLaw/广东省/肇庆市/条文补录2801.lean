import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十五条（节选）　市、县（市、区）人民政府应当推进市场主体年度报告涉及社保、市场监管、税务、海关等事项的多报合一制度。
推进职责核对
-/
def check_6712f5221ae7_15 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "市场主体年度报告涉及社保、市场监管、税务、海关等事项的多报合一制度"⟩
theorem rule_6712f5221ae7_15 (e : Evidence) :
    review check_6712f5221ae7_15 e = .met ↔ fulfilled check_6712f5221ae7_15 e :=
  met_iff check_6712f5221ae7_15 e
example : tests check_6712f5221ae7_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第三条（节选）　农业水污染防治应当统筹考虑农村水环境保护和促进农业经济可持续发展的需要，
统筹职责核对
-/
def check_9a6424013e15_3 : Rule := ⟨"农业水污染防治", .coordination, "统筹", "考虑农村水环境保护和促进农业经济可持续发展的需要"⟩
theorem rule_9a6424013e15_3 (e : Evidence) :
    review check_9a6424013e15_3 e = .met ↔ fulfilled check_9a6424013e15_3 e :=
  met_iff check_9a6424013e15_3 e
example : tests check_9a6424013e15_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十四条（节选）　畜禽散养密集区所在地县（市、区）、乡镇人民政府（街道办事处）应当组织对畜禽粪污进行分户收集、集中处理利用。
组织职责核对
-/
def check_9a6424013e15_14 : Rule := ⟨"畜禽散养密集区所在地县（市、区）、乡镇人民政府（街道办事处）", .coordination, "组织", "对畜禽粪污进行分户收集、集中处理利用"⟩
theorem rule_9a6424013e15_14 (e : Evidence) :
    review check_9a6424013e15_14 e = .met ↔ fulfilled check_9a6424013e15_14 e :=
  met_iff check_9a6424013e15_14 e
example : tests check_9a6424013e15_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第十九条（节选）　县（市、区）人民政府有关主管部门和乡镇人民政府（街道办事处）应当指导和监督经营者采取有效措施，
指导监督职责核对
-/
def check_9a6424013e15_19 : Rule := ⟨"县（市、区）人民政府有关主管部门和乡镇人民政府（街道办事处）", .combined, "指导和监督", "经营者采取有效措施"⟩
theorem rule_9a6424013e15_19 (e : Evidence) :
    review check_9a6424013e15_19 e = .met ↔ fulfilled check_9a6424013e15_19 e :=
  met_iff check_9a6424013e15_19 e
example : tests check_9a6424013e15_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第七条（节选）　市、县（市、区）、乡镇人民政府（街道办事处）应当加强农村人居环境治理的宣传教育，
加强工作力度核对
-/
def check_2049b3595901_7 : Rule := ⟨"市、县（市、区）、乡镇人民政府（街道办事处）", .strengthen, "加强", "农村人居环境治理的宣传教育"⟩
theorem rule_2049b3595901_7 (e : Evidence) :
    review check_2049b3595901_7 e = .met ↔ fulfilled check_2049b3595901_7 e :=
  met_iff check_2049b3595901_7 e
example : tests check_2049b3595901_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十五条（节选）　乡镇人民政府（街道办事处）应当组织清理村内道路、公共场所的堆放物，
组织职责核对
-/
def check_2049b3595901_45 : Rule := ⟨"乡镇人民政府（街道办事处）", .coordination, "组织", "清理村内道路、公共场所的堆放物"⟩
theorem rule_2049b3595901_45 (e : Evidence) :
    review check_2049b3595901_45 e = .met ↔ fulfilled check_2049b3595901_45 e :=
  met_iff check_2049b3595901_45 e
example : tests check_2049b3595901_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_b2c79f8cedf7_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_b2c79f8cedf7_29 (e : Evidence) :
    review check_b2c79f8cedf7_29 e = .met ↔ fulfilled check_b2c79f8cedf7_29 e :=
  met_iff check_b2c79f8cedf7_29 e
example : tests check_b2c79f8cedf7_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十七条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_b2c79f8cedf7_47 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_b2c79f8cedf7_47 (e : Evidence) :
    review check_b2c79f8cedf7_47 e = .met ↔ fulfilled check_b2c79f8cedf7_47 e :=
  met_iff check_b2c79f8cedf7_47 e
example : tests check_b2c79f8cedf7_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强对各类历史文化遗产的研究阐释，
加强工作力度核对
-/
def check_89a2459f3a48_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "对各类历史文化遗产的研究阐释"⟩
theorem rule_89a2459f3a48_20 (e : Evidence) :
    review check_89a2459f3a48_20 e = .met ↔ fulfilled check_89a2459f3a48_20 e :=
  met_iff check_89a2459f3a48_20 e
example : tests check_89a2459f3a48_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第八条（节选）　市、县（市、区）人民政府应当加大扬尘污染防治科研经费的投入，
加强工作力度核对
-/
def check_7915c59f7f4d_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "扬尘污染防治科研经费的投入"⟩
theorem rule_7915c59f7f4d_8 (e : Evidence) :
    review check_7915c59f7f4d_8 e = .met ↔ fulfilled check_7915c59f7f4d_8 e :=
  met_iff check_7915c59f7f4d_8 e
example : tests check_7915c59f7f4d_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十七条（节选）　在干燥气候及污染天气等条件下，应当加大道路保洁力度，
加强工作力度核对
-/
def check_7915c59f7f4d_27 : Rule := ⟨"在干燥气候及污染天气等条件下，", .strengthen, "加大", "道路保洁力度"⟩
theorem rule_7915c59f7f4d_27 (e : Evidence) :
    review check_7915c59f7f4d_27 e = .met ↔ fulfilled check_7915c59f7f4d_27 e :=
  met_iff check_7915c59f7f4d_27 e
example : tests check_7915c59f7f4d_27 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对暴雨灾害防御工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_05738ec084b0_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "对暴雨灾害防御工作的组织领导和统筹协调"⟩
theorem rule_05738ec084b0_4 (e : Evidence) :
    review check_05738ec084b0_4 e = .met ↔ fulfilled check_05738ec084b0_4 e :=
  met_iff check_05738ec084b0_4 e
example : tests check_05738ec084b0_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当推动周边市县联合开展暴雨灾害预警协同服务，
推动职责核对
-/
def check_05738ec084b0_41 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "周边市县联合开展暴雨灾害预警协同服务"⟩
theorem rule_05738ec084b0_41 (e : Evidence) :
    review check_05738ec084b0_41 e = .met ↔ fulfilled check_05738ec084b0_41 e :=
  met_iff check_05738ec084b0_41 e
example : tests check_05738ec084b0_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
