import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0cdb35d78054_11 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0cdb35d78054_11 (e : Evidence) :
    review check_0cdb35d78054_11 e = .met ↔ fulfilled check_0cdb35d78054_11 e :=
  met_iff check_0cdb35d78054_11 e
example : tests check_0cdb35d78054_11 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十一条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的人大代表列席会议。
邀请职责核对
-/
def check_0cdb35d78054_21 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的人大代表列席会议"⟩
theorem rule_0cdb35d78054_21 (e : Evidence) :
    review check_0cdb35d78054_21 e = .met ↔ fulfilled check_0cdb35d78054_21 e :=
  met_iff check_0cdb35d78054_21 e
example : tests check_0cdb35d78054_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十四条（节选）　市人民代表大会常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0cdb35d78054_24 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0cdb35d78054_24 (e : Evidence) :
    review check_0cdb35d78054_24 e = .met ↔ fulfilled check_0cdb35d78054_24 e :=
  met_iff check_0cdb35d78054_24 e
example : tests check_0cdb35d78054_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十八条（节选）　地方性法规案应当征求县级人民代表大会常务委员会的意见和建议，
征求职责核对
-/
def check_0cdb35d78054_28 : Rule := ⟨"地方性法规案", .procedure, "征求", "县级人民代表大会常务委员会的意见和建议"⟩
theorem rule_0cdb35d78054_28 (e : Evidence) :
    review check_0cdb35d78054_28 e = .met ↔ fulfilled check_0cdb35d78054_28 e :=
  met_iff check_0cdb35d78054_28 e
example : tests check_0cdb35d78054_28 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第十一条（节选）　在铁山水库饮用水水源保护区内应当加强污水处理设施建设和日常运行监管工作，
加强工作力度核对
-/
def check_827314f744c9_11 : Rule := ⟨"在铁山水库饮用水水源保护区内", .strengthen, "加强", "污水处理设施建设和日常运行监管工作"⟩
theorem rule_827314f744c9_11 (e : Evidence) :
    review check_827314f744c9_11 e = .met ↔ fulfilled check_827314f744c9_11 e :=
  met_iff check_827314f744c9_11 e
example : tests check_827314f744c9_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
