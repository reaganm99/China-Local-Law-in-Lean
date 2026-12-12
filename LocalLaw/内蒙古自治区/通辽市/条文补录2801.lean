import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a8ecf7dec67f_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a8ecf7dec67f_20 (e : Evidence) :
    review check_a8ecf7dec67f_20 e = .met ↔ fulfilled check_a8ecf7dec67f_20 e :=
  met_iff check_a8ecf7dec67f_20 e
example : tests check_a8ecf7dec67f_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a8ecf7dec67f_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a8ecf7dec67f_33 (e : Evidence) :
    review check_a8ecf7dec67f_33 e = .met ↔ fulfilled check_a8ecf7dec67f_33 e :=
  met_iff check_a8ecf7dec67f_33 e
example : tests check_a8ecf7dec67f_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通辽市早夜市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5
原文节选
第五条（节选）　市、旗县级人民政府及其有关部门，通辽经济技术开发区管理委员会应当统筹规划、建设、改造早夜市公共厕所、垃圾收集、消防、停车泊位（场）、供电、照明、视频监控、供水、排污等配套设施。
统筹职责核对
-/
def check_ca1e47de9c90_5 : Rule := ⟨"市、旗县级人民政府及其有关部门，通辽经济技术开发区管理委员会", .coordination, "统筹", "规划、建设、改造早夜市公共厕所、垃圾收集、消防、停车泊位（场）、供电、照明、视频监控、供水、排污等配套设施"⟩
theorem rule_ca1e47de9c90_5 (e : Evidence) :
    review check_ca1e47de9c90_5 e = .met ↔ fulfilled check_ca1e47de9c90_5 e :=
  met_iff check_ca1e47de9c90_5 e
example : tests check_ca1e47de9c90_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第八条（节选）　市、旗县级、苏木乡镇人民政府应当组织有关部门开展沙化土地治理知识宣传教育，
组织职责核对
-/
def check_9fc27101db85_8 : Rule := ⟨"市、旗县级、苏木乡镇人民政府", .coordination, "组织", "有关部门开展沙化土地治理知识宣传教育"⟩
theorem rule_9fc27101db85_8 (e : Evidence) :
    review check_9fc27101db85_8 e = .met ↔ fulfilled check_9fc27101db85_8 e :=
  met_iff check_9fc27101db85_8 e
example : tests check_9fc27101db85_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
