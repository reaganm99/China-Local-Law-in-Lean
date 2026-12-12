import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第十四条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75f8636c416e_14 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75f8636c416e_14 (e : Evidence) :
    review check_75f8636c416e_14 e = .met ↔ fulfilled check_75f8636c416e_14 e :=
  met_iff check_75f8636c416e_14 e
example : tests check_75f8636c416e_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十六条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_75f8636c416e_26 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_75f8636c416e_26 (e : Evidence) :
    review check_75f8636c416e_26 e = .met ↔ fulfilled check_75f8636c416e_26 e :=
  met_iff check_75f8636c416e_26 e
example : tests check_75f8636c416e_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第三条（节选）　魏长城所在地镇人民政府、街道办事处应当配合上级人民政府及有关部门做好魏长城保护相关工作。
配合职责核对
-/
def check_81a53972a5c9_3 : Rule := ⟨"魏长城所在地镇人民政府、街道办事处", .assistance, "配合", "上级人民政府及有关部门做好魏长城保护相关工作"⟩
theorem rule_81a53972a5c9_3 (e : Evidence) :
    review check_81a53972a5c9_3 e = .met ↔ fulfilled check_81a53972a5c9_3 e :=
  met_iff check_81a53972a5c9_3 e
example : tests check_81a53972a5c9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十七条（节选）　市、宜君县人民政府文物主管部门应当推进魏长城资源信息化管理，
推进职责核对
-/
def check_81a53972a5c9_17 : Rule := ⟨"市、宜君县人民政府文物主管部门", .promotion, "推进", "魏长城资源信息化管理"⟩
theorem rule_81a53972a5c9_17 (e : Evidence) :
    review check_81a53972a5c9_17 e = .met ↔ fulfilled check_81a53972a5c9_17 e :=
  met_iff check_81a53972a5c9_17 e
example : tests check_81a53972a5c9_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
