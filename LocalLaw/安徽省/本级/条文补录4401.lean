import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十条（节选）　纳入省级战略性新兴产业集聚发展重大项目库的项目建设用地，由省人民政府国土资源部门会同发展和改革部门按照有关规定，在预留建设用地计划指标中安排。
会同分工核对
-/
def check_7e7f5cd456b2_40 : Rule := ⟨"纳入省级战略性新兴产业集聚发展重大项目库的项目建设用地，", "省人民政府国土资源部门", .assignment, .joint, "发展和改革部门", "按照有关规定，在预留建设用地计划指标中安排"⟩
theorem rule_7e7f5cd456b2_40 (e : Evidence) :
    review check_7e7f5cd456b2_40 e = outcome .assignment (e check_7e7f5cd456b2_40).performed ∧
      outcome .assignment (e check_7e7f5cd456b2_40).performed ≠ .pending ↔
    corresponds check_7e7f5cd456b2_40 e ∧ outcome .assignment (e check_7e7f5cd456b2_40).performed ≠ .pending :=
  review_iff check_7e7f5cd456b2_40 e
example : tests check_7e7f5cd456b2_40 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第九条（节选）　其建设控制地带经省人民政府批准，由省人民政府文物行政部门会同城乡规划行政部门划定并公布。
会同分工核对
-/
def check_a3468dc7078a_9 : Rule := ⟨"其建设控制地带经省人民政府批准，", "省人民政府文物行政部门", .assignment, .joint, "城乡规划行政部门", "划定并公布"⟩
theorem rule_a3468dc7078a_9 (e : Evidence) :
    review check_a3468dc7078a_9 e = outcome .assignment (e check_a3468dc7078a_9).performed ∧
      outcome .assignment (e check_a3468dc7078a_9).performed ≠ .pending ↔
    corresponds check_a3468dc7078a_9 e ∧ outcome .assignment (e check_a3468dc7078a_9).performed ≠ .pending :=
  review_iff check_a3468dc7078a_9 e
example : tests check_a3468dc7078a_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十三条（节选）　全国重点文物保护单位的建设控制地带，由省人民政府文物行政部门会同自然资源管理部门划定，经省人民政府批准，并按照规定予以公布。
会同分工核对
-/
def check_13b2d9a92c3e_13 : Rule := ⟨"全国重点文物保护单位的建设控制地带，", "省人民政府文物行政部门", .assignment, .joint, "自然资源管理部门", "划定，经省人民政府批准，并按照规定予以公布"⟩
theorem rule_13b2d9a92c3e_13 (e : Evidence) :
    review check_13b2d9a92c3e_13 e = outcome .assignment (e check_13b2d9a92c3e_13).performed ∧
      outcome .assignment (e check_13b2d9a92c3e_13).performed ≠ .pending ↔
    corresponds check_13b2d9a92c3e_13 e ∧ outcome .assignment (e check_13b2d9a92c3e_13).performed ≠ .pending :=
  review_iff check_13b2d9a92c3e_13 e
example : tests check_13b2d9a92c3e_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六十八条（节选）　实行政府指导价的物业服务收费，由有定价权的发展改革部门会同物业管理主管部门根据物业服务质量等级标准、服务成本等因素，制定并公布基准价及浮动幅度，并建立动态调整机制。
会同分工核对
-/
def check_4e5abe519af4_68 : Rule := ⟨"实行政府指导价的物业服务收费，", "有定价权的发展改革部门", .assignment, .joint, "物业管理主管部门", "根据物业服务质量等级标准、服务成本等因素，制定并公布基准价及浮动幅度，并建立动态调整机制"⟩
theorem rule_4e5abe519af4_68 (e : Evidence) :
    review check_4e5abe519af4_68 e = outcome .assignment (e check_4e5abe519af4_68).performed ∧
      outcome .assignment (e check_4e5abe519af4_68).performed ≠ .pending ↔
    corresponds check_4e5abe519af4_68 e ∧ outcome .assignment (e check_4e5abe519af4_68).performed ≠ .pending :=
  review_iff check_4e5abe519af4_68 e
example : tests check_4e5abe519af4_68 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
