import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第十条（节选）　市、文登区人民政府农业农村主管部门应当会同生态环境、自然资源等部门，依法组织监测文登西洋参种植用地的土壤、水源和大气环境等，保障产地环境质量。
会同办理义务核对
-/
def check_f1b72052fde5_10 : Rule := ⟨"", "市、文登区人民政府农业农村主管部门", .duty, .joint, "生态环境、自然资源等部门", "依法组织监测文登西洋参种植用地的土壤、水源和大气环境等，保障产地环境质量"⟩
theorem rule_f1b72052fde5_10 (e : Evidence) :
    review check_f1b72052fde5_10 e = outcome .duty (e check_f1b72052fde5_10).performed ∧
      outcome .duty (e check_f1b72052fde5_10).performed ≠ .pending ↔
    corresponds check_f1b72052fde5_10 e ∧ outcome .duty (e check_f1b72052fde5_10).performed ≠ .pending :=
  review_iff check_f1b72052fde5_10 e
example : tests check_f1b72052fde5_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第四十二条（节选）　市、区（县级市）水行政主管部门应当会同农业农村、科技等主管部门，加强对用水户的节水培训和技术指导，推广节水先进经验和做法。
会同办理义务核对
-/
def check_96c2df1d4fe3_42 : Rule := ⟨"", "市、区（县级市）水行政主管部门", .duty, .joint, "农业农村、科技等主管部门", "加强对用水户的节水培训和技术指导，推广节水先进经验和做法"⟩
theorem rule_96c2df1d4fe3_42 (e : Evidence) :
    review check_96c2df1d4fe3_42 e = outcome .duty (e check_96c2df1d4fe3_42).performed ∧
      outcome .duty (e check_96c2df1d4fe3_42).performed ≠ .pending ↔
    corresponds check_96c2df1d4fe3_42 e ∧ outcome .duty (e check_96c2df1d4fe3_42).performed ≠ .pending :=
  review_iff check_96c2df1d4fe3_42 e
example : tests check_96c2df1d4fe3_42 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
