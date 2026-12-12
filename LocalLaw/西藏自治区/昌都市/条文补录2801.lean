import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b1817d99a17d_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b1817d99a17d_27 (e : Evidence) :
    review check_b1817d99a17d_27 e = .met ↔ fulfilled check_b1817d99a17d_27 e :=
  met_iff check_b1817d99a17d_27 e
example : tests check_b1817d99a17d_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案，提案人应当派人听取意见，
派员职责核对
-/
def check_b1817d99a17d_39 : Rule := ⟨"常务委员会会议审议地方性法规案，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b1817d99a17d_39 (e : Evidence) :
    review check_b1817d99a17d_39 e = .met ↔ fulfilled check_b1817d99a17d_39 e :=
  met_iff check_b1817d99a17d_39 e
example : tests check_b1817d99a17d_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_b1817d99a17d_40 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_b1817d99a17d_40 (e : Evidence) :
    review check_b1817d99a17d_40 e = .met ↔ fulfilled check_b1817d99a17d_40 e :=
  met_iff check_b1817d99a17d_40 e
example : tests check_b1817d99a17d_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第八条（节选）　广播电视、新闻出版、教育、文化、旅游发展等部门，应当加强市容环境卫生科学知识和公民行为规范的宣传教育工作，
加强工作力度核对
-/
def check_aca150766727_8 : Rule := ⟨"广播电视、新闻出版、教育、文化、旅游发展等部门，", .strengthen, "加强", "市容环境卫生科学知识和公民行为规范的宣传教育工作"⟩
theorem rule_aca150766727_8 (e : Evidence) :
    review check_aca150766727_8 e = .met ↔ fulfilled check_aca150766727_8 e :=
  met_iff check_aca150766727_8 e
example : tests check_aca150766727_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第十三条（节选）　单位和个人都应当参加爱国卫生活动，
参加职责核对
-/
def check_3f81fb051c07_13 : Rule := ⟨"单位和个人都", .procedure, "参加", "爱国卫生活动"⟩
theorem rule_3f81fb051c07_13 (e : Evidence) :
    review check_3f81fb051c07_13 e = .met ↔ fulfilled check_3f81fb051c07_13 e :=
  met_iff check_3f81fb051c07_13 e
example : tests check_3f81fb051c07_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
