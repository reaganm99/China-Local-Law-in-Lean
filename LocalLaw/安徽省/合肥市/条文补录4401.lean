import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十九条（节选）　市、县（市）区古树名木保护主管部门应当会同有关部门，运用各类媒体加强宣传，增强社会各界保护古树名木的自觉性，传承古树名木文化。
会同办理义务核对
-/
def check_982f50e8f9d3_19 : Rule := ⟨"", "市、县（市）区古树名木保护主管部门", .duty, .joint, "有关部门", "运用各类媒体加强宣传，增强社会各界保护古树名木的自觉性，传承古树名木文化"⟩
theorem rule_982f50e8f9d3_19 (e : Evidence) :
    review check_982f50e8f9d3_19 e = outcome .duty (e check_982f50e8f9d3_19).performed ∧
      outcome .duty (e check_982f50e8f9d3_19).performed ≠ .pending ↔
    corresponds check_982f50e8f9d3_19 e ∧ outcome .duty (e check_982f50e8f9d3_19).performed ≠ .pending :=
  review_iff check_982f50e8f9d3_19 e
example : tests check_982f50e8f9d3_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第九条（节选）　基本农田保护区以乡（镇）为单位划区定界，由县（区）土地行政主管部门会同同级农业行政主管部门组织实施，在乡镇土地利用总体规划图上标注基本农田保护区地块位置和地块编号。
会同分工核对
-/
def check_3f953737490f_9 : Rule := ⟨"基本农田保护区以乡（镇）为单位划区定界，", "县（区）土地行政主管部门", .assignment, .joint, "同级农业行政主管部门", "组织实施，在乡镇土地利用总体规划图上标注基本农田保护区地块位置和地块编号"⟩
theorem rule_3f953737490f_9 (e : Evidence) :
    review check_3f953737490f_9 e = outcome .assignment (e check_3f953737490f_9).performed ∧
      outcome .assignment (e check_3f953737490f_9).performed ≠ .pending ↔
    corresponds check_3f953737490f_9 e ∧ outcome .assignment (e check_3f953737490f_9).performed ≠ .pending :=
  review_iff check_3f953737490f_9 e
example : tests check_3f953737490f_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十七条（节选）　市、县（市）区科学技术主管部门应当会同有关部门推动技术经理人与投融资机构对接合作，拓宽基金、贷款、担保等融资渠道。
会同办理义务核对
-/
def check_efe234ed0d7d_17 : Rule := ⟨"", "市、县（市）区科学技术主管部门", .duty, .joint, "有关部门", "推动技术经理人与投融资机构对接合作，拓宽基金、贷款、担保等融资渠道"⟩
theorem rule_efe234ed0d7d_17 (e : Evidence) :
    review check_efe234ed0d7d_17 e = outcome .duty (e check_efe234ed0d7d_17).performed ∧
      outcome .duty (e check_efe234ed0d7d_17).performed ≠ .pending ↔
    corresponds check_efe234ed0d7d_17 e ∧ outcome .duty (e check_efe234ed0d7d_17).performed ≠ .pending :=
  review_iff check_efe234ed0d7d_17 e
example : tests check_efe234ed0d7d_17 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
