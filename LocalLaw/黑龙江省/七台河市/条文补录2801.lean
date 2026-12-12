import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d623301e6458_36 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d623301e6458_36 (e : Evidence) :
    review check_d623301e6458_36 e = .met ↔ fulfilled check_d623301e6458_36 e :=
  met_iff check_d623301e6458_36 e
example : tests check_d623301e6458_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d623301e6458_51 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d623301e6458_51 (e : Evidence) :
    review check_d623301e6458_51 e = .met ↔ fulfilled check_d623301e6458_51 e :=
  met_iff check_d623301e6458_51 e
example : tests check_d623301e6458_51 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当统筹规划、合理分配、科学调度和利用水资源，
统筹职责核对
-/
def check_4f04aee2ba23_12 : Rule := ⟨"市、县（区）人民政府及其有关部门", .coordination, "统筹", "规划、合理分配、科学调度和利用水资源"⟩
theorem rule_4f04aee2ba23_12 (e : Evidence) :
    review check_4f04aee2ba23_12 e = .met ↔ fulfilled check_4f04aee2ba23_12 e :=
  met_iff check_4f04aee2ba23_12 e
example : tests check_4f04aee2ba23_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十七条（节选）　市、县（区）人民政府应当鼓励支持各类经营主体依托乡村山水、田园、冰雪等资源，
鼓励职责核对
-/
def check_e0e6eb9a73f8_17 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "支持各类经营主体依托乡村山水、田园、冰雪等资源"⟩
theorem rule_e0e6eb9a73f8_17 (e : Evidence) :
    review check_e0e6eb9a73f8_17 e = .met ↔ fulfilled check_e0e6eb9a73f8_17 e :=
  met_iff check_e0e6eb9a73f8_17 e
example : tests check_e0e6eb9a73f8_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
