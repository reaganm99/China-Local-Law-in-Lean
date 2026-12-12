import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十二条（节选）　市文化旅游行政主管部门应当会同自然资源、住房城乡建设、交通运输、水利等部门以及县（市、区）人民政府编制和调整保护名录，
会同职责核对
-/
def check_1956de628438_12 : Rule := ⟨"市文化旅游行政主管部门", .coordination, "会同", "自然资源、住房城乡建设、交通运输、水利等部门以及县（市、区）人民政府编制和调整保护名录"⟩
theorem rule_1956de628438_12 (e : Evidence) :
    review check_1956de628438_12 e = .met ↔ fulfilled check_1956de628438_12 e :=
  met_iff check_1956de628438_12 e
example : tests check_1956de628438_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十二条（节选）　对列入立法计划的立法项目，市人民代表大会有关的专门委员会、常务委员会工作机构应当组织做好立法调研活动。
组织职责核对
-/
def check_220289818c48_22 : Rule := ⟨"对列入立法计划的立法项目，市人民代表大会有关的专门委员会、常务委员会工作机构", .coordination, "组织", "做好立法调研活动"⟩
theorem rule_220289818c48_22 (e : Evidence) :
    review check_220289818c48_22 e = .met ↔ fulfilled check_220289818c48_22 e :=
  met_iff check_220289818c48_22 e
example : tests check_220289818c48_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十七条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_220289818c48_27 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_220289818c48_27 (e : Evidence) :
    review check_220289818c48_27 e = .met ↔ fulfilled check_220289818c48_27 e :=
  met_iff check_220289818c48_27 e
example : tests check_220289818c48_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_220289818c48_40 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_220289818c48_40 (e : Evidence) :
    review check_220289818c48_40 e = .met ↔ fulfilled check_220289818c48_40 e :=
  met_iff check_220289818c48_40 e
example : tests check_220289818c48_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十一条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_220289818c48_41 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_220289818c48_41 (e : Evidence) :
    review check_220289818c48_41 e = .met ↔ fulfilled check_220289818c48_41 e :=
  met_iff check_220289818c48_41 e
example : tests check_220289818c48_41 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十三条（节选）　法制委员会审议法规案时，应当邀请有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_220289818c48_43 : Rule := ⟨"法制委员会审议法规案时，", .procedure, "邀请", "有关专门委员会的成员列席会议"⟩
theorem rule_220289818c48_43 (e : Evidence) :
    review check_220289818c48_43 e = .met ↔ fulfilled check_220289818c48_43 e :=
  met_iff check_220289818c48_43 e
example : tests check_220289818c48_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
