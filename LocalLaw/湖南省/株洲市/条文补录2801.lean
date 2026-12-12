import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第十二条（节选）　各代表团审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_ed2baa808c77_12 : Rule := ⟨"各代表团审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_ed2baa808c77_12 (e : Evidence) :
    review check_ed2baa808c77_12 e = .met ↔ fulfilled check_ed2baa808c77_12 e :=
  met_iff check_ed2baa808c77_12 e
example : tests check_ed2baa808c77_12 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第二十三条（节选）　常务委员会审议地方性法规案时，提案人应当派人到会听取审议意见，
派员职责核对
-/
def check_ed2baa808c77_23 : Rule := ⟨"常务委员会审议地方性法规案时，提案人", .delegation, "派人", "到会听取审议意见"⟩
theorem rule_ed2baa808c77_23 (e : Evidence) :
    review check_ed2baa808c77_23 e = .met ↔ fulfilled check_ed2baa808c77_23 e :=
  met_iff check_ed2baa808c77_23 e
example : tests check_ed2baa808c77_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第五条（节选）　村民委员会、村民小组应当协助乡（镇）人民政府做好村庄规划建设管理工作，
协助职责核对
-/
def check_ae0edef0af31_5 : Rule := ⟨"村民委员会、村民小组", .assistance, "协助", "乡（镇）人民政府做好村庄规划建设管理工作"⟩
theorem rule_ae0edef0af31_5 (e : Evidence) :
    review check_ae0edef0af31_5 e = .met ↔ fulfilled check_ae0edef0af31_5 e :=
  met_iff check_ae0edef0af31_5 e
example : tests check_ae0edef0af31_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第五条（节选）　市人民政府在编制涉及大气污染防治的规划时应当征求萍乡市人民政府的意见，
征求职责核对
-/
def check_df2181ab4a52_5 : Rule := ⟨"市人民政府在编制涉及大气污染防治的规划时", .procedure, "征求", "萍乡市人民政府的意见"⟩
theorem rule_df2181ab4a52_5 (e : Evidence) :
    review check_df2181ab4a52_5 e = .met ↔ fulfilled check_df2181ab4a52_5 e :=
  met_iff check_df2181ab4a52_5 e
example : tests check_df2181ab4a52_5 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第六条（节选）　生态环境主管部门和其他有关部门应当加强大气污染防治的信息化建设，
加强工作力度核对
-/
def check_df2181ab4a52_6 : Rule := ⟨"生态环境主管部门和其他有关部门", .strengthen, "加强", "大气污染防治的信息化建设"⟩
theorem rule_df2181ab4a52_6 (e : Evidence) :
    review check_df2181ab4a52_6 e = .met ↔ fulfilled check_df2181ab4a52_6 e :=
  met_iff check_df2181ab4a52_6 e
example : tests check_df2181ab4a52_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第九条（节选）　市、县（市、区）人民政府及其文物行政主管部门应当加强工业遗产保护宣传教育，
加强工作力度核对
-/
def check_3914d4ff0e53_9 : Rule := ⟨"市、县（市、区）人民政府及其文物行政主管部门", .strengthen, "加强", "工业遗产保护宣传教育"⟩
theorem rule_3914d4ff0e53_9 (e : Evidence) :
    review check_3914d4ff0e53_9 e = .met ↔ fulfilled check_3914d4ff0e53_9 e :=
  met_iff check_3914d4ff0e53_9 e
example : tests check_3914d4ff0e53_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第二十六条（节选）　对可移动物质工业遗产，市、县（市、区）人民政府文物行政主管部门应当指导工业遗产保护责任人做好分类、登记、修复、保管和鉴定等工作。
指导职责核对
-/
def check_3914d4ff0e53_26 : Rule := ⟨"对可移动物质工业遗产，市、县（市、区）人民政府文物行政主管部门", .assistance, "指导", "工业遗产保护责任人做好分类、登记、修复、保管和鉴定等工作"⟩
theorem rule_3914d4ff0e53_26 (e : Evidence) :
    review check_3914d4ff0e53_26 e = .met ↔ fulfilled check_3914d4ff0e53_26 e :=
  met_iff check_3914d4ff0e53_26 e
example : tests check_3914d4ff0e53_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第八条（节选）　畜牧业发展规划应当统筹考虑环境承载能力以及畜禽养殖污染防治要求，
统筹职责核对
-/
def check_824367abfa9d_8 : Rule := ⟨"畜牧业发展规划", .coordination, "统筹", "考虑环境承载能力以及畜禽养殖污染防治要求"⟩
theorem rule_824367abfa9d_8 (e : Evidence) :
    review check_824367abfa9d_8 e = .met ↔ fulfilled check_824367abfa9d_8 e :=
  met_iff check_824367abfa9d_8 e
example : tests check_824367abfa9d_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第六条（节选）　市人民政府编制涉及渌水流域治理与保护等规划，应当征求萍乡市人民政府的意见，
征求职责核对
-/
def check_2f6d0f1aee5e_6 : Rule := ⟨"市人民政府编制涉及渌水流域治理与保护等规划，", .procedure, "征求", "萍乡市人民政府的意见"⟩
theorem rule_2f6d0f1aee5e_6 (e : Evidence) :
    review check_2f6d0f1aee5e_6 e = .met ↔ fulfilled check_2f6d0f1aee5e_6 e :=
  met_iff check_2f6d0f1aee5e_6 e
example : tests check_2f6d0f1aee5e_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
