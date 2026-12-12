import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十二条（节选）　市、县（区、市）人民政府应当统筹推进康养旅游发展，
统筹推进职责核对
-/
def check_1e7beb315855_22 : Rule := ⟨"市、县（区、市）人民政府", .combined, "统筹推进", "康养旅游发展"⟩
theorem rule_1e7beb315855_22 (e : Evidence) :
    review check_1e7beb315855_22 e = .met ↔ fulfilled check_1e7beb315855_22 e :=
  met_iff check_1e7beb315855_22 e
example : tests check_1e7beb315855_22 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十四条（节选）　市、县（区、市）人民政府应当统筹区域文化旅游资源，
统筹职责核对
-/
def check_1e7beb315855_24 : Rule := ⟨"市、县（区、市）人民政府", .coordination, "统筹", "区域文化旅游资源"⟩
theorem rule_1e7beb315855_24 (e : Evidence) :
    review check_1e7beb315855_24 e = .met ↔ fulfilled check_1e7beb315855_24 e :=
  met_iff check_1e7beb315855_24 e
example : tests check_1e7beb315855_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十七条（节选）　国家机关、企业事业单位和其他组织应当支持其工作人员、成员参与文明行为促进工作，
支持职责核对
-/
def check_7e072be06668_27 : Rule := ⟨"国家机关、企业事业单位和其他组织", .assistance, "支持", "其工作人员、成员参与文明行为促进工作"⟩
theorem rule_7e072be06668_27 (e : Evidence) :
    review check_7e072be06668_27 e = .met ↔ fulfilled check_7e072be06668_27 e :=
  met_iff check_7e072be06668_27 e
example : tests check_7e072be06668_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市沙棘林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f7500187884414935ba5
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门和乡（镇）人民政府、街道办事处应当加强沙棘林保护的宣传教育工作，
加强工作力度核对
-/
def check_3a5d26d120e7_6 : Rule := ⟨"市、县（区）人民政府及其有关部门和乡（镇）人民政府、街道办事处", .strengthen, "加强", "沙棘林保护的宣传教育工作"⟩
theorem rule_3a5d26d120e7_6 (e : Evidence) :
    review check_3a5d26d120e7_6 e = .met ↔ fulfilled check_3a5d26d120e7_6 e :=
  met_iff check_3a5d26d120e7_6 e
example : tests check_3a5d26d120e7_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c9885e79679d_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c9885e79679d_20 (e : Evidence) :
    review check_c9885e79679d_20 e = .met ↔ fulfilled check_c9885e79679d_20 e :=
  met_iff check_c9885e79679d_20 e
example : tests check_c9885e79679d_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_c9885e79679d_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_c9885e79679d_33 (e : Evidence) :
    review check_c9885e79679d_33 e = .met ↔ fulfilled check_c9885e79679d_33 e :=
  met_iff check_c9885e79679d_33 e
example : tests check_c9885e79679d_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三条（节选）　雅鲁藏布江流域生态保护应当统筹山水林田湖草沙冰一体化治理，
统筹职责核对
-/
def check_c45053ce1cc2_3 : Rule := ⟨"雅鲁藏布江流域生态保护", .coordination, "统筹", "山水林田湖草沙冰一体化治理"⟩
theorem rule_c45053ce1cc2_3 (e : Evidence) :
    review check_c45053ce1cc2_3 e = .met ↔ fulfilled check_c45053ce1cc2_3 e :=
  met_iff check_c45053ce1cc2_3 e
example : tests check_c45053ce1cc2_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第二十八条（节选）　市、县（区、市）人民政府应当组织生态环境、水行政等部门和供水单位，
组织职责核对
-/
def check_aa2f5b14d9e3_28 : Rule := ⟨"市、县（区、市）人民政府", .coordination, "组织", "生态环境、水行政等部门和供水单位"⟩
theorem rule_aa2f5b14d9e3_28 (e : Evidence) :
    review check_aa2f5b14d9e3_28 e = .met ↔ fulfilled check_aa2f5b14d9e3_28 e :=
  met_iff check_aa2f5b14d9e3_28 e
example : tests check_aa2f5b14d9e3_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
