import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa2edce6597d_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa2edce6597d_15 (e : Evidence) :
    review check_fa2edce6597d_15 e = .met ↔ fulfilled check_fa2edce6597d_15 e :=
  met_iff check_fa2edce6597d_15 e
example : tests check_fa2edce6597d_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第二十八条（节选）　常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_fa2edce6597d_28 : Rule := ⟨"常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_fa2edce6597d_28 (e : Evidence) :
    review check_fa2edce6597d_28 e = .met ↔ fulfilled check_fa2edce6597d_28 e :=
  met_iff check_fa2edce6597d_28 e
example : tests check_fa2edce6597d_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十一条（节选）　县（市、区）物业主管部门应当加强对物业服务档案管理工作的监督。
加强工作力度核对
-/
def check_9f9e3262f5df_31 : Rule := ⟨"县（市、区）物业主管部门", .strengthen, "加强", "对物业服务档案管理工作的监督"⟩
theorem rule_9f9e3262f5df_31 (e : Evidence) :
    review check_9f9e3262f5df_31 e = .met ↔ fulfilled check_9f9e3262f5df_31 e :=
  met_iff check_9f9e3262f5df_31 e
example : tests check_9f9e3262f5df_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对古银杏树保护的宣传、教育、引导，
加强工作力度核对
-/
def check_c530c4d65959_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加强", "对古银杏树保护的宣传、教育、引导"⟩
theorem rule_c530c4d65959_6 (e : Evidence) :
    review check_c530c4d65959_6 e = .met ↔ fulfilled check_c530c4d65959_6 e :=
  met_iff check_c530c4d65959_6 e
example : tests check_c530c4d65959_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第十九条（节选）　利用千年银杏谷等古银杏树群落资源开发旅游景区、景点，确定旅游线路，文化和旅游部门应当组织专家进行科学论证，
组织职责核对
-/
def check_c530c4d65959_19 : Rule := ⟨"利用千年银杏谷等古银杏树群落资源开发旅游景区、景点，确定旅游线路，文化和旅游部门", .coordination, "组织", "专家进行科学论证"⟩
theorem rule_c530c4d65959_19 (e : Evidence) :
    review check_c530c4d65959_19 e = .met ↔ fulfilled check_c530c4d65959_19 e :=
  met_iff check_c530c4d65959_19 e
example : tests check_c530c4d65959_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关组成部门应当加强矿山生态修复的宣传、教育、引导，
加强工作力度核对
-/
def check_36ecfb962fd3_6 : Rule := ⟨"市、县（市、区）人民政府及其相关组成部门", .strengthen, "加强", "矿山生态修复的宣传、教育、引导"⟩
theorem rule_36ecfb962fd3_6 (e : Evidence) :
    review check_36ecfb962fd3_6 e = .met ↔ fulfilled check_36ecfb962fd3_6 e :=
  met_iff check_36ecfb962fd3_6 e
example : tests check_36ecfb962fd3_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十七条（节选）　市、县（市、区）人民政府应当组织有关部门将履行矿山生态修复义务的情况纳入企业信用评价体系。
组织职责核对
-/
def check_36ecfb962fd3_17 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门将履行矿山生态修复义务的情况纳入企业信用评价体系"⟩
theorem rule_36ecfb962fd3_17 (e : Evidence) :
    review check_36ecfb962fd3_17 e = .met ↔ fulfilled check_36ecfb962fd3_17 e :=
  met_iff check_36ecfb962fd3_17 e
example : tests check_36ecfb962fd3_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
