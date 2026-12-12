import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十一条（节选）　立法调研、座谈、论证、听证等活动应当邀请有关省、市人民代表大会代表参加。
邀请职责核对
-/
def check_2655412843ea_11 : Rule := ⟨"立法调研、座谈、论证、听证等活动", .procedure, "邀请", "有关省、市人民代表大会代表参加"⟩
theorem rule_2655412843ea_11 (e : Evidence) :
    review check_2655412843ea_11 e = .met ↔ fulfilled check_2655412843ea_11 e :=
  met_iff check_2655412843ea_11 e
example : tests check_2655412843ea_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2655412843ea_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2655412843ea_25 (e : Evidence) :
    review check_2655412843ea_25 e = .met ↔ fulfilled check_2655412843ea_25 e :=
  met_iff check_2655412843ea_25 e
example : tests check_2655412843ea_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十九条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_2655412843ea_39 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_2655412843ea_39 (e : Evidence) :
    review check_2655412843ea_39 e = .met ↔ fulfilled check_2655412843ea_39 e :=
  met_iff check_2655412843ea_39 e
example : tests check_2655412843ea_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十七条（节选）　市、县（区）人民政府应当推进生态保护和治理，
推进职责核对
-/
def check_ded606e038a1_17 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "生态保护和治理"⟩
theorem rule_ded606e038a1_17 (e : Evidence) :
    review check_ded606e038a1_17 e = .met ↔ fulfilled check_ded606e038a1_17 e :=
  met_iff check_ded606e038a1_17 e
example : tests check_ded606e038a1_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第九条（节选）　节约用水区域专项规划的制定和修改应当征求专家和公众的意见。
征求职责核对
-/
def check_4e54edfe860c_9 : Rule := ⟨"节约用水区域专项规划的制定和修改", .procedure, "征求", "专家和公众的意见"⟩
theorem rule_4e54edfe860c_9 (e : Evidence) :
    review check_4e54edfe860c_9 e = .met ↔ fulfilled check_4e54edfe860c_9 e :=
  met_iff check_4e54edfe860c_9 e
example : tests check_4e54edfe860c_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
