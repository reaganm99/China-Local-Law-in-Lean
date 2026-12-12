import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十七条（节选）　列入常务委员会会议议程的地方性法规案，在常务委员会初次审议三十日前，应当征求省人大有关专门委员会的意见。
征求职责核对
-/
def check_07667c5b673a_37 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在常务委员会初次审议三十日前，", .procedure, "征求", "省人大有关专门委员会的意见"⟩
theorem rule_07667c5b673a_37 (e : Evidence) :
    review check_07667c5b673a_37 e = .met ↔ fulfilled check_07667c5b673a_37 e :=
  met_iff check_07667c5b673a_37 e
example : tests check_07667c5b673a_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十一条（节选）　法制委员会审议地方性法规草案时，应当邀请有关专门委员会的人员列席会议，
邀请职责核对
-/
def check_07667c5b673a_41 : Rule := ⟨"法制委员会审议地方性法规草案时，", .procedure, "邀请", "有关专门委员会的人员列席会议"⟩
theorem rule_07667c5b673a_41 (e : Evidence) :
    review check_07667c5b673a_41 e = .met ↔ fulfilled check_07667c5b673a_41 e :=
  met_iff check_07667c5b673a_41 e
example : tests check_07667c5b673a_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十三条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和法工委应当听取各方面的意见。
听取职责核对
-/
def check_07667c5b673a_43 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和法工委", .procedure, "听取", "各方面的意见"⟩
theorem rule_07667c5b673a_43 (e : Evidence) :
    review check_07667c5b673a_43 e = .met ↔ fulfilled check_07667c5b673a_43 e :=
  met_iff check_07667c5b673a_43 e
example : tests check_07667c5b673a_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
