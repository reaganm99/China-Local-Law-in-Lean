import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e85621a53e60_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e85621a53e60_15 (e : Evidence) :
    review check_e85621a53e60_15 e = .met ↔ fulfilled check_e85621a53e60_15 e :=
  met_iff check_e85621a53e60_15 e
example : tests check_e85621a53e60_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十七条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_e85621a53e60_27 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_e85621a53e60_27 (e : Evidence) :
    review check_e85621a53e60_27 e = .met ↔ fulfilled check_e85621a53e60_27 e :=
  met_iff check_e85621a53e60_27 e
example : tests check_e85621a53e60_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十四条（节选）　常务委员会会议审议法规案，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_e85621a53e60_34 : Rule := ⟨"常务委员会会议审议法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_e85621a53e60_34 (e : Evidence) :
    review check_e85621a53e60_34 e = .met ↔ fulfilled check_e85621a53e60_34 e :=
  met_iff check_e85621a53e60_34 e
example : tests check_e85621a53e60_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第三条（节选）　农业面源污染防治应当统筹考虑保护农业生态环境与促进农业经济发展的需要，
统筹职责核对
-/
def check_2fa121d39c19_3 : Rule := ⟨"农业面源污染防治", .coordination, "统筹", "考虑保护农业生态环境与促进农业经济发展的需要"⟩
theorem rule_2fa121d39c19_3 (e : Evidence) :
    review check_2fa121d39c19_3 e = .met ↔ fulfilled check_2fa121d39c19_3 e :=
  met_iff check_2fa121d39c19_3 e
example : tests check_2fa121d39c19_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十六条（节选）　负有生态文明建设监督管理职责的有关主管部门以及广播、电视、报刊和网络等新闻媒体，应当加强生态文明公益宣传，
加强工作力度核对
-/
def check_c55f873407d4_36 : Rule := ⟨"负有生态文明建设监督管理职责的有关主管部门以及广播、电视、报刊和网络等新闻媒体，", .strengthen, "加强", "生态文明公益宣传"⟩
theorem rule_c55f873407d4_36 (e : Evidence) :
    review check_c55f873407d4_36 e = .met ↔ fulfilled check_c55f873407d4_36 e :=
  met_iff check_c55f873407d4_36 e
example : tests check_c55f873407d4_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
