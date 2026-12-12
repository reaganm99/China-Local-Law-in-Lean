import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十二条（节选）　各代表团审议法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_c1a3abfdb4f8_22 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_c1a3abfdb4f8_22 (e : Evidence) :
    review check_c1a3abfdb4f8_22 e = .met ↔ fulfilled check_c1a3abfdb4f8_22 e :=
  met_iff check_c1a3abfdb4f8_22 e
example : tests check_c1a3abfdb4f8_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十五条（节选）　常务委员会会议审议法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_c1a3abfdb4f8_35 : Rule := ⟨"常务委员会会议审议法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_c1a3abfdb4f8_35 (e : Evidence) :
    review check_c1a3abfdb4f8_35 e = .met ↔ fulfilled check_c1a3abfdb4f8_35 e :=
  met_iff check_c1a3abfdb4f8_35 e
example : tests check_c1a3abfdb4f8_35 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十六条（节选）　法制委员会审议法规案时，应当邀请有关委员会的人员列席会议，
邀请职责核对
-/
def check_c1a3abfdb4f8_36 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关委员会的人员列席会议"⟩
theorem rule_c1a3abfdb4f8_36 (e : Evidence) :
    review check_c1a3abfdb4f8_36 e = .met ↔ fulfilled check_c1a3abfdb4f8_36 e :=
  met_iff check_c1a3abfdb4f8_36 e
example : tests check_c1a3abfdb4f8_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第六条（节选）　供水、供电、供气、供暖、邮政、通信、卫生健康、公共交通等单位应当配合做好城市市容管理工作。
配合职责核对
-/
def check_dca5e18cc380_6 : Rule := ⟨"供水、供电、供气、供暖、邮政、通信、卫生健康、公共交通等单位", .assistance, "配合", "做好城市市容管理工作"⟩
theorem rule_dca5e18cc380_6 (e : Evidence) :
    review check_dca5e18cc380_6 e = .met ↔ fulfilled check_dca5e18cc380_6 e :=
  met_iff check_dca5e18cc380_6 e
example : tests check_dca5e18cc380_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
