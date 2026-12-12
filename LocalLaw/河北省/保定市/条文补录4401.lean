import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第七条（节选）　市、县级教育行政部门应当会同本级城乡规划主管部门，根据国民经济和社会发展规划、城乡规划和土地利用总体规划，组织编制本级中小学校、幼儿园布局专项规划。
会同办理义务核对
-/
def check_8fee1b776d0f_7 : Rule := ⟨"", "市、县级教育行政部门", .duty, .joint, "本级城乡规划主管部门", "根据国民经济和社会发展规划、城乡规划和土地利用总体规划，组织编制本级中小学校、幼儿园布局专项规划"⟩
theorem rule_8fee1b776d0f_7 (e : Evidence) :
    review check_8fee1b776d0f_7 e = outcome .duty (e check_8fee1b776d0f_7).performed ∧
      outcome .duty (e check_8fee1b776d0f_7).performed ≠ .pending ↔
    corresponds check_8fee1b776d0f_7 e ∧ outcome .duty (e check_8fee1b776d0f_7).performed ≠ .pending :=
  review_iff check_8fee1b776d0f_7 e
example : tests check_8fee1b776d0f_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十八条（节选）　养犬管理服务费的收取标准由市人民政府价格主管部门会同财政部门核定，并向社会公布。
会同分工核对
-/
def check_6bfb76cfe082_28 : Rule := ⟨"养犬管理服务费的收取标准", "市人民政府价格主管部门", .assignment, .joint, "财政部门", "核定，并向社会公布"⟩
theorem rule_6bfb76cfe082_28 (e : Evidence) :
    review check_6bfb76cfe082_28 e = outcome .assignment (e check_6bfb76cfe082_28).performed ∧
      outcome .assignment (e check_6bfb76cfe082_28).performed ≠ .pending ↔
    corresponds check_6bfb76cfe082_28 e ∧ outcome .assignment (e check_6bfb76cfe082_28).performed ≠ .pending :=
  review_iff check_6bfb76cfe082_28 e
example : tests check_6bfb76cfe082_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第三十条（节选）　确因保护需要，无法按照标准和规范设置的，由防灾减灾救灾主管部门会同有关部门制订相应的安全保障方案。
会同分工核对
-/
def check_58cdca8ade8f_30 : Rule := ⟨"确因保护需要，无法按照标准和规范设置的，", "防灾减灾救灾主管部门", .assignment, .joint, "有关部门", "制订相应的安全保障方案"⟩
theorem rule_58cdca8ade8f_30 (e : Evidence) :
    review check_58cdca8ade8f_30 e = outcome .assignment (e check_58cdca8ade8f_30).performed ∧
      outcome .assignment (e check_58cdca8ade8f_30).performed ≠ .pending ↔
    corresponds check_58cdca8ade8f_30 e ∧ outcome .assignment (e check_58cdca8ade8f_30).performed ≠ .pending :=
  review_iff check_58cdca8ade8f_30 e
example : tests check_58cdca8ade8f_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
