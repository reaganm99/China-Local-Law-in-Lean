import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十六条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_6a796ffe9ec2_16 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_6a796ffe9ec2_16 (e : Evidence) :
    review check_6a796ffe9ec2_16 e = .met ↔ fulfilled check_6a796ffe9ec2_16 e :=
  met_iff check_6a796ffe9ec2_16 e
example : tests check_6a796ffe9ec2_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第三十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6a796ffe9ec2_30 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6a796ffe9ec2_30 (e : Evidence) :
    review check_6a796ffe9ec2_30 e = .met ↔ fulfilled check_6a796ffe9ec2_30 e :=
  met_iff check_6a796ffe9ec2_30 e
example : tests check_6a796ffe9ec2_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第五条（节选）　市、县（区）人民政府应当加大涉及基地保护的法律、法规、规章和政策措施的宣传力度，
加强工作力度核对
-/
def check_93b4615cd526_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "涉及基地保护的法律、法规、规章和政策措施的宣传力度"⟩
theorem rule_93b4615cd526_5 (e : Evidence) :
    review check_93b4615cd526_5 e = .met ↔ fulfilled check_93b4615cd526_5 e :=
  met_iff check_93b4615cd526_5 e
example : tests check_93b4615cd526_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
