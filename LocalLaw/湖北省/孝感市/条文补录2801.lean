import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十九条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_94b268257578_19 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_94b268257578_19 (e : Evidence) :
    review check_94b268257578_19 e = .met ↔ fulfilled check_94b268257578_19 e :=
  met_iff check_94b268257578_19 e
example : tests check_94b268257578_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十一条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_94b268257578_31 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_94b268257578_31 (e : Evidence) :
    review check_94b268257578_31 e = .met ↔ fulfilled check_94b268257578_31 e :=
  met_iff check_94b268257578_31 e
example : tests check_94b268257578_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十八条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_94b268257578_38 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_94b268257578_38 (e : Evidence) :
    review check_94b268257578_38 e = .met ↔ fulfilled check_94b268257578_38 e :=
  met_iff check_94b268257578_38 e
example : tests check_94b268257578_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十二条（节选）　拟提请常务委员会会议表决的法规案，法制工作委员会应当组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
组织职责核对
-/
def check_94b268257578_42 : Rule := ⟨"拟提请常务委员会会议表决的法规案，法制工作委员会", .coordination, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_94b268257578_42 (e : Evidence) :
    review check_94b268257578_42 e = .met ↔ fulfilled check_94b268257578_42 e :=
  met_iff check_94b268257578_42 e
example : tests check_94b268257578_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第八条（节选）　城市绿化主管部门应当会同城乡规划主管部门依据城市总体规划，
会同职责核对
-/
def check_9a0586dae762_8 : Rule := ⟨"城市绿化主管部门", .coordination, "会同", "城乡规划主管部门依据城市总体规划"⟩
theorem rule_9a0586dae762_8 (e : Evidence) :
    review check_9a0586dae762_8 e = .met ↔ fulfilled check_9a0586dae762_8 e :=
  met_iff check_9a0586dae762_8 e
example : tests check_9a0586dae762_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第十九条（节选）　出现严重干旱、重要控制断面流量降至预警流量、重大水污染事故等情形，可能造成用水危机、府澴河断流的，市、县（市、区）人民政府应当组织实施应急调度。
组织实施职责核对
-/
def check_8876d6ab3c17_19 : Rule := ⟨"出现严重干旱、重要控制断面流量降至预警流量、重大水污染事故等情形，可能造成用水危机、府澴河断流的，市、县（市、区）人民政府", .combined, "组织实施", "应急调度"⟩
theorem rule_8876d6ab3c17_19 (e : Evidence) :
    review check_8876d6ab3c17_19 e = .met ↔ fulfilled check_8876d6ab3c17_19 e :=
  met_iff check_8876d6ab3c17_19 e
example : tests check_8876d6ab3c17_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当统筹府澴河流域生态清洁小流域建设，
统筹职责核对
-/
def check_8876d6ab3c17_35 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "府澴河流域生态清洁小流域建设"⟩
theorem rule_8876d6ab3c17_35 (e : Evidence) :
    review check_8876d6ab3c17_35 e = .met ↔ fulfilled check_8876d6ab3c17_35 e :=
  met_iff check_8876d6ab3c17_35 e
example : tests check_8876d6ab3c17_35 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第四条（节选）　市、县（市、区）人民政府（含孝感国家高新技术产业开发区管委会、孝感市临空经济区管委会，下同）应当加强对既有住宅加装电梯工作的领导，
加强工作力度核对
-/
def check_20238084f8b0_4 : Rule := ⟨"市、县（市、区）人民政府（含孝感国家高新技术产业开发区管委会、孝感市临空经济区管委会，下同）", .strengthen, "加强", "对既有住宅加装电梯工作的领导"⟩
theorem rule_20238084f8b0_4 (e : Evidence) :
    review check_20238084f8b0_4 e = .met ↔ fulfilled check_20238084f8b0_4 e :=
  met_iff check_20238084f8b0_4 e
example : tests check_20238084f8b0_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹安排海绵城市设施建设和运行维护资金，
统筹职责核对
-/
def check_f565945dc484_25 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排海绵城市设施建设和运行维护资金"⟩
theorem rule_f565945dc484_25 (e : Evidence) :
    review check_f565945dc484_25 e = .met ↔ fulfilled check_f565945dc484_25 e :=
  met_iff check_f565945dc484_25 e
example : tests check_f565945dc484_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文节选
第十五条（节选）　市、县（市、区）生态环境主管部门应当会同水利、城乡建设等主管部门拟定饮用水水源地保护名录，
会同职责核对
-/
def check_0e4efea901d2_15 : Rule := ⟨"市、县（市、区）生态环境主管部门", .coordination, "会同", "水利、城乡建设等主管部门拟定饮用水水源地保护名录"⟩
theorem rule_0e4efea901d2_15 (e : Evidence) :
    review check_0e4efea901d2_15 e = .met ↔ fulfilled check_0e4efea901d2_15 e :=
  met_iff check_0e4efea901d2_15 e
example : tests check_0e4efea901d2_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
