import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十三条（节选）　涉及行政管理的地方性法规草案，应当征求利益相关方的意见；
征求职责核对
-/
def check_d7aad9c26b2b_23 : Rule := ⟨"涉及行政管理的地方性法规草案，", .procedure, "征求", "利益相关方的意见"⟩
theorem rule_d7aad9c26b2b_23 (e : Evidence) :
    review check_d7aad9c26b2b_23 e = .met ↔ fulfilled check_d7aad9c26b2b_23 e :=
  met_iff check_d7aad9c26b2b_23 e
example : tests check_d7aad9c26b2b_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_d7aad9c26b2b_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_d7aad9c26b2b_29 (e : Evidence) :
    review check_d7aad9c26b2b_29 e = .met ↔ fulfilled check_d7aad9c26b2b_29 e :=
  met_iff check_d7aad9c26b2b_29 e
example : tests check_d7aad9c26b2b_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十七条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d7aad9c26b2b_47 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d7aad9c26b2b_47 (e : Evidence) :
    review check_d7aad9c26b2b_47 e = .met ↔ fulfilled check_d7aad9c26b2b_47 e :=
  met_iff check_d7aad9c26b2b_47 e
example : tests check_d7aad9c26b2b_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第五条（节选）　市、县（含区，下同）人民政府应当加强工业遗产保护和利用工作，
加强工作力度核对
-/
def check_4ce0517cf3b1_5 : Rule := ⟨"市、县（含区，下同）人民政府", .strengthen, "加强", "工业遗产保护和利用工作"⟩
theorem rule_4ce0517cf3b1_5 (e : Evidence) :
    review check_4ce0517cf3b1_5 e = .met ↔ fulfilled check_4ce0517cf3b1_5 e :=
  met_iff check_4ce0517cf3b1_5 e
example : tests check_4ce0517cf3b1_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第二十一条（节选）　阜新查海遗址博物馆应当加强查海文化知识产权保护。
加强工作力度核对
-/
def check_f1358fea9ff0_21 : Rule := ⟨"阜新查海遗址博物馆", .strengthen, "加强", "查海文化知识产权保护"⟩
theorem rule_f1358fea9ff0_21 (e : Evidence) :
    review check_f1358fea9ff0_21 e = .met ↔ fulfilled check_f1358fea9ff0_21 e :=
  met_iff check_f1358fea9ff0_21 e
example : tests check_f1358fea9ff0_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第十二条（节选）　市、县气象主管机构及其所属气象台站应当加强干旱、暴雨、暴雪、大风、大雾、冰雹、雷电、沙尘暴等灾害性天气的监测、预报、预警技术和方法研究，
加强工作力度核对
-/
def check_8191661c3847_12 : Rule := ⟨"市、县气象主管机构及其所属气象台站", .strengthen, "加强", "干旱、暴雨、暴雪、大风、大雾、冰雹、雷电、沙尘暴等灾害性天气的监测、预报、预警技术和方法研究"⟩
theorem rule_8191661c3847_12 (e : Evidence) :
    review check_8191661c3847_12 e = .met ↔ fulfilled check_8191661c3847_12 e :=
  met_iff check_8191661c3847_12 e
example : tests check_8191661c3847_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第十六条（节选）　细河流域县、乡镇人民政府应当支持单位和个人实施坡耕地综合治理，
支持职责核对
-/
def check_99b2301e1739_16 : Rule := ⟨"细河流域县、乡镇人民政府", .assistance, "支持", "单位和个人实施坡耕地综合治理"⟩
theorem rule_99b2301e1739_16 (e : Evidence) :
    review check_99b2301e1739_16 e = .met ↔ fulfilled check_99b2301e1739_16 e :=
  met_iff check_99b2301e1739_16 e
example : tests check_99b2301e1739_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十三条（节选）　新建企业和园区在规划建设时应当统筹考虑排水、水处理及水循环利用设施建设，
统筹职责核对
-/
def check_99b2301e1739_23 : Rule := ⟨"新建企业和园区在规划建设时", .coordination, "统筹", "考虑排水、水处理及水循环利用设施建设"⟩
theorem rule_99b2301e1739_23 (e : Evidence) :
    review check_99b2301e1739_23 e = .met ↔ fulfilled check_99b2301e1739_23 e :=
  met_iff check_99b2301e1739_23 e
example : tests check_99b2301e1739_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十二条（节选）　市、细河流域县人民政府及政府有关部门应当协同推进细河流域生态保护和高质量发展战略与乡村振兴战略的实施，
协同职责核对
-/
def check_99b2301e1739_42 : Rule := ⟨"市、细河流域县人民政府及政府有关部门", .coordination, "协同", "推进细河流域生态保护和高质量发展战略与乡村振兴战略的实施"⟩
theorem rule_99b2301e1739_42 (e : Evidence) :
    review check_99b2301e1739_42 e = .met ↔ fulfilled check_99b2301e1739_42 e :=
  met_iff check_99b2301e1739_42 e
example : tests check_99b2301e1739_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第四条（节选）　市、县（含区，下同）人民政府应当加强对草原保护、建设、利用的管理，
加强工作力度核对
-/
def check_bdeef2c0502c_4 : Rule := ⟨"市、县（含区，下同）人民政府", .strengthen, "加强", "对草原保护、建设、利用的管理"⟩
theorem rule_bdeef2c0502c_4 (e : Evidence) :
    review check_bdeef2c0502c_4 e = .met ↔ fulfilled check_bdeef2c0502c_4 e :=
  met_iff check_bdeef2c0502c_4 e
example : tests check_bdeef2c0502c_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第八条（节选）　市、县人民政府应当支持高等院校、科研单位开展防沙治沙科学技术研究，
支持职责核对
-/
def check_b8d03d69c54a_8 : Rule := ⟨"市、县人民政府", .assistance, "支持", "高等院校、科研单位开展防沙治沙科学技术研究"⟩
theorem rule_b8d03d69c54a_8 (e : Evidence) :
    review check_b8d03d69c54a_8 e = .met ↔ fulfilled check_b8d03d69c54a_8 e :=
  met_iff check_b8d03d69c54a_8 e
example : tests check_b8d03d69c54a_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
