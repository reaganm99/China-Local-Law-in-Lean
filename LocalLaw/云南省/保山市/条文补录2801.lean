import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6ff3f224b483_17 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6ff3f224b483_17 (e : Evidence) :
    review check_6ff3f224b483_17 e = .met ↔ fulfilled check_6ff3f224b483_17 e :=
  met_iff check_6ff3f224b483_17 e
example : tests check_6ff3f224b483_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
原文节选
第三十条（节选）　提案人、有关委员会应当派人听取审议意见。
派员职责核对
-/
def check_6ff3f224b483_30 : Rule := ⟨"提案人、有关委员会", .delegation, "派人", "听取审议意见"⟩
theorem rule_6ff3f224b483_30 (e : Evidence) :
    review check_6ff3f224b483_30 e = .met ↔ fulfilled check_6ff3f224b483_30 e :=
  met_iff check_6ff3f224b483_30 e
example : tests check_6ff3f224b483_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十六条（节选）　市、县（市、区）人民政府应当推进家庭适老化改造工作，
推进职责核对
-/
def check_a71f237d9f2d_16 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "家庭适老化改造工作"⟩
theorem rule_a71f237d9f2d_16 (e : Evidence) :
    review check_a71f237d9f2d_16 e = .met ↔ fulfilled check_a71f237d9f2d_16 e :=
  met_iff check_a71f237d9f2d_16 e
example : tests check_a71f237d9f2d_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十六条（节选）　养老机构所在地民政部门应当督促养老机构落实安置方案，
督促职责核对
-/
def check_a71f237d9f2d_26 : Rule := ⟨"养老机构所在地民政部门", .procedure, "督促", "养老机构落实安置方案"⟩
theorem rule_a71f237d9f2d_26 (e : Evidence) :
    review check_a71f237d9f2d_26 e = .met ↔ fulfilled check_a71f237d9f2d_26 e :=
  met_iff check_a71f237d9f2d_26 e
example : tests check_a71f237d9f2d_26 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第十二条（节选）　水行政主管部门应当会同自然资源和规划、生态环境、住房城乡建设、交通运输、文化和旅游、卫生健康、林草等部门进行科学论证，
会同职责核对
-/
def check_98ccfe2faed2_12 : Rule := ⟨"水行政主管部门", .coordination, "会同", "自然资源和规划、生态环境、住房城乡建设、交通运输、文化和旅游、卫生健康、林草等部门进行科学论证"⟩
theorem rule_98ccfe2faed2_12 (e : Evidence) :
    review check_98ccfe2faed2_12 e = .met ↔ fulfilled check_98ccfe2faed2_12 e :=
  met_iff check_98ccfe2faed2_12 e
example : tests check_98ccfe2faed2_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
