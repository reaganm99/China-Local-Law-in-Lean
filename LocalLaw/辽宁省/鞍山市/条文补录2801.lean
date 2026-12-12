import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十三条（节选）　涉及行政管理的地方性法规草案，应当征求利益相关方的意见；
征求职责核对
-/
def check_f9df89fcc933_23 : Rule := ⟨"涉及行政管理的地方性法规草案，", .procedure, "征求", "利益相关方的意见"⟩
theorem rule_f9df89fcc933_23 (e : Evidence) :
    review check_f9df89fcc933_23 e = .met ↔ fulfilled check_f9df89fcc933_23 e :=
  met_iff check_f9df89fcc933_23 e
example : tests check_f9df89fcc933_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十八条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f9df89fcc933_28 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f9df89fcc933_28 (e : Evidence) :
    review check_f9df89fcc933_28 e = .met ↔ fulfilled check_f9df89fcc933_28 e :=
  met_iff check_f9df89fcc933_28 e
example : tests check_f9df89fcc933_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十四条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_f9df89fcc933_44 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_f9df89fcc933_44 (e : Evidence) :
    review check_f9df89fcc933_44 e = .met ↔ fulfilled check_f9df89fcc933_44 e :=
  met_iff check_f9df89fcc933_44 e
example : tests check_f9df89fcc933_44 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四条（节选）　市、县（含县级市、区，下同）人民政府应当加强对优化营商环境工作的领导，
加强工作力度核对
-/
def check_0935029951d5_4 : Rule := ⟨"市、县（含县级市、区，下同）人民政府", .strengthen, "加强", "对优化营商环境工作的领导"⟩
theorem rule_0935029951d5_4 (e : Evidence) :
    review check_0935029951d5_4 e = .met ↔ fulfilled check_0935029951d5_4 e :=
  met_iff check_0935029951d5_4 e
example : tests check_0935029951d5_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十二条（节选）　负有知识产权保护工作职责的相关部门应当加大对知识产权侵权行为的行政执法力度。
加强工作力度核对
-/
def check_0935029951d5_42 : Rule := ⟨"负有知识产权保护工作职责的相关部门", .strengthen, "加大", "对知识产权侵权行为的行政执法力度"⟩
theorem rule_0935029951d5_42 (e : Evidence) :
    review check_0935029951d5_42 e = .met ↔ fulfilled check_0935029951d5_42 e :=
  met_iff check_0935029951d5_42 e
example : tests check_0935029951d5_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第五条（节选）　市、县（市）区人民政府及其有关部门应当推进中小企业信用制度建设，
推进职责核对
-/
def check_0463d0d9bf6c_5 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .promotion, "推进", "中小企业信用制度建设"⟩
theorem rule_0463d0d9bf6c_5 (e : Evidence) :
    review check_0463d0d9bf6c_5 e = .met ↔ fulfilled check_0463d0d9bf6c_5 e :=
  met_iff check_0463d0d9bf6c_5 e
example : tests check_0463d0d9bf6c_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第六条（节选）　市、县（市）区人民政府应当鼓励和支持城镇绿化研究，
鼓励支持职责核对
-/
def check_b6151985deb4_6 : Rule := ⟨"市、县（市）区人民政府", .combined, "鼓励和支持", "城镇绿化研究"⟩
theorem rule_b6151985deb4_6 (e : Evidence) :
    review check_b6151985deb4_6 e = .met ↔ fulfilled check_b6151985deb4_6 e :=
  met_iff check_b6151985deb4_6 e
example : tests check_b6151985deb4_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十三条（节选）　城乡规划行政主管部门在核发建设工程规划许可证时，建设项目因特殊情况达不到附属绿化用地标准的，应当征求城镇绿化行政主管部门的意见。
征求职责核对
-/
def check_b6151985deb4_13 : Rule := ⟨"城乡规划行政主管部门在核发建设工程规划许可证时，建设项目因特殊情况达不到附属绿化用地标准的，", .procedure, "征求", "城镇绿化行政主管部门的意见"⟩
theorem rule_b6151985deb4_13 (e : Evidence) :
    review check_b6151985deb4_13 e = .met ↔ fulfilled check_b6151985deb4_13 e :=
  met_iff check_b6151985deb4_13 e
example : tests check_b6151985deb4_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第四条（节选）　市、县（市）区人民政府（含高新技术产业开发区管理委员会、鞍山经济开发区管理委员会、千山风景名胜区管理委员会，下同）应当加强对气象灾害防御工作的组织、领导和协调，
加强工作力度核对
-/
def check_7edc535ebdf6_4 : Rule := ⟨"市、县（市）区人民政府（含高新技术产业开发区管理委员会、鞍山经济开发区管理委员会、千山风景名胜区管理委员会，下同）", .strengthen, "加强", "对气象灾害防御工作的组织、领导和协调"⟩
theorem rule_7edc535ebdf6_4 (e : Evidence) :
    review check_7edc535ebdf6_4 e = .met ↔ fulfilled check_7edc535ebdf6_4 e :=
  met_iff check_7edc535ebdf6_4 e
example : tests check_7edc535ebdf6_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第九条（节选）　市、县（市）区、乡（镇）人民政府及其有关部门、街道办事处应当加强生活垃圾源头减量和分类的知识及政策宣传，
加强工作力度核对
-/
def check_6b4fdfd03549_9 : Rule := ⟨"市、县（市）区、乡（镇）人民政府及其有关部门、街道办事处", .strengthen, "加强", "生活垃圾源头减量和分类的知识及政策宣传"⟩
theorem rule_6b4fdfd03549_9 (e : Evidence) :
    review check_6b4fdfd03549_9 e = .met ↔ fulfilled check_6b4fdfd03549_9 e :=
  met_iff check_6b4fdfd03549_9 e
example : tests check_6b4fdfd03549_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第四条（节选）　市、县（市）区人民政府应当加强矿产资源的保护和管理工作，
加强工作力度核对
-/
def check_4e0bb8463de4_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "加强", "矿产资源的保护和管理工作"⟩
theorem rule_4e0bb8463de4_4 (e : Evidence) :
    review check_4e0bb8463de4_4 e = .met ↔ fulfilled check_4e0bb8463de4_4 e :=
  met_iff check_4e0bb8463de4_4 e
example : tests check_4e0bb8463de4_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十一条（节选）　市、县（市）区人民政府应当支持高新技术的研究、应用，
支持职责核对
-/
def check_fa3276c16b72_11 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "高新技术的研究、应用"⟩
theorem rule_fa3276c16b72_11 (e : Evidence) :
    review check_fa3276c16b72_11 e = .met ↔ fulfilled check_fa3276c16b72_11 e :=
  met_iff check_fa3276c16b72_11 e
example : tests check_fa3276c16b72_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十四条（节选）　市、县（市）区人民政府及其有关部门应当鼓励企业事业组织、社会团体和公民从事技术开发、技术转让、技术咨询、技术服务及其他科学研究与科学技术应用活动。
鼓励职责核对
-/
def check_fa3276c16b72_14 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .promotion, "鼓励", "企业事业组织、社会团体和公民从事技术开发、技术转让、技术咨询、技术服务及其他科学研究与科学技术应用活动"⟩
theorem rule_fa3276c16b72_14 (e : Evidence) :
    review check_fa3276c16b72_14 e = .met ↔ fulfilled check_fa3276c16b72_14 e :=
  met_iff check_fa3276c16b72_14 e
example : tests check_fa3276c16b72_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十五条（节选）　市、县（市）区人民政府应当鼓励和支持高等学校、科学技术研究开发机构根据经济建设和社会发展需求，
鼓励支持职责核对
-/
def check_fa3276c16b72_35 : Rule := ⟨"市、县（市）区人民政府", .combined, "鼓励和支持", "高等学校、科学技术研究开发机构根据经济建设和社会发展需求"⟩
theorem rule_fa3276c16b72_35 (e : Evidence) :
    review check_fa3276c16b72_35 e = .met ↔ fulfilled check_fa3276c16b72_35 e :=
  met_iff check_fa3276c16b72_35 e
example : tests check_fa3276c16b72_35 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十九条（节选）　管委会应当加强对风景区环境卫生设施的建设和环境卫生的管理。
加强工作力度核对
-/
def check_f9b6e26766b2_19 : Rule := ⟨"管委会", .strengthen, "加强", "对风景区环境卫生设施的建设和环境卫生的管理"⟩
theorem rule_f9b6e26766b2_19 (e : Evidence) :
    review check_f9b6e26766b2_19 e = .met ↔ fulfilled check_f9b6e26766b2_19 e :=
  met_iff check_f9b6e26766b2_19 e
example : tests check_f9b6e26766b2_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
