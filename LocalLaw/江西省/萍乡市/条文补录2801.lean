import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第五条（节选）　市人民政府在编制涉及大气污染防治的规划时应当征求株洲市人民政府的意见，
征求职责核对
-/
def check_a1b2cdf143f9_5 : Rule := ⟨"市人民政府在编制涉及大气污染防治的规划时", .procedure, "征求", "株洲市人民政府的意见"⟩
theorem rule_a1b2cdf143f9_5 (e : Evidence) :
    review check_a1b2cdf143f9_5 e = .met ↔ fulfilled check_a1b2cdf143f9_5 e :=
  met_iff check_a1b2cdf143f9_5 e
example : tests check_a1b2cdf143f9_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965605febe49fa
原文节选
第六条（节选）　生态环境主管部门和其他有关部门应当加强大气污染防治的信息化建设，
加强工作力度核对
-/
def check_a1b2cdf143f9_6 : Rule := ⟨"生态环境主管部门和其他有关部门", .strengthen, "加强", "大气污染防治的信息化建设"⟩
theorem rule_a1b2cdf143f9_6 (e : Evidence) :
    review check_a1b2cdf143f9_6 e = .met ↔ fulfilled check_a1b2cdf143f9_6 e :=
  met_iff check_a1b2cdf143f9_6 e
example : tests check_a1b2cdf143f9_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第五条（节选）　市、县（区）人民政府（含经济开发区、风景名胜区、工业园区，下同）应当加强对燃气工作的领导，
加强工作力度核对
-/
def check_481862debaf4_5 : Rule := ⟨"市、县（区）人民政府（含经济开发区、风景名胜区、工业园区，下同）", .strengthen, "加强", "对燃气工作的领导"⟩
theorem rule_481862debaf4_5 (e : Evidence) :
    review check_481862debaf4_5 e = .met ↔ fulfilled check_481862debaf4_5 e :=
  met_iff check_481862debaf4_5 e
example : tests check_481862debaf4_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第十条（节选）　立法建议项目列入立法规划和年度立法计划前，市人民代表大会常务委员会法制工作机构应当会同市人民代表大会有关专门委员会、常务委员会有关工作机构、市人民政府承担法制工作的部门进行立项论证，
会同职责核对
-/
def check_918c4982f5e0_10 : Rule := ⟨"立法建议项目列入立法规划和年度立法计划前，市人民代表大会常务委员会法制工作机构", .coordination, "会同", "市人民代表大会有关专门委员会、常务委员会有关工作机构、市人民政府承担法制工作的部门进行立项论证"⟩
theorem rule_918c4982f5e0_10 (e : Evidence) :
    review check_918c4982f5e0_10 e = .met ↔ fulfilled check_918c4982f5e0_10 e :=
  met_iff check_918c4982f5e0_10 e
example : tests check_918c4982f5e0_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第二十一条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_918c4982f5e0_21 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_918c4982f5e0_21 (e : Evidence) :
    review check_918c4982f5e0_21 e = .met ↔ fulfilled check_918c4982f5e0_21 e :=
  met_iff check_918c4982f5e0_21 e
example : tests check_918c4982f5e0_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第三十八条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_918c4982f5e0_38 : Rule := ⟨"常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_918c4982f5e0_38 (e : Evidence) :
    review check_918c4982f5e0_38 e = .met ↔ fulfilled check_918c4982f5e0_38 e :=
  met_iff check_918c4982f5e0_38 e
example : tests check_918c4982f5e0_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第六条（节选）　市人民政府编制涉及萍水河流域治理与保护等规划，应当征求株洲市人民政府的意见，
征求职责核对
-/
def check_b17670554fed_6 : Rule := ⟨"市人民政府编制涉及萍水河流域治理与保护等规划，", .procedure, "征求", "株洲市人民政府的意见"⟩
theorem rule_b17670554fed_6 (e : Evidence) :
    review check_b17670554fed_6 e = .met ↔ fulfilled check_b17670554fed_6 e :=
  met_iff check_b17670554fed_6 e
example : tests check_b17670554fed_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
