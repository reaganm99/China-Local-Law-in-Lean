import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十二条（节选）　政务服务和数据管理部门应当会同市场监督管理等有关部门在符合条件的行业，
会同职责核对
-/
def check_04431e27f7f3_12 : Rule := ⟨"政务服务和数据管理部门", .coordination, "会同", "市场监督管理等有关部门在符合条件的行业"⟩
theorem rule_04431e27f7f3_12 (e : Evidence) :
    review check_04431e27f7f3_12 e = .met ↔ fulfilled check_04431e27f7f3_12 e :=
  met_iff check_04431e27f7f3_12 e
example : tests check_04431e27f7f3_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十六条（节选）　市、县（市、区）人民政府及其人力资源社会保障部门、教育行政部门应当推动学校与企业共同研究制定人才培养方案，
推动职责核对
-/
def check_04431e27f7f3_16 : Rule := ⟨"市、县（市、区）人民政府及其人力资源社会保障部门、教育行政部门", .promotion, "推动", "学校与企业共同研究制定人才培养方案"⟩
theorem rule_04431e27f7f3_16 (e : Evidence) :
    review check_04431e27f7f3_16 e = .met ↔ fulfilled check_04431e27f7f3_16 e :=
  met_iff check_04431e27f7f3_16 e
example : tests check_04431e27f7f3_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第二十七条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_39c4f781ddd1_27 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_39c4f781ddd1_27 (e : Evidence) :
    review check_39c4f781ddd1_27 e = .met ↔ fulfilled check_39c4f781ddd1_27 e :=
  met_iff check_39c4f781ddd1_27 e
example : tests check_39c4f781ddd1_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十七条（节选）　常务委员会分组会议审议地方性法规案，提案人应当派人到会听取意见，
派员职责核对
-/
def check_39c4f781ddd1_47 : Rule := ⟨"常务委员会分组会议审议地方性法规案，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_39c4f781ddd1_47 (e : Evidence) :
    review check_39c4f781ddd1_47 e = .met ↔ fulfilled check_39c4f781ddd1_47 e :=
  met_iff check_39c4f781ddd1_47 e
example : tests check_39c4f781ddd1_47 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十七条（节选）　市人民代表大会常务委员会应当推动基层立法联系点与人大代表联络站融合发展，
推动职责核对
-/
def check_39c4f781ddd1_57 : Rule := ⟨"市人民代表大会常务委员会", .promotion, "推动", "基层立法联系点与人大代表联络站融合发展"⟩
theorem rule_39c4f781ddd1_57 (e : Evidence) :
    review check_39c4f781ddd1_57 e = .met ↔ fulfilled check_39c4f781ddd1_57 e :=
  met_iff check_39c4f781ddd1_57 e
example : tests check_39c4f781ddd1_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第四条（节选）　村（居）民委员会应当协助做好本辖区内水产养殖尾水污染防治工作，
协助职责核对
-/
def check_9c88f3b46281_4 : Rule := ⟨"村（居）民委员会", .assistance, "协助", "做好本辖区内水产养殖尾水污染防治工作"⟩
theorem rule_9c88f3b46281_4 (e : Evidence) :
    review check_9c88f3b46281_4 e = .met ↔ fulfilled check_9c88f3b46281_4 e :=
  met_iff check_9c88f3b46281_4 e
example : tests check_9c88f3b46281_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第三条（节选）　畜禽养殖污染防治应当统筹考虑生态环境保护与畜禽养殖业发展的需要，
统筹职责核对
-/
def check_7819ce498627_3 : Rule := ⟨"畜禽养殖污染防治", .coordination, "统筹", "考虑生态环境保护与畜禽养殖业发展的需要"⟩
theorem rule_7819ce498627_3 (e : Evidence) :
    review check_7819ce498627_3 e = .met ↔ fulfilled check_7819ce498627_3 e :=
  met_iff check_7819ce498627_3 e
example : tests check_7819ce498627_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
