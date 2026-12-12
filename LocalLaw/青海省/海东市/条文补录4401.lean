import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十六条（节选）　市、县（区）人民政府文化旅游主管部门应当会同有关部门采取措施，对存续状态完整、具有生产和社会应用价值的河湟文化保护项目，实行生产性保护。
会同办理义务核对
-/
def check_1d37096abfea_46 : Rule := ⟨"", "市、县（区）人民政府文化旅游主管部门", .duty, .joint, "有关部门", "采取措施，对存续状态完整、具有生产和社会应用价值的河湟文化保护项目，实行生产性保护"⟩
theorem rule_1d37096abfea_46 (e : Evidence) :
    review check_1d37096abfea_46 e = outcome .duty (e check_1d37096abfea_46).performed ∧
      outcome .duty (e check_1d37096abfea_46).performed ≠ .pending ↔
    corresponds check_1d37096abfea_46 e ∧ outcome .duty (e check_1d37096abfea_46).performed ≠ .pending :=
  review_iff check_1d37096abfea_46 e
example : tests check_1d37096abfea_46 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
