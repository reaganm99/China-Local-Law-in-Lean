import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第三十三条（节选）　徽州古城保护管理机构，文化、文物、旅游等部门应当加强徽州古城非物质文化遗产的挖掘、整理和利用工作，
加强工作力度核对
-/
def check_e00c3f7fa86a_33 : Rule := ⟨"徽州古城保护管理机构，文化、文物、旅游等部门", .strengthen, "加强", "徽州古城非物质文化遗产的挖掘、整理和利用工作"⟩
theorem rule_e00c3f7fa86a_33 (e : Evidence) :
    review check_e00c3f7fa86a_33 e = .met ↔ fulfilled check_e00c3f7fa86a_33 e :=
  met_iff check_e00c3f7fa86a_33 e
example : tests check_e00c3f7fa86a_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第六条（节选）　市、区人民政府有关职能部门在编制涉及太平湖风景区的专项规划、太平湖风景区外围保护区乡镇、村规划时，应当征求管委会的意见，
征求职责核对
-/
def check_11481a4da9fc_6 : Rule := ⟨"市、区人民政府有关职能部门在编制涉及太平湖风景区的专项规划、太平湖风景区外围保护区乡镇、村规划时，", .procedure, "征求", "管委会的意见"⟩
theorem rule_11481a4da9fc_6 (e : Evidence) :
    review check_11481a4da9fc_6 e = .met ↔ fulfilled check_11481a4da9fc_6 e :=
  met_iff check_11481a4da9fc_6 e
example : tests check_11481a4da9fc_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门支持、指导代表性项目保护单位、代表性传承人，
会同职责核对
-/
def check_d51081f77de1_23 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .coordination, "会同有关部门", "支持、指导代表性项目保护单位、代表性传承人"⟩
theorem rule_d51081f77de1_23 (e : Evidence) :
    review check_d51081f77de1_23 e = .met ↔ fulfilled check_d51081f77de1_23 e :=
  met_iff check_d51081f77de1_23 e
example : tests check_d51081f77de1_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十四条（节选）　市、县（区）人民政府文化和旅游主管部门应当组织代表性项目保护单位、代表性传承人通过进校园、进社区、进乡村、进景区等形式，
组织职责核对
-/
def check_d51081f77de1_24 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", .coordination, "组织", "代表性项目保护单位、代表性传承人通过进校园、进社区、进乡村、进景区等形式"⟩
theorem rule_d51081f77de1_24 (e : Evidence) :
    review check_d51081f77de1_24 e = .met ↔ fulfilled check_d51081f77de1_24 e :=
  met_iff check_d51081f77de1_24 e
example : tests check_d51081f77de1_24 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第六条（节选）　列入保护名录的古建筑失去保护价值，县（区）文物主管部门应当组织专家进行评估，
组织职责核对
-/
def check_3fbcb742542d_6 : Rule := ⟨"列入保护名录的古建筑失去保护价值，县（区）文物主管部门", .coordination, "组织", "专家进行评估"⟩
theorem rule_3fbcb742542d_6 (e : Evidence) :
    review check_3fbcb742542d_6 e = .met ↔ fulfilled check_3fbcb742542d_6 e :=
  met_iff check_3fbcb742542d_6 e
example : tests check_3fbcb742542d_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十条（节选）　管委会应当组织核心景区内居民参与风景区经济社会发展事务，
组织职责核对
-/
def check_cd4986b2bce7_10 : Rule := ⟨"管委会", .coordination, "组织", "核心景区内居民参与风景区经济社会发展事务"⟩
theorem rule_cd4986b2bce7_10 (e : Evidence) :
    review check_cd4986b2bce7_10 e = .met ↔ fulfilled check_cd4986b2bce7_10 e :=
  met_iff check_cd4986b2bce7_10 e
example : tests check_cd4986b2bce7_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
