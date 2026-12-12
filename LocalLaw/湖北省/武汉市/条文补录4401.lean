import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十二条（节选）　历史文化风貌街区的确定由市规划主管部门会同市房屋、文物主管部门研究提出建议名单，经专家委员会评审后按照法定程序报请批准。
会同分工核对
-/
def check_a8199ea501d2_12 : Rule := ⟨"历史文化风貌街区的确定", "市规划主管部门", .assignment, .joint, "市房屋、文物主管部门", "研究提出建议名单，经专家委员会评审后按照法定程序报请批准"⟩
theorem rule_a8199ea501d2_12 (e : Evidence) :
    review check_a8199ea501d2_12 e = outcome .assignment (e check_a8199ea501d2_12).performed ∧
      outcome .assignment (e check_a8199ea501d2_12).performed ≠ .pending ↔
    corresponds check_a8199ea501d2_12 e ∧ outcome .assignment (e check_a8199ea501d2_12).performed ≠ .pending :=
  review_iff check_a8199ea501d2_12 e
example : tests check_a8199ea501d2_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十四条（节选）　优秀历史建筑的建议名单由市房屋主管部门会同市规划、文物主管部门提出，经专家委员会评审后报市人民政府批准。
会同分工核对
-/
def check_a8199ea501d2_14 : Rule := ⟨"优秀历史建筑的建议名单", "市房屋主管部门", .assignment, .joint, "市规划、文物主管部门", "提出，经专家委员会评审后报市人民政府批准"⟩
theorem rule_a8199ea501d2_14 (e : Evidence) :
    review check_a8199ea501d2_14 e = outcome .assignment (e check_a8199ea501d2_14).performed ∧
      outcome .assignment (e check_a8199ea501d2_14).performed ≠ .pending ↔
    corresponds check_a8199ea501d2_14 e ∧ outcome .assignment (e check_a8199ea501d2_14).performed ≠ .pending :=
  review_iff check_a8199ea501d2_14 e
example : tests check_a8199ea501d2_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第二十条（节选）　都市发展区内，由市城乡规划主管部门会同相关区人民政府根据城市总体规划的要求组织编制分区规划，报市人民政府审批。
会同分工核对
-/
def check_052e8e0f0cf3_20 : Rule := ⟨"都市发展区内，", "市城乡规划主管部门", .assignment, .joint, "相关区人民政府", "根据城市总体规划的要求组织编制分区规划，报市人民政府审批"⟩
theorem rule_052e8e0f0cf3_20 (e : Evidence) :
    review check_052e8e0f0cf3_20 e = outcome .assignment (e check_052e8e0f0cf3_20).performed ∧
      outcome .assignment (e check_052e8e0f0cf3_20).performed ≠ .pending ↔
    corresponds check_052e8e0f0cf3_20 e ∧ outcome .assignment (e check_052e8e0f0cf3_20).performed ≠ .pending :=
  review_iff check_052e8e0f0cf3_20 e
example : tests check_052e8e0f0cf3_20 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二条（节选）　本市城市桥梁、隧道与公路桥梁、隧道的界限范围由市级城市管理执法部门会同交通运输主管部门按照责任清晰、全面覆盖的原则予以确认，报市人民政府备案。
会同分工核对
-/
def check_3bfa5491c2b0_2 : Rule := ⟨"本市城市桥梁、隧道与公路桥梁、隧道的界限范围", "市级城市管理执法部门", .assignment, .joint, "交通运输主管部门", "按照责任清晰、全面覆盖的原则予以确认，报市人民政府备案"⟩
theorem rule_3bfa5491c2b0_2 (e : Evidence) :
    review check_3bfa5491c2b0_2 e = outcome .assignment (e check_3bfa5491c2b0_2).performed ∧
      outcome .assignment (e check_3bfa5491c2b0_2).performed ≠ .pending ↔
    corresponds check_3bfa5491c2b0_2 e ∧ outcome .assignment (e check_3bfa5491c2b0_2).performed ≠ .pending :=
  review_iff check_3bfa5491c2b0_2 e
example : tests check_3bfa5491c2b0_2 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
