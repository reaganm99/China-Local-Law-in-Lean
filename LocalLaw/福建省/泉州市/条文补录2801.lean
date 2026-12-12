import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十五条（节选）　泉州世界遗产保护区划内获批准的建设工程，文物、自然资源和规划、住房和城乡建设、交通运输、水利、城市管理等有关主管部门和业主单位应当加强对施工建设的监督和管理，
加强工作力度核对
-/
def check_706626cb4662_15 : Rule := ⟨"泉州世界遗产保护区划内获批准的建设工程，文物、自然资源和规划、住房和城乡建设、交通运输、水利、城市管理等有关主管部门和业主单位", .strengthen, "加强", "对施工建设的监督和管理"⟩
theorem rule_706626cb4662_15 (e : Evidence) :
    review check_706626cb4662_15 e = .met ↔ fulfilled check_706626cb4662_15 e :=
  met_iff check_706626cb4662_15 e
example : tests check_706626cb4662_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第二十五条（节选）　市、遗产点所在县（市、区）人民政府应当统筹协调泉州世界遗产保护与城市发展、民生改善的关系，
统筹协调职责核对
-/
def check_706626cb4662_25 : Rule := ⟨"市、遗产点所在县（市、区）人民政府", .coordination, "统筹协调", "泉州世界遗产保护与城市发展、民生改善的关系"⟩
theorem rule_706626cb4662_25 (e : Evidence) :
    review check_706626cb4662_25 e = .met ↔ fulfilled check_706626cb4662_25 e :=
  met_iff check_706626cb4662_25 e
example : tests check_706626cb4662_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第十一条（节选）　常务委员会法制工作委员会和有关的专门委员会、常务委员会有关工作机构应当督促立法规划和年度立法计划的落实。
督促职责核对
-/
def check_b81f696610d8_11 : Rule := ⟨"常务委员会法制工作委员会和有关的专门委员会、常务委员会有关工作机构", .procedure, "督促", "立法规划和年度立法计划的落实"⟩
theorem rule_b81f696610d8_11 (e : Evidence) :
    review check_b81f696610d8_11 e = .met ↔ fulfilled check_b81f696610d8_11 e :=
  met_iff check_b81f696610d8_11 e
example : tests check_b81f696610d8_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b81f696610d8_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b81f696610d8_23 (e : Evidence) :
    review check_b81f696610d8_23 e = .met ↔ fulfilled check_b81f696610d8_23 e :=
  met_iff check_b81f696610d8_23 e
example : tests check_b81f696610d8_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当推进能源绿色低碳转型，
推进职责核对
-/
def check_57af5347c9e1_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推进", "能源绿色低碳转型"⟩
theorem rule_57af5347c9e1_16 (e : Evidence) :
    review check_57af5347c9e1_16 e = .met ↔ fulfilled check_57af5347c9e1_16 e :=
  met_iff check_57af5347c9e1_16 e
example : tests check_57af5347c9e1_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第二十七条（节选）　商务等有关部门、贸促会应当支持民营经济组织参加境内外重点展会，
支持职责核对
-/
def check_57af5347c9e1_27 : Rule := ⟨"商务等有关部门、贸促会", .assistance, "支持", "民营经济组织参加境内外重点展会"⟩
theorem rule_57af5347c9e1_27 (e : Evidence) :
    review check_57af5347c9e1_27 e = .met ↔ fulfilled check_57af5347c9e1_27 e :=
  met_iff check_57af5347c9e1_27 e
example : tests check_57af5347c9e1_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第三十一条（节选）　科技、工业和信息化等有关部门应当鼓励、支持民营经济组织与高等学校、科研机构等合作，
鼓励支持职责核对
-/
def check_57af5347c9e1_31 : Rule := ⟨"科技、工业和信息化等有关部门", .combined, "鼓励、支持", "民营经济组织与高等学校、科研机构等合作"⟩
theorem rule_57af5347c9e1_31 (e : Evidence) :
    review check_57af5347c9e1_31 e = .met ↔ fulfilled check_57af5347c9e1_31 e :=
  met_iff check_57af5347c9e1_31 e
example : tests check_57af5347c9e1_31 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市传承弘扬创新发展“晋江经验”条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8812d831cfc
原文节选
第四十三条（节选）　市、县（市、区）人民政府及其有关部门应当统筹完善城乡融合发展的机制和政策，
统筹职责核对
-/
def check_57af5347c9e1_43 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .coordination, "统筹", "完善城乡融合发展的机制和政策"⟩
theorem rule_57af5347c9e1_43 (e : Evidence) :
    review check_57af5347c9e1_43 e = .met ↔ fulfilled check_57af5347c9e1_43 e :=
  met_iff check_57af5347c9e1_43 e
example : tests check_57af5347c9e1_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当组织有关部门根据保护规划，
组织职责核对
-/
def check_5233eeaf1b03_24 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门根据保护规划"⟩
theorem rule_5233eeaf1b03_24 (e : Evidence) :
    review check_5233eeaf1b03_24 e = .met ↔ fulfilled check_5233eeaf1b03_24 e :=
  met_iff check_5233eeaf1b03_24 e
example : tests check_5233eeaf1b03_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第八条（节选）　市、区人民政府及其有关行政主管部门、街道办事处应当加强内沟河保护管理的宣传教育，
加强工作力度核对
-/
def check_e0bd56d29013_8 : Rule := ⟨"市、区人民政府及其有关行政主管部门、街道办事处", .strengthen, "加强", "内沟河保护管理的宣传教育"⟩
theorem rule_e0bd56d29013_8 (e : Evidence) :
    review check_e0bd56d29013_8 e = .met ↔ fulfilled check_e0bd56d29013_8 e :=
  met_iff check_e0bd56d29013_8 e
example : tests check_e0bd56d29013_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加大对文化旅游项目招商引资力度，
加强工作力度核对
-/
def check_046eb2027b2f_24 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "加大", "对文化旅游项目招商引资力度"⟩
theorem rule_046eb2027b2f_24 (e : Evidence) :
    review check_046eb2027b2f_24 e = .met ↔ fulfilled check_046eb2027b2f_24 e :=
  met_iff check_046eb2027b2f_24 e
example : tests check_046eb2027b2f_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
