import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十三条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_f406f8e72cc4_13 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_f406f8e72cc4_13 (e : Evidence) :
    review check_f406f8e72cc4_13 e = .met ↔ fulfilled check_f406f8e72cc4_13 e :=
  met_iff check_f406f8e72cc4_13 e
example : tests check_f406f8e72cc4_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f406f8e72cc4_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f406f8e72cc4_15 (e : Evidence) :
    review check_f406f8e72cc4_15 e = .met ↔ fulfilled check_f406f8e72cc4_15 e :=
  met_iff check_f406f8e72cc4_15 e
example : tests check_f406f8e72cc4_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f406f8e72cc4_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f406f8e72cc4_33 (e : Evidence) :
    review check_f406f8e72cc4_33 e = .met ↔ fulfilled check_f406f8e72cc4_33 e :=
  met_iff check_f406f8e72cc4_33 e
example : tests check_f406f8e72cc4_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_f406f8e72cc4_34 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_f406f8e72cc4_34 (e : Evidence) :
    review check_f406f8e72cc4_34 e = .met ↔ fulfilled check_f406f8e72cc4_34 e :=
  met_iff check_f406f8e72cc4_34 e
example : tests check_f406f8e72cc4_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第三十五条（节选）　开展科学研究、调查应当征求保护区管理机构的意见，
征求职责核对
-/
def check_8ea69aa23dd1_35 : Rule := ⟨"开展科学研究、调查", .procedure, "征求", "保护区管理机构的意见"⟩
theorem rule_8ea69aa23dd1_35 (e : Evidence) :
    review check_8ea69aa23dd1_35 e = .met ↔ fulfilled check_8ea69aa23dd1_35 e :=
  met_iff check_8ea69aa23dd1_35 e
example : tests check_8ea69aa23dd1_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第六条（节选）　社区居（村）民委员会应当协助街道办事处、乡（镇）人民政府做好物业管理相关工作。
协助职责核对
-/
def check_74c4a0b62f43_6 : Rule := ⟨"社区居（村）民委员会", .assistance, "协助", "街道办事处、乡（镇）人民政府做好物业管理相关工作"⟩
theorem rule_74c4a0b62f43_6 (e : Evidence) :
    review check_74c4a0b62f43_6 e = .met ↔ fulfilled check_74c4a0b62f43_6 e :=
  met_iff check_74c4a0b62f43_6 e
example : tests check_74c4a0b62f43_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十一条（节选）　对未成立业主组织的保障性住房、安置房小区和完成综合改造的老旧住宅小区，街道办事处、乡（镇）人民政府应当指导成立业主组织，
指导职责核对
-/
def check_74c4a0b62f43_31 : Rule := ⟨"对未成立业主组织的保障性住房、安置房小区和完成综合改造的老旧住宅小区，街道办事处、乡（镇）人民政府", .assistance, "指导", "成立业主组织"⟩
theorem rule_74c4a0b62f43_31 (e : Evidence) :
    review check_74c4a0b62f43_31 e = .met ↔ fulfilled check_74c4a0b62f43_31 e :=
  met_iff check_74c4a0b62f43_31 e
example : tests check_74c4a0b62f43_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
