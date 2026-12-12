import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十六条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6afa2c987780_36 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6afa2c987780_36 (e : Evidence) :
    review check_6afa2c987780_36 e = .met ↔ fulfilled check_6afa2c987780_36 e :=
  met_iff check_6afa2c987780_36 e
example : tests check_6afa2c987780_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十三条（节选）　常务委员会审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6afa2c987780_53 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6afa2c987780_53 (e : Evidence) :
    review check_6afa2c987780_53 e = .met ↔ fulfilled check_6afa2c987780_53 e :=
  met_iff check_6afa2c987780_53 e
example : tests check_6afa2c987780_53 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十二条（节选）　新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案应当征求城市供水行政主管部门、水务行政主管部门、卫生健康行政主管部门及供水单位意见。
征求职责核对
-/
def check_d8e0969f6ada_12 : Rule := ⟨"新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案", .procedure, "征求", "城市供水行政主管部门、水务行政主管部门、卫生健康行政主管部门及供水单位意见"⟩
theorem rule_d8e0969f6ada_12 (e : Evidence) :
    review check_d8e0969f6ada_12 e = .met ↔ fulfilled check_d8e0969f6ada_12 e :=
  met_iff check_d8e0969f6ada_12 e
example : tests check_d8e0969f6ada_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第六条（节选）　市、县（市）人民政府及其有关部门、乡（镇）人民政府和街道办事处应当加强水污染防治有关法律、法规的宣传教育，
加强工作力度核对
-/
def check_3807ba8aef1f_6 : Rule := ⟨"市、县（市）人民政府及其有关部门、乡（镇）人民政府和街道办事处", .strengthen, "加强", "水污染防治有关法律、法规的宣传教育"⟩
theorem rule_3807ba8aef1f_6 (e : Evidence) :
    review check_3807ba8aef1f_6 e = .met ↔ fulfilled check_3807ba8aef1f_6 e :=
  met_iff check_3807ba8aef1f_6 e
example : tests check_3807ba8aef1f_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第十八条（节选）　多个单位和个人共用入安肇新河排污口的责任主体，应当加强入河排污口监测，
加强工作力度核对
-/
def check_3807ba8aef1f_18 : Rule := ⟨"多个单位和个人共用入安肇新河排污口的责任主体，", .strengthen, "加强", "入河排污口监测"⟩
theorem rule_3807ba8aef1f_18 (e : Evidence) :
    review check_3807ba8aef1f_18 e = .met ↔ fulfilled check_3807ba8aef1f_18 e :=
  met_iff check_3807ba8aef1f_18 e
example : tests check_3807ba8aef1f_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十八条（节选）　县（市、区）生态环境主管部门应当会同水行政主管部门、农业农村主管部门加强对农田灌溉用水的水质监测。
会同职责核对
-/
def check_eb61a839c594_18 : Rule := ⟨"县（市、区）生态环境主管部门", .coordination, "会同", "水行政主管部门、农业农村主管部门加强对农田灌溉用水的水质监测"⟩
theorem rule_eb61a839c594_18 (e : Evidence) :
    review check_eb61a839c594_18 e = .met ↔ fulfilled check_eb61a839c594_18 e :=
  met_iff check_eb61a839c594_18 e
example : tests check_eb61a839c594_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第三条（节选）　规模以下畜禽养殖污染防治应当强化政府主导，
加强工作力度核对
-/
def check_7b4c070c6a9b_3 : Rule := ⟨"规模以下畜禽养殖污染防治", .strengthen, "强化", "政府主导"⟩
theorem rule_7b4c070c6a9b_3 (e : Evidence) :
    review check_7b4c070c6a9b_3 e = .met ↔ fulfilled check_7b4c070c6a9b_3 e :=
  met_iff check_7b4c070c6a9b_3 e
example : tests check_7b4c070c6a9b_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
