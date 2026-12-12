import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五条（节选）　坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，市人民代表大会及其常务委员会应当加强对立法工作的组织协调，
加强工作力度核对
-/
def check_0230585ca992_5 : Rule := ⟨"坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，市人民代表大会及其常务委员会", .strengthen, "加强", "对立法工作的组织协调"⟩
theorem rule_0230585ca992_5 (e : Evidence) :
    review check_0230585ca992_5 e = .met ↔ fulfilled check_0230585ca992_5 e :=
  met_iff check_0230585ca992_5 e
example : tests check_0230585ca992_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第二十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0230585ca992_24 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0230585ca992_24 (e : Evidence) :
    review check_0230585ca992_24 e = .met ↔ fulfilled check_0230585ca992_24 e :=
  met_iff check_0230585ca992_24 e
example : tests check_0230585ca992_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十二条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0230585ca992_32 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0230585ca992_32 (e : Evidence) :
    review check_0230585ca992_32 e = .met ↔ fulfilled check_0230585ca992_32 e :=
  met_iff check_0230585ca992_32 e
example : tests check_0230585ca992_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文节选
第五条（节选）　居（村）民委员会、物业服务企业应当配合有关部门开展养犬管理工作，
配合职责核对
-/
def check_cd3283d9c163_5 : Rule := ⟨"居（村）民委员会、物业服务企业", .assistance, "配合", "有关部门开展养犬管理工作"⟩
theorem rule_cd3283d9c163_5 (e : Evidence) :
    review check_cd3283d9c163_5 e = .met ↔ fulfilled check_cd3283d9c163_5 e :=
  met_iff check_cd3283d9c163_5 e
example : tests check_cd3283d9c163_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
