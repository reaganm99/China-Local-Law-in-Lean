import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十三条（节选）　起草法规草案，应当听取各方面意见，
听取职责核对
-/
def check_ccda66aa0b63_13 : Rule := ⟨"起草法规草案，", .procedure, "听取", "各方面意见"⟩
theorem rule_ccda66aa0b63_13 (e : Evidence) :
    review check_ccda66aa0b63_13 e = .met ↔ fulfilled check_ccda66aa0b63_13 e :=
  met_iff check_ccda66aa0b63_13 e
example : tests check_ccda66aa0b63_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ccda66aa0b63_20 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ccda66aa0b63_20 (e : Evidence) :
    review check_ccda66aa0b63_20 e = .met ↔ fulfilled check_ccda66aa0b63_20 e :=
  met_iff check_ccda66aa0b63_20 e
example : tests check_ccda66aa0b63_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十四条（节选）　市人民代表大会常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_ccda66aa0b63_34 : Rule := ⟨"市人民代表大会常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ccda66aa0b63_34 (e : Evidence) :
    review check_ccda66aa0b63_34 e = .met ↔ fulfilled check_ccda66aa0b63_34 e :=
  met_iff check_ccda66aa0b63_34 e
example : tests check_ccda66aa0b63_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第十一条（节选）　市、县（区）人民政府住房和城乡建设主管部门和乡（镇）人民政府应当组织专业技术人员，
组织职责核对
-/
def check_f78c0f63a0fc_11 : Rule := ⟨"市、县（区）人民政府住房和城乡建设主管部门和乡（镇）人民政府", .coordination, "组织", "专业技术人员"⟩
theorem rule_f78c0f63a0fc_11 (e : Evidence) :
    review check_f78c0f63a0fc_11 e = .met ↔ fulfilled check_f78c0f63a0fc_11 e :=
  met_iff check_f78c0f63a0fc_11 e
example : tests check_f78c0f63a0fc_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第七条（节选）　市、县（区）人民政府应当推进机动车停放服务、管理和执法的智能化、信息化建设，
推进职责核对
-/
def check_75c11ec3df8f_7 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "机动车停放服务、管理和执法的智能化、信息化建设"⟩
theorem rule_75c11ec3df8f_7 (e : Evidence) :
    review check_75c11ec3df8f_7 e = .met ↔ fulfilled check_75c11ec3df8f_7 e :=
  met_iff check_75c11ec3df8f_7 e
example : tests check_75c11ec3df8f_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
