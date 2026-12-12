import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa6f03e0910b_17 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa6f03e0910b_17 (e : Evidence) :
    review check_fa6f03e0910b_17 e = .met ↔ fulfilled check_fa6f03e0910b_17 e :=
  met_iff check_fa6f03e0910b_17 e
example : tests check_fa6f03e0910b_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十三条（节选）　提案人、有关委员会应当派人听取审议意见，
派员职责核对
-/
def check_fa6f03e0910b_33 : Rule := ⟨"提案人、有关委员会", .delegation, "派人", "听取审议意见"⟩
theorem rule_fa6f03e0910b_33 (e : Evidence) :
    review check_fa6f03e0910b_33 e = .met ↔ fulfilled check_fa6f03e0910b_33 e :=
  met_iff check_fa6f03e0910b_33 e
example : tests check_fa6f03e0910b_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第八条（节选）　南汀河流域村（居）民委员会应当协助各级人民政府及有关部门做好辖区内南汀河保护管理工作。
协助职责核对
-/
def check_48c4a5102875_8 : Rule := ⟨"南汀河流域村（居）民委员会", .assistance, "协助", "各级人民政府及有关部门做好辖区内南汀河保护管理工作"⟩
theorem rule_48c4a5102875_8 (e : Evidence) :
    review check_48c4a5102875_8 e = .met ↔ fulfilled check_48c4a5102875_8 e :=
  met_iff check_48c4a5102875_8 e
example : tests check_48c4a5102875_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第九条（节选）　市、县（区）人民政府及其有关行政主管部门，乡（镇）人民政府、街道办事处、农场管理委员会应当加强城乡保洁队伍建设和管理，
加强工作力度核对
-/
def check_8ddda9670c42_9 : Rule := ⟨"市、县（区）人民政府及其有关行政主管部门，乡（镇）人民政府、街道办事处、农场管理委员会", .strengthen, "加强", "城乡保洁队伍建设和管理"⟩
theorem rule_8ddda9670c42_9 (e : Evidence) :
    review check_8ddda9670c42_9 e = .met ↔ fulfilled check_8ddda9670c42_9 e :=
  met_iff check_8ddda9670c42_9 e
example : tests check_8ddda9670c42_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文节选
第十一条（节选）　市、县（区）人民政府及其水行政主管部门应当统筹协调好州（市）、县（区）边界河道采砂管辖争议。
统筹协调职责核对
-/
def check_6d735a5fd9fc_11 : Rule := ⟨"市、县（区）人民政府及其水行政主管部门", .coordination, "统筹协调", "好州（市）、县（区）边界河道采砂管辖争议"⟩
theorem rule_6d735a5fd9fc_11 (e : Evidence) :
    review check_6d735a5fd9fc_11 e = .met ↔ fulfilled check_6d735a5fd9fc_11 e :=
  met_iff check_6d735a5fd9fc_11 e
example : tests check_6d735a5fd9fc_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第十五条（节选）　县、镇人民政府应当鼓励企业、事业单位、社会团体和个人参与古镇的保护利用。
鼓励职责核对
-/
def check_eee20221e20c_15 : Rule := ⟨"县、镇人民政府", .promotion, "鼓励", "企业、事业单位、社会团体和个人参与古镇的保护利用"⟩
theorem rule_eee20221e20c_15 (e : Evidence) :
    review check_eee20221e20c_15 e = .met ↔ fulfilled check_eee20221e20c_15 e :=
  met_iff check_eee20221e20c_15 e
example : tests check_eee20221e20c_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
