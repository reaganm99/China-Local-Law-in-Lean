import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十二条（节选）　与道路工程同步建设的地下管线工程，道路建设单位应当统筹城市道路和地下管线工程建设，
统筹职责核对
-/
def check_aff1c7d77bbf_22 : Rule := ⟨"与道路工程同步建设的地下管线工程，道路建设单位", .coordination, "统筹", "城市道路和地下管线工程建设"⟩
theorem rule_aff1c7d77bbf_22 (e : Evidence) :
    review check_aff1c7d77bbf_22 e = .met ↔ fulfilled check_aff1c7d77bbf_22 e :=
  met_iff check_aff1c7d77bbf_22 e
example : tests check_aff1c7d77bbf_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十一条（节选）　列入年度立法计划的立法项目，有关的专门委员会、常务委员会有关工作机构应当组织做好立法调研活动。
组织职责核对
-/
def check_89df44f09412_21 : Rule := ⟨"列入年度立法计划的立法项目，有关的专门委员会、常务委员会有关工作机构", .coordination, "组织", "做好立法调研活动"⟩
theorem rule_89df44f09412_21 (e : Evidence) :
    review check_89df44f09412_21 e = .met ↔ fulfilled check_89df44f09412_21 e :=
  met_iff check_89df44f09412_21 e
example : tests check_89df44f09412_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_89df44f09412_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_89df44f09412_25 (e : Evidence) :
    review check_89df44f09412_25 e = .met ↔ fulfilled check_89df44f09412_25 e :=
  met_iff check_89df44f09412_25 e
example : tests check_89df44f09412_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
