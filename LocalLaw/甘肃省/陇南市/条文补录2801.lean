import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十四条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_344d81a25f43_34 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_344d81a25f43_34 (e : Evidence) :
    review check_344d81a25f43_34 e = .met ↔ fulfilled check_344d81a25f43_34 e :=
  met_iff check_344d81a25f43_34 e
example : tests check_344d81a25f43_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第七条（节选）　报刊、广播、电视、网络等媒体应当加强对养犬管理法律法规、行为规范以及狂犬病防治的宣传教育，
加强工作力度核对
-/
def check_e400bf82e349_7 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "对养犬管理法律法规、行为规范以及狂犬病防治的宣传教育"⟩
theorem rule_e400bf82e349_7 (e : Evidence) :
    review check_e400bf82e349_7 e = .met ↔ fulfilled check_e400bf82e349_7 e :=
  met_iff check_e400bf82e349_7 e
example : tests check_e400bf82e349_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三十二条（节选）　市、县（区）人民政府农业农村主管部门应当推进农业生产体系建设，
推进职责核对
-/
def check_a64400ca802b_32 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .promotion, "推进", "农业生产体系建设"⟩
theorem rule_a64400ca802b_32 (e : Evidence) :
    review check_a64400ca802b_32 e = .met ↔ fulfilled check_a64400ca802b_32 e :=
  met_iff check_a64400ca802b_32 e
example : tests check_a64400ca802b_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
