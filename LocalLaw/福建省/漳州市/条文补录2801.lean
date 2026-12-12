import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第九条（节选）　编制漳州古城保护的各项规划、风貌导则、保护名录、建设标准以及改造利用等重大事项，应当听取漳州古城保护专家委员会意见。
听取职责核对
-/
def check_ee2e672cd247_9 : Rule := ⟨"编制漳州古城保护的各项规划、风貌导则、保护名录、建设标准以及改造利用等重大事项，", .procedure, "听取", "漳州古城保护专家委员会意见"⟩
theorem rule_ee2e672cd247_9 (e : Evidence) :
    review check_ee2e672cd247_9 e = .met ↔ fulfilled check_ee2e672cd247_9 e :=
  met_iff check_ee2e672cd247_9 e
example : tests check_ee2e672cd247_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a97c2fdcdf8b_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a97c2fdcdf8b_23 (e : Evidence) :
    review check_a97c2fdcdf8b_23 e = .met ↔ fulfilled check_a97c2fdcdf8b_23 e :=
  met_iff check_a97c2fdcdf8b_23 e
example : tests check_a97c2fdcdf8b_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漳州市城市文明养犬若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a057984c0ba2
原文节选
第五条（节选）　市、县（区）人民政府应当统筹规划建设犬只收容场所，
统筹职责核对
-/
def check_f3eb0da1cca9_5 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "规划建设犬只收容场所"⟩
theorem rule_f3eb0da1cca9_5 (e : Evidence) :
    review check_f3eb0da1cca9_5 e = .met ↔ fulfilled check_f3eb0da1cca9_5 e :=
  met_iff check_f3eb0da1cca9_5 e
example : tests check_f3eb0da1cca9_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十六条（节选）　市、县（区）人民政府应当推进新型建筑工业化发展，
推进职责核对
-/
def check_63f46cd41419_26 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "新型建筑工业化发展"⟩
theorem rule_63f46cd41419_26 (e : Evidence) :
    review check_63f46cd41419_26 e = .met ↔ fulfilled check_63f46cd41419_26 e :=
  met_iff check_63f46cd41419_26 e
example : tests check_63f46cd41419_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
