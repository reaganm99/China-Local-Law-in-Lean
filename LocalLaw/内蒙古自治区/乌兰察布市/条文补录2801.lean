import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第二十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0250b44c6cf1_21 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0250b44c6cf1_21 (e : Evidence) :
    review check_0250b44c6cf1_21 e = .met ↔ fulfilled check_0250b44c6cf1_21 e :=
  met_iff check_0250b44c6cf1_21 e
example : tests check_0250b44c6cf1_21 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0250b44c6cf1_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0250b44c6cf1_33 (e : Evidence) :
    review check_0250b44c6cf1_33 e = .met ↔ fulfilled check_0250b44c6cf1_33 e :=
  met_iff check_0250b44c6cf1_33 e
example : tests check_0250b44c6cf1_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5
原文节选
第八条（节选）　市、旗县级人民政府工业和信息化、市场监督、农牧等主管部门，应当加强对地膜生产、销售、使用等各个环节的台账登记监督管理。
加强工作力度核对
-/
def check_011a6b502191_8 : Rule := ⟨"市、旗县级人民政府工业和信息化、市场监督、农牧等主管部门，", .strengthen, "加强", "对地膜生产、销售、使用等各个环节的台账登记监督管理"⟩
theorem rule_011a6b502191_8 (e : Evidence) :
    review check_011a6b502191_8 e = .met ↔ fulfilled check_011a6b502191_8 e :=
  met_iff check_011a6b502191_8 e
example : tests check_011a6b502191_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第十七条（节选）　新建、改建、扩建的建设工程项目用地范围内有园林植物的，建设单位在办理建设工程规划许可证前，应当征求城市园林绿化主管部门处置、保护意见。
征求职责核对
-/
def check_3b4c1bf9b062_17 : Rule := ⟨"新建、改建、扩建的建设工程项目用地范围内有园林植物的，建设单位在办理建设工程规划许可证前，", .procedure, "征求", "城市园林绿化主管部门处置、保护意见"⟩
theorem rule_3b4c1bf9b062_17 (e : Evidence) :
    review check_3b4c1bf9b062_17 e = .met ↔ fulfilled check_3b4c1bf9b062_17 e :=
  met_iff check_3b4c1bf9b062_17 e
example : tests check_3b4c1bf9b062_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第五条（节选）　苏木乡镇人民政府、街道办事处应当配合上级人民政府及其有关部门做好本辖区内粉尘污染防治工作。
配合职责核对
-/
def check_0caaa235db99_5 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .assistance, "配合", "上级人民政府及其有关部门做好本辖区内粉尘污染防治工作"⟩
theorem rule_0caaa235db99_5 (e : Evidence) :
    review check_0caaa235db99_5 e = .met ↔ fulfilled check_0caaa235db99_5 e :=
  met_iff check_0caaa235db99_5 e
example : tests check_0caaa235db99_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第四条（节选）　市、旗县级见义勇为工作主管部门应当统筹做好本行政区域内见义勇为人员的奖励和权益保障工作。
统筹职责核对
-/
def check_9905b1f4c055_4 : Rule := ⟨"市、旗县级见义勇为工作主管部门", .coordination, "统筹", "做好本行政区域内见义勇为人员的奖励和权益保障工作"⟩
theorem rule_9905b1f4c055_4 (e : Evidence) :
    review check_9905b1f4c055_4 e = .met ↔ fulfilled check_9905b1f4c055_4 e :=
  met_iff check_9905b1f4c055_4 e
example : tests check_9905b1f4c055_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第九条（节选）　市人民政府以及察右中旗、察右后旗、卓资县人民政府应当加大辉腾锡勒草原保护设施建设，
加强工作力度核对
-/
def check_7453f5508b8e_9 : Rule := ⟨"市人民政府以及察右中旗、察右后旗、卓资县人民政府", .strengthen, "加大", "辉腾锡勒草原保护设施建设"⟩
theorem rule_7453f5508b8e_9 (e : Evidence) :
    review check_7453f5508b8e_9 e = .met ↔ fulfilled check_7453f5508b8e_9 e :=
  met_iff check_7453f5508b8e_9 e
example : tests check_7453f5508b8e_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
