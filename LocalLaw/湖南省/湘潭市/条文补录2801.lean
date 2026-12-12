import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十条（节选）　各代表团审议地方性法规案时，提案人应当派员听取意见，
派员职责核对
-/
def check_465b776b4f52_10 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派员", "听取意见"⟩
theorem rule_465b776b4f52_10 (e : Evidence) :
    review check_465b776b4f52_10 e = .met ↔ fulfilled check_465b776b4f52_10 e :=
  met_iff check_465b776b4f52_10 e
example : tests check_465b776b4f52_10 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十三条（节选）　常务委员会审议地方性法规案时，提案人应当派员听取意见，
派员职责核对
-/
def check_465b776b4f52_23 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派员", "听取意见"⟩
theorem rule_465b776b4f52_23 (e : Evidence) :
    review check_465b776b4f52_23 e = .met ↔ fulfilled check_465b776b4f52_23 e :=
  met_iff check_465b776b4f52_23 e
example : tests check_465b776b4f52_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第九条（节选）　各级人民政府及有关部门应当统筹规划配置居家养老服务设施和网点；
统筹职责核对
-/
def check_1dd55f92e894_9 : Rule := ⟨"各级人民政府及有关部门", .coordination, "统筹", "规划配置居家养老服务设施和网点"⟩
theorem rule_1dd55f92e894_9 (e : Evidence) :
    review check_1dd55f92e894_9 e = .met ↔ fulfilled check_1dd55f92e894_9 e :=
  met_iff check_1dd55f92e894_9 e
example : tests check_1dd55f92e894_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第八条（节选）　市、县（市、区）自然资源、住房城乡建设、农业农村主管部门和乡（镇）人民政府，应当加强村庄规划及建设项目的资料、档案管理，
加强工作力度核对
-/
def check_ff5879871bbb_8 : Rule := ⟨"市、县（市、区）自然资源、住房城乡建设、农业农村主管部门和乡（镇）人民政府，", .strengthen, "加强", "村庄规划及建设项目的资料、档案管理"⟩
theorem rule_ff5879871bbb_8 (e : Evidence) :
    review check_ff5879871bbb_8 e = .met ↔ fulfilled check_ff5879871bbb_8 e :=
  met_iff check_ff5879871bbb_8 e
example : tests check_ff5879871bbb_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十三条（节选）　灌区工程管理和保护范围内，新建、改（重）建、扩建各类建设项目的，水行政等有关主管部门在审批前应当征求韶灌局意见。
征求职责核对
-/
def check_21aae30947d7_13 : Rule := ⟨"灌区工程管理和保护范围内，新建、改（重）建、扩建各类建设项目的，水行政等有关主管部门在审批前", .procedure, "征求", "韶灌局意见"⟩
theorem rule_21aae30947d7_13 (e : Evidence) :
    review check_21aae30947d7_13 e = .met ↔ fulfilled check_21aae30947d7_13 e :=
  met_iff check_21aae30947d7_13 e
example : tests check_21aae30947d7_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十五条（节选）　韶灌局应当组织编制韶山灌区续建配套与现代化改造实施方案，
组织职责核对
-/
def check_21aae30947d7_15 : Rule := ⟨"韶灌局", .coordination, "组织", "编制韶山灌区续建配套与现代化改造实施方案"⟩
theorem rule_21aae30947d7_15 (e : Evidence) :
    review check_21aae30947d7_15 e = .met ↔ fulfilled check_21aae30947d7_15 e :=
  met_iff check_21aae30947d7_15 e
example : tests check_21aae30947d7_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
