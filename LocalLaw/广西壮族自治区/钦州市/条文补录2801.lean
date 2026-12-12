import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十条（节选）　历史建筑有损毁危险，保护责任人不按照要求维护修缮的，市住房和城乡建设主管部门应当督促保护责任人履行维护修缮义务。
督促职责核对
-/
def check_c2d1111a3d47_20 : Rule := ⟨"历史建筑有损毁危险，保护责任人不按照要求维护修缮的，市住房和城乡建设主管部门", .procedure, "督促", "保护责任人履行维护修缮义务"⟩
theorem rule_c2d1111a3d47_20 (e : Evidence) :
    review check_c2d1111a3d47_20 e = .met ↔ fulfilled check_c2d1111a3d47_20 e :=
  met_iff check_c2d1111a3d47_20 e
example : tests check_c2d1111a3d47_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_43791976b6d3_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_43791976b6d3_25 (e : Evidence) :
    review check_43791976b6d3_25 e = .met ↔ fulfilled check_43791976b6d3_25 e :=
  met_iff check_43791976b6d3_25 e
example : tests check_43791976b6d3_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十二条（节选）　常务委员会分组审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_43791976b6d3_42 : Rule := ⟨"常务委员会分组审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_43791976b6d3_42 (e : Evidence) :
    review check_43791976b6d3_42 e = .met ↔ fulfilled check_43791976b6d3_42 e :=
  met_iff check_43791976b6d3_42 e
example : tests check_43791976b6d3_42 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十二条（节选）　青年水闸东西干渠保护范围内的滨水绿道、步道等慢行交通设计、建设和改造应当统筹协调周边建筑和景点，
统筹协调职责核对
-/
def check_47ceeebc13d5_22 : Rule := ⟨"青年水闸东西干渠保护范围内的滨水绿道、步道等慢行交通设计、建设和改造", .coordination, "统筹协调", "周边建筑和景点"⟩
theorem rule_47ceeebc13d5_22 (e : Evidence) :
    review check_47ceeebc13d5_22 e = .met ↔ fulfilled check_47ceeebc13d5_22 e :=
  met_iff check_47ceeebc13d5_22 e
example : tests check_47ceeebc13d5_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
