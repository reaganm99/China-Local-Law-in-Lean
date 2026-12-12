import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第十二条（节选）　市人民代表大会会议举行前，市人民代表大会代表应当参加市人民代表大会常务委员会和所在选区人民代表大会常务委员会组织的集中视察、专题调研等活动，
参加职责核对
-/
def check_b6a7b4277352_12 : Rule := ⟨"市人民代表大会会议举行前，市人民代表大会代表", .procedure, "参加", "市人民代表大会常务委员会和所在选区人民代表大会常务委员会组织的集中视察、专题调研等活动"⟩
theorem rule_b6a7b4277352_12 (e : Evidence) :
    review check_b6a7b4277352_12 e = .met ↔ fulfilled check_b6a7b4277352_12 e :=
  met_iff check_b6a7b4277352_12 e
example : tests check_b6a7b4277352_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十八条（节选）　市人民代表大会举行投票选举前，主席团应当组织市人大常委会主任、副主任，
组织职责核对
-/
def check_b6a7b4277352_48 : Rule := ⟨"市人民代表大会举行投票选举前，主席团", .coordination, "组织", "市人大常委会主任、副主任"⟩
theorem rule_b6a7b4277352_48 (e : Evidence) :
    review check_b6a7b4277352_48 e = .met ↔ fulfilled check_b6a7b4277352_48 e :=
  met_iff check_b6a7b4277352_48 e
example : tests check_b6a7b4277352_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十二条（节选）　市、县（市、区）人民政府应当统筹协调农村环境卫生基础设施建设，
统筹协调职责核对
-/
def check_d2161f2e7789_12 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹协调", "农村环境卫生基础设施建设"⟩
theorem rule_d2161f2e7789_12 (e : Evidence) :
    review check_d2161f2e7789_12 e = .met ↔ fulfilled check_d2161f2e7789_12 e :=
  met_iff check_d2161f2e7789_12 e
example : tests check_d2161f2e7789_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_832ca0ef4d41_30 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_832ca0ef4d41_30 (e : Evidence) :
    review check_832ca0ef4d41_30 e = .met ↔ fulfilled check_832ca0ef4d41_30 e :=
  met_iff check_832ca0ef4d41_30 e
example : tests check_832ca0ef4d41_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十二条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议。
邀请职责核对
-/
def check_832ca0ef4d41_42 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_832ca0ef4d41_42 (e : Evidence) :
    review check_832ca0ef4d41_42 e = .met ↔ fulfilled check_832ca0ef4d41_42 e :=
  met_iff check_832ca0ef4d41_42 e
example : tests check_832ca0ef4d41_42 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_832ca0ef4d41_50 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_832ca0ef4d41_50 (e : Evidence) :
    review check_832ca0ef4d41_50 e = .met ↔ fulfilled check_832ca0ef4d41_50 e :=
  met_iff check_832ca0ef4d41_50 e
example : tests check_832ca0ef4d41_50 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第四条（节选）　市、县（市、区）人民政府应当统筹协调养犬管理工作，
统筹协调职责核对
-/
def check_35e55a0b33be_4 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹协调", "养犬管理工作"⟩
theorem rule_35e55a0b33be_4 (e : Evidence) :
    review check_35e55a0b33be_4 e = .met ↔ fulfilled check_35e55a0b33be_4 e :=
  met_iff check_35e55a0b33be_4 e
example : tests check_35e55a0b33be_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十二条（节选）　编制旅游资源保护和开发专项规划，应当征求有关部门、专家和社会公众意见。
征求职责核对
-/
def check_02a3183be6c9_12 : Rule := ⟨"编制旅游资源保护和开发专项规划，", .procedure, "征求", "有关部门、专家和社会公众意见"⟩
theorem rule_02a3183be6c9_12 (e : Evidence) :
    review check_02a3183be6c9_12 e = .met ↔ fulfilled check_02a3183be6c9_12 e :=
  met_iff check_02a3183be6c9_12 e
example : tests check_02a3183be6c9_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十四条（节选）　发展全域旅游的县（市、区）在旅游总体规划编制阶段，应当征求市旅游主管部门的意见。
征求职责核对
-/
def check_02a3183be6c9_14 : Rule := ⟨"发展全域旅游的县（市、区）在旅游总体规划编制阶段，", .procedure, "征求", "市旅游主管部门的意见"⟩
theorem rule_02a3183be6c9_14 (e : Evidence) :
    review check_02a3183be6c9_14 e = .met ↔ fulfilled check_02a3183be6c9_14 e :=
  met_iff check_02a3183be6c9_14 e
example : tests check_02a3183be6c9_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三十四条（节选）　市、区域内县级人民政府应当推进节水型社会建设，
推进职责核对
-/
def check_0653bb47e2a6_34 : Rule := ⟨"市、区域内县级人民政府", .promotion, "推进", "节水型社会建设"⟩
theorem rule_0653bb47e2a6_34 (e : Evidence) :
    review check_0653bb47e2a6_34 e = .met ↔ fulfilled check_0653bb47e2a6_34 e :=
  met_iff check_0653bb47e2a6_34 e
example : tests check_0653bb47e2a6_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第三十七条（节选）　市、区域内县级人民政府应当加大生态保护及综合治理建设资金投入。
加强工作力度核对
-/
def check_0653bb47e2a6_37 : Rule := ⟨"市、区域内县级人民政府", .strengthen, "加大", "生态保护及综合治理建设资金投入"⟩
theorem rule_0653bb47e2a6_37 (e : Evidence) :
    review check_0653bb47e2a6_37 e = .met ↔ fulfilled check_0653bb47e2a6_37 e :=
  met_iff check_0653bb47e2a6_37 e
example : tests check_0653bb47e2a6_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第八条（节选）　市、县（市、区）人民政府应当鼓励公民、法人和其他组织参与非物质文化遗产保护工作，
鼓励职责核对
-/
def check_b15b918371c3_8 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "鼓励", "公民、法人和其他组织参与非物质文化遗产保护工作"⟩
theorem rule_b15b918371c3_8 (e : Evidence) :
    review check_b15b918371c3_8 e = .met ↔ fulfilled check_b15b918371c3_8 e :=
  met_iff check_b15b918371c3_8 e
example : tests check_b15b918371c3_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
