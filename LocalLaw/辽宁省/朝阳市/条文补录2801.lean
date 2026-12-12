import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第九条（节选）　市、县、乡（镇）人民政府、街道办事处应当加强乡村清洁工作的宣传教育，
加强工作力度核对
-/
def check_2d3b9e49639d_9 : Rule := ⟨"市、县、乡（镇）人民政府、街道办事处", .strengthen, "加强", "乡村清洁工作的宣传教育"⟩
theorem rule_2d3b9e49639d_9 (e : Evidence) :
    review check_2d3b9e49639d_9 e = .met ↔ fulfilled check_2d3b9e49639d_9 e :=
  met_iff check_2d3b9e49639d_9 e
example : tests check_2d3b9e49639d_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十五条（节选）　各代表团审议地方性法规案时，提案人应当派人到会听取意见，
派员职责核对
-/
def check_a4c7a87c16d3_25 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "到会听取意见"⟩
theorem rule_a4c7a87c16d3_25 (e : Evidence) :
    review check_a4c7a87c16d3_25 e = .met ↔ fulfilled check_a4c7a87c16d3_25 e :=
  met_iff check_a4c7a87c16d3_25 e
example : tests check_a4c7a87c16d3_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a4c7a87c16d3_40 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a4c7a87c16d3_40 (e : Evidence) :
    review check_a4c7a87c16d3_40 e = .met ↔ fulfilled check_a4c7a87c16d3_40 e :=
  met_iff check_a4c7a87c16d3_40 e
example : tests check_a4c7a87c16d3_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。
听取职责核对
-/
def check_a4c7a87c16d3_46 : Rule := ⟨"列入常务委员会会议议程的法规案，法制委员会、有关的专门委员会和常务委员会工作机构", .procedure, "听取", "各方面的意见"⟩
theorem rule_a4c7a87c16d3_46 (e : Evidence) :
    review check_a4c7a87c16d3_46 e = .met ↔ fulfilled check_a4c7a87c16d3_46 e :=
  met_iff check_a4c7a87c16d3_46 e
example : tests check_a4c7a87c16d3_46 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第六条（节选）　编制供热专项规划应当鼓励和支持推进热电联产集中供热，
鼓励支持职责核对
-/
def check_61d3247671f5_6 : Rule := ⟨"编制供热专项规划", .combined, "鼓励和支持", "推进热电联产集中供热"⟩
theorem rule_61d3247671f5_6 (e : Evidence) :
    review check_61d3247671f5_6 e = .met ↔ fulfilled check_61d3247671f5_6 e :=
  met_iff check_61d3247671f5_6 e
example : tests check_61d3247671f5_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十九条（节选）　实施老旧小区改造时，市、县、区人民政府应当组织有关部门、镇（乡）、街道，
组织职责核对
-/
def check_5464e99e9e12_19 : Rule := ⟨"实施老旧小区改造时，市、县、区人民政府", .coordination, "组织", "有关部门、镇（乡）、街道"⟩
theorem rule_5464e99e9e12_19 (e : Evidence) :
    review check_5464e99e9e12_19 e = .met ↔ fulfilled check_5464e99e9e12_19 e :=
  met_iff check_5464e99e9e12_19 e
example : tests check_5464e99e9e12_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第十条（节选）　市、县（市）区环境卫生主管部门应当会同发展改革、自然资源、生态环境等部门依据国民经济和社会发展规划、国土空间规划编制生活垃圾分类专项规划，
会同职责核对
-/
def check_56f412c2b1ac_10 : Rule := ⟨"市、县（市）区环境卫生主管部门", .coordination, "会同", "发展改革、自然资源、生态环境等部门依据国民经济和社会发展规划、国土空间规划编制生活垃圾分类专项规划"⟩
theorem rule_56f412c2b1ac_10 (e : Evidence) :
    review check_56f412c2b1ac_10 e = .met ↔ fulfilled check_56f412c2b1ac_10 e :=
  met_iff check_56f412c2b1ac_10 e
example : tests check_56f412c2b1ac_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
