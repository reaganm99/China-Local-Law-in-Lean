import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文节选
第二十五条（节选）　供电、燃气等经营单位应当配合开展出租屋安全管理工作，
配合职责核对
-/
def check_acdd724711be_25 : Rule := ⟨"供电、燃气等经营单位", .assistance, "配合", "开展出租屋安全管理工作"⟩
theorem rule_acdd724711be_25 (e : Evidence) :
    review check_acdd724711be_25 e = .met ↔ fulfilled check_acdd724711be_25 e :=
  met_iff check_acdd724711be_25 e
example : tests check_acdd724711be_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十九条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_3fd52927ae36_29 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_3fd52927ae36_29 (e : Evidence) :
    review check_3fd52927ae36_29 e = .met ↔ fulfilled check_3fd52927ae36_29 e :=
  met_iff check_3fd52927ae36_29 e
example : tests check_3fd52927ae36_29 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第四十七条（节选）　常务委员会会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_3fd52927ae36_47 : Rule := ⟨"常务委员会会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_3fd52927ae36_47 (e : Evidence) :
    review check_3fd52927ae36_47 e = .met ↔ fulfilled check_3fd52927ae36_47 e :=
  met_iff check_3fd52927ae36_47 e
example : tests check_3fd52927ae36_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十八条（节选）　市人民政府文化、旅游主管部门应当统筹本市行政区域内历史文化街区和历史建筑旅游资源，
统筹职责核对
-/
def check_0e2108622560_38 : Rule := ⟨"市人民政府文化、旅游主管部门", .coordination, "统筹", "本市行政区域内历史文化街区和历史建筑旅游资源"⟩
theorem rule_0e2108622560_38 (e : Evidence) :
    review check_0e2108622560_38 e = .met ↔ fulfilled check_0e2108622560_38 e :=
  met_iff check_0e2108622560_38 e
example : tests check_0e2108622560_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十七条（节选）　县级以上精神文明建设办公室应当统筹推进文明行为城乡共建工作。
统筹推进职责核对
-/
def check_a3288ac936e8_37 : Rule := ⟨"县级以上精神文明建设办公室", .combined, "统筹推进", "文明行为城乡共建工作"⟩
theorem rule_a3288ac936e8_37 (e : Evidence) :
    review check_a3288ac936e8_37 e = .met ↔ fulfilled check_a3288ac936e8_37 e :=
  met_iff check_a3288ac936e8_37 e
example : tests check_a3288ac936e8_37 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织气象主管机构和有关部门定期开展气象灾害普查，
组织职责核对
-/
def check_253c90111840_11 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "气象主管机构和有关部门定期开展气象灾害普查"⟩
theorem rule_253c90111840_11 (e : Evidence) :
    review check_253c90111840_11 e = .met ↔ fulfilled check_253c90111840_11 e :=
  met_iff check_253c90111840_11 e
example : tests check_253c90111840_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
