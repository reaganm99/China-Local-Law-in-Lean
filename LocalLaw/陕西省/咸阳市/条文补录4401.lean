import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十五条（节选）　市、库区周边县（市）文化和旅游行政主管部门应当会同有关部门，统筹库区周边文化、旅游、体育、生态、水景观等资源和水利工程设施，培育泾河流域文化标志性的旅游目的地和文化旅游精品线路，发展生态旅游。
会同办理义务核对
-/
def check_02bd70752234_15 : Rule := ⟨"", "市、库区周边县（市）文化和旅游行政主管部门", .duty, .joint, "有关部门", "统筹库区周边文化、旅游、体育、生态、水景观等资源和水利工程设施，培育泾河流域文化标志性的旅游目的地和文化旅游精品线路，发展生态旅游"⟩
theorem rule_02bd70752234_15 (e : Evidence) :
    review check_02bd70752234_15 e = outcome .duty (e check_02bd70752234_15).performed ∧
      outcome .duty (e check_02bd70752234_15).performed ≠ .pending ↔
    corresponds check_02bd70752234_15 e ∧ outcome .duty (e check_02bd70752234_15).performed ≠ .pending :=
  review_iff check_02bd70752234_15 e
example : tests check_02bd70752234_15 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十八条（节选）　市、县（市）环境卫生主管部门应当会同住房和城乡建设等有关部门，根据城乡生活垃圾分类管理规划，制定生活垃圾分类收集、转运、处理设施的建设计划。
会同办理义务核对
-/
def check_ae5fe15a34b6_18 : Rule := ⟨"", "市、县（市）环境卫生主管部门", .duty, .joint, "住房和城乡建设等有关部门", "根据城乡生活垃圾分类管理规划，制定生活垃圾分类收集、转运、处理设施的建设计划"⟩
theorem rule_ae5fe15a34b6_18 (e : Evidence) :
    review check_ae5fe15a34b6_18 e = outcome .duty (e check_ae5fe15a34b6_18).performed ∧
      outcome .duty (e check_ae5fe15a34b6_18).performed ≠ .pending ↔
    corresponds check_ae5fe15a34b6_18 e ∧ outcome .duty (e check_ae5fe15a34b6_18).performed ≠ .pending :=
  review_iff check_ae5fe15a34b6_18 e
example : tests check_ae5fe15a34b6_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十九条（节选）　市、县（市）环境卫生主管部门应当会同市发展与改革、自然资源、生态环境、住房和城乡建设部门，组织编制城市和县域建设工程配套生活垃圾分类设施标准。
会同办理义务核对
-/
def check_ae5fe15a34b6_19 : Rule := ⟨"", "市、县（市）环境卫生主管部门", .duty, .joint, "市发展与改革、自然资源、生态环境、住房和城乡建设部门", "组织编制城市和县域建设工程配套生活垃圾分类设施标准"⟩
theorem rule_ae5fe15a34b6_19 (e : Evidence) :
    review check_ae5fe15a34b6_19 e = outcome .duty (e check_ae5fe15a34b6_19).performed ∧
      outcome .duty (e check_ae5fe15a34b6_19).performed ≠ .pending ↔
    corresponds check_ae5fe15a34b6_19 e ∧ outcome .duty (e check_ae5fe15a34b6_19).performed ≠ .pending :=
  review_iff check_ae5fe15a34b6_19 e
example : tests check_ae5fe15a34b6_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
