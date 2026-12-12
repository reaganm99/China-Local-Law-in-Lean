import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b49fe23c210b_37 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b49fe23c210b_37 (e : Evidence) :
    review check_b49fe23c210b_37 e = .met ↔ fulfilled check_b49fe23c210b_37 e :=
  met_iff check_b49fe23c210b_37 e
example : tests check_b49fe23c210b_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b49fe23c210b_48 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b49fe23c210b_48 (e : Evidence) :
    review check_b49fe23c210b_48 e = .met ↔ fulfilled check_b49fe23c210b_48 e :=
  met_iff check_b49fe23c210b_48 e
example : tests check_b49fe23c210b_48 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十条（节选）　组织论证、听证，应当邀请起草单位和市人民政府法制工作机构参加。
邀请职责核对
-/
def check_b49fe23c210b_50 : Rule := ⟨"组织论证、听证，", .procedure, "邀请", "起草单位和市人民政府法制工作机构参加"⟩
theorem rule_b49fe23c210b_50 (e : Evidence) :
    review check_b49fe23c210b_50 e = .met ↔ fulfilled check_b49fe23c210b_50 e :=
  met_iff check_b49fe23c210b_50 e
example : tests check_b49fe23c210b_50 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十五条（节选）　市、县（市）城乡规划主管部门应当会同有关部门依据城市总体规划、县（市）人民政府所在地镇总体规划，
会同职责核对
-/
def check_e661935c6fa3_15 : Rule := ⟨"市、县（市）城乡规划主管部门", .coordination, "会同有关部门", "依据城市总体规划、县（市）人民政府所在地镇总体规划"⟩
theorem rule_e661935c6fa3_15 (e : Evidence) :
    review check_e661935c6fa3_15 e = .met ↔ fulfilled check_e661935c6fa3_15 e :=
  met_iff check_e661935c6fa3_15 e
example : tests check_e661935c6fa3_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第七条（节选）　市、县（市）区人民政府应当加大废弃食用菌包污染环境防治工作的财政投入，
加强工作力度核对
-/
def check_104cfee60a20_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加大", "废弃食用菌包污染环境防治工作的财政投入"⟩
theorem rule_104cfee60a20_7 (e : Evidence) :
    review check_104cfee60a20_7 e = .met ↔ fulfilled check_104cfee60a20_7 e :=
  met_iff check_104cfee60a20_7 e
example : tests check_104cfee60a20_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十三条（节选）　市、县（市）区人民政府应当鼓励社会各类投资主体建设、运营废弃食用菌包处置项目，
鼓励职责核对
-/
def check_104cfee60a20_13 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "社会各类投资主体建设、运营废弃食用菌包处置项目"⟩
theorem rule_104cfee60a20_13 (e : Evidence) :
    review check_104cfee60a20_13 e = .met ↔ fulfilled check_104cfee60a20_13 e :=
  met_iff check_104cfee60a20_13 e
example : tests check_104cfee60a20_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
