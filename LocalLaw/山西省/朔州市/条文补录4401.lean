import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第十七条（节选）　市人民政府生态环境主管部门、规划和自然资源主管部门应当会同能源主管部门，对全市煤矸石山自燃状况制订科学有效的勘查措施和评估制度。
会同办理义务核对
-/
def check_65fbfef5b1cd_17 : Rule := ⟨"", "市人民政府生态环境主管部门、规划和自然资源主管部门", .duty, .joint, "能源主管部门", "对全市煤矸石山自燃状况制订科学有效的勘查措施和评估制度"⟩
theorem rule_65fbfef5b1cd_17 (e : Evidence) :
    review check_65fbfef5b1cd_17 e = outcome .duty (e check_65fbfef5b1cd_17).performed ∧
      outcome .duty (e check_65fbfef5b1cd_17).performed ≠ .pending ↔
    corresponds check_65fbfef5b1cd_17 e ∧ outcome .duty (e check_65fbfef5b1cd_17).performed ≠ .pending :=
  review_iff check_65fbfef5b1cd_17 e
example : tests check_65fbfef5b1cd_17 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十二条（节选）　湿地公园的外围保护地带和周边景观控制区由市人民政府有关部门会同所在地的县（市、区）人民政府负责管理。
会同分工核对
-/
def check_e0fcf0415bfe_12 : Rule := ⟨"湿地公园的外围保护地带和周边景观控制区", "市人民政府有关部门", .assignment, .joint, "所在地的县（市、区）人民政府", "负责管理"⟩
theorem rule_e0fcf0415bfe_12 (e : Evidence) :
    review check_e0fcf0415bfe_12 e = outcome .assignment (e check_e0fcf0415bfe_12).performed ∧
      outcome .assignment (e check_e0fcf0415bfe_12).performed ≠ .pending ↔
    corresponds check_e0fcf0415bfe_12 e ∧ outcome .assignment (e check_e0fcf0415bfe_12).performed ≠ .pending :=
  review_iff check_e0fcf0415bfe_12 e
example : tests check_e0fcf0415bfe_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
