import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第五条（节选）　坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，市人民代表大会及其常务委员会应当加强对立法工作的组织协调，
加强工作力度核对
-/
def check_14fac2b78656_5 : Rule := ⟨"坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，市人民代表大会及其常务委员会", .strengthen, "加强", "对立法工作的组织协调"⟩
theorem rule_14fac2b78656_5 (e : Evidence) :
    review check_14fac2b78656_5 e = .met ↔ fulfilled check_14fac2b78656_5 e :=
  met_iff check_14fac2b78656_5 e
example : tests check_14fac2b78656_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第二十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_14fac2b78656_24 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_14fac2b78656_24 (e : Evidence) :
    review check_14fac2b78656_24 e = .met ↔ fulfilled check_14fac2b78656_24 e :=
  met_iff check_14fac2b78656_24 e
example : tests check_14fac2b78656_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十二条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_14fac2b78656_32 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_14fac2b78656_32 (e : Evidence) :
    review check_14fac2b78656_32 e = .met ↔ fulfilled check_14fac2b78656_32 e :=
  met_iff check_14fac2b78656_32 e
example : tests check_14fac2b78656_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十六条（节选）　法制委员会审议法规案时，应当邀请有关专门委员会、常务委员会有关工作机构的成员列席会议，
邀请职责核对
-/
def check_14fac2b78656_36 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关专门委员会、常务委员会有关工作机构的成员列席会议"⟩
theorem rule_14fac2b78656_36 (e : Evidence) :
    review check_14fac2b78656_36 e = .met ↔ fulfilled check_14fac2b78656_36 e :=
  met_iff check_14fac2b78656_36 e
example : tests check_14fac2b78656_36 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第十四条（节选）　批准前应当征求供水单位的意见。
征求职责核对
-/
def check_c4b1c1c3b9c8_14 : Rule := ⟨"批准前", .procedure, "征求", "供水单位的意见"⟩
theorem rule_c4b1c1c3b9c8_14 (e : Evidence) :
    review check_c4b1c1c3b9c8_14 e = .met ↔ fulfilled check_c4b1c1c3b9c8_14 e :=
  met_iff check_c4b1c1c3b9c8_14 e
example : tests check_c4b1c1c3b9c8_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三十一条（节选）　物业服务企业、村（居）民委员会应当协助供水单位做好服务区域内供水设施的安全工作，
协助职责核对
-/
def check_c4b1c1c3b9c8_31 : Rule := ⟨"物业服务企业、村（居）民委员会", .assistance, "协助", "供水单位做好服务区域内供水设施的安全工作"⟩
theorem rule_c4b1c1c3b9c8_31 (e : Evidence) :
    review check_c4b1c1c3b9c8_31 e = .met ↔ fulfilled check_c4b1c1c3b9c8_31 e :=
  met_iff check_c4b1c1c3b9c8_31 e
example : tests check_c4b1c1c3b9c8_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第七条（节选）　新闻媒体应当加强文明行为和文明行为促进工作的公益性宣传和舆论监督，
加强工作力度核对
-/
def check_3f5cbf1f075b_7 : Rule := ⟨"新闻媒体", .strengthen, "加强", "文明行为和文明行为促进工作的公益性宣传和舆论监督"⟩
theorem rule_3f5cbf1f075b_7 (e : Evidence) :
    review check_3f5cbf1f075b_7 e = .met ↔ fulfilled check_3f5cbf1f075b_7 e :=
  met_iff check_3f5cbf1f075b_7 e
example : tests check_3f5cbf1f075b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
