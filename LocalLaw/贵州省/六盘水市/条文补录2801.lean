import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十九条（节选）　有关专门委员会审议时，应当邀请其他有关专门委员会和法制工作机构的人员列席会议，
邀请职责核对
-/
def check_d653614b330a_29 : Rule := ⟨"有关专门委员会审议时，", .procedure, "邀请", "其他有关专门委员会和法制工作机构的人员列席会议"⟩
theorem rule_d653614b330a_29 (e : Evidence) :
    review check_d653614b330a_29 e = .met ↔ fulfilled check_d653614b330a_29 e :=
  met_iff check_d653614b330a_29 e
example : tests check_d653614b330a_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第五条（节选）　机关、企业事业单位、社会团体、基层群众自治组织和新闻媒体应当加强生活垃圾分类的宣传教育，
加强工作力度核对
-/
def check_df16c6745c49_5 : Rule := ⟨"机关、企业事业单位、社会团体、基层群众自治组织和新闻媒体", .strengthen, "加强", "生活垃圾分类的宣传教育"⟩
theorem rule_df16c6745c49_5 (e : Evidence) :
    review check_df16c6745c49_5 e = .met ↔ fulfilled check_df16c6745c49_5 e :=
  met_iff check_df16c6745c49_5 e
example : tests check_df16c6745c49_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第二十四条（节选）　本市与毕节市应当加强韭菜坪景区司法协作，
加强工作力度核对
-/
def check_d6174c76a2a0_24 : Rule := ⟨"本市与毕节市", .strengthen, "加强", "韭菜坪景区司法协作"⟩
theorem rule_d6174c76a2a0_24 (e : Evidence) :
    review check_d6174c76a2a0_24 e = .met ↔ fulfilled check_d6174c76a2a0_24 e :=
  met_iff check_d6174c76a2a0_24 e
example : tests check_d6174c76a2a0_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
