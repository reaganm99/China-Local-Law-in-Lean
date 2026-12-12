import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第七条（节选）　市、镇人民政府，市市容和环境卫生、教育、文化、卫生等部门及居（村）民委员会，应当加强市容和环境卫生法律法规和知识宣传教育，
加强工作力度核对
-/
def check_67478a49b90c_7 : Rule := ⟨"市、镇人民政府，市市容和环境卫生、教育、文化、卫生等部门及居（村）民委员会，", .strengthen, "加强", "市容和环境卫生法律法规和知识宣传教育"⟩
theorem rule_67478a49b90c_7 (e : Evidence) :
    review check_67478a49b90c_7 e = .met ↔ fulfilled check_67478a49b90c_7 e :=
  met_iff check_67478a49b90c_7 e
example : tests check_67478a49b90c_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_212ad163d4c3_16 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_212ad163d4c3_16 (e : Evidence) :
    review check_212ad163d4c3_16 e = .met ↔ fulfilled check_212ad163d4c3_16 e :=
  met_iff check_212ad163d4c3_16 e
example : tests check_212ad163d4c3_16 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_212ad163d4c3_30 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_212ad163d4c3_30 (e : Evidence) :
    review check_212ad163d4c3_30 e = .met ↔ fulfilled check_212ad163d4c3_30 e :=
  met_iff check_212ad163d4c3_30 e
example : tests check_212ad163d4c3_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第七条（节选）　机关、企业事业单位、其他组织和新闻媒体应当加强绿化宣传教育，
加强工作力度核对
-/
def check_8abb29f24d27_7 : Rule := ⟨"机关、企业事业单位、其他组织和新闻媒体", .strengthen, "加强", "绿化宣传教育"⟩
theorem rule_8abb29f24d27_7 (e : Evidence) :
    review check_8abb29f24d27_7 e = .met ↔ fulfilled check_8abb29f24d27_7 e :=
  met_iff check_8abb29f24d27_7 e
example : tests check_8abb29f24d27_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
