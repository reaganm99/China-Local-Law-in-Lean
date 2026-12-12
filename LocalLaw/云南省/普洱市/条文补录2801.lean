import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第二十二条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d7c735d0cee7_22 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d7c735d0cee7_22 (e : Evidence) :
    review check_d7c735d0cee7_22 e = .met ↔ fulfilled check_d7c735d0cee7_22 e :=
  met_iff check_d7c735d0cee7_22 e
example : tests check_d7c735d0cee7_22 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十二条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_d7c735d0cee7_32 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_d7c735d0cee7_32 (e : Evidence) :
    review check_d7c735d0cee7_32 e = .met ↔ fulfilled check_d7c735d0cee7_32 e :=
  met_iff check_d7c735d0cee7_32 e
example : tests check_d7c735d0cee7_32 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十三条（节选）　列入常务委员会会议议程的地方性法规案，有关委员会应当听取各方面的意见。
听取职责核对
-/
def check_d7c735d0cee7_33 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，有关委员会", .procedure, "听取", "各方面的意见"⟩
theorem rule_d7c735d0cee7_33 (e : Evidence) :
    review check_d7c735d0cee7_33 e = .met ↔ fulfilled check_d7c735d0cee7_33 e :=
  met_iff check_d7c735d0cee7_33 e
example : tests check_d7c735d0cee7_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第二十二条（节选）　养老服务机构所在地民政部门应当督促养老服务机构实施安置方案，
督促职责核对
-/
def check_0e62bd00764a_22 : Rule := ⟨"养老服务机构所在地民政部门", .procedure, "督促", "养老服务机构实施安置方案"⟩
theorem rule_0e62bd00764a_22 (e : Evidence) :
    review check_0e62bd00764a_22 e = .met ↔ fulfilled check_0e62bd00764a_22 e :=
  met_iff check_0e62bd00764a_22 e
example : tests check_0e62bd00764a_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第十九条（节选）　利用古茶树资源开发旅游景区、景点，确定旅游线路，旅游行政部门应当组织专家进行科学论证，
组织职责核对
-/
def check_c20b556d0919_19 : Rule := ⟨"利用古茶树资源开发旅游景区、景点，确定旅游线路，旅游行政部门", .coordination, "组织", "专家进行科学论证"⟩
theorem rule_c20b556d0919_19 (e : Evidence) :
    review check_c20b556d0919_19 e = .met ↔ fulfilled check_c20b556d0919_19 e :=
  met_iff check_c20b556d0919_19 e
example : tests check_c20b556d0919_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第十三条（节选）　市、区人民政府及其自然资源和规划、住房城乡建设行政主管部门应当统筹规划建设、整治改造思茅城区河道管理和保护范围内城镇污水集中处理设施及其配套管网，
统筹职责核对
-/
def check_c0f3b68a7826_13 : Rule := ⟨"市、区人民政府及其自然资源和规划、住房城乡建设行政主管部门", .coordination, "统筹", "规划建设、整治改造思茅城区河道管理和保护范围内城镇污水集中处理设施及其配套管网"⟩
theorem rule_c0f3b68a7826_13 (e : Evidence) :
    review check_c0f3b68a7826_13 e = .met ↔ fulfilled check_c0f3b68a7826_13 e :=
  met_iff check_c0f3b68a7826_13 e
example : tests check_c0f3b68a7826_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第六条（节选）　市、县（区）人民政府应当鼓励河砂替代品的研发、推广和使用。
鼓励职责核对
-/
def check_4f12ed2a15e7_6 : Rule := ⟨"市、县（区）人民政府", .promotion, "鼓励", "河砂替代品的研发、推广和使用"⟩
theorem rule_4f12ed2a15e7_6 (e : Evidence) :
    review check_4f12ed2a15e7_6 e = .met ↔ fulfilled check_4f12ed2a15e7_6 e :=
  met_iff check_4f12ed2a15e7_6 e
example : tests check_4f12ed2a15e7_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
