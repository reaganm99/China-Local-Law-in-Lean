import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第十二条（节选）　市文物、住房和城乡建设部门应当会同市城乡规划部门，组织编制文物保护单位、历史文化街区、历史建筑、古城人口疏散等专项规划。
会同办理义务核对
-/
def check_be6abbd573cf_12 : Rule := ⟨"", "市文物、住房和城乡建设部门", .duty, .joint, "市城乡规划部门", "组织编制文物保护单位、历史文化街区、历史建筑、古城人口疏散等专项规划"⟩
theorem rule_be6abbd573cf_12 (e : Evidence) :
    review check_be6abbd573cf_12 e = outcome .duty (e check_be6abbd573cf_12).performed ∧
      outcome .duty (e check_be6abbd573cf_12).performed ≠ .pending ↔
    corresponds check_be6abbd573cf_12 e ∧ outcome .duty (e check_be6abbd573cf_12).performed ≠ .pending :=
  review_iff check_be6abbd573cf_12 e
example : tests check_be6abbd573cf_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第十五条（节选）　市人民政府水行政、生态环境等主管部门应当会同荆州区人民政府，科学确定沮漳河干流及其支流的生态流量管控指标，核定沮漳河流域水电站、水库等水利工程的最小下泄生态流量。
会同办理义务核对
-/
def check_eec162da5149_15 : Rule := ⟨"", "市人民政府水行政、生态环境等主管部门", .duty, .joint, "荆州区人民政府", "科学确定沮漳河干流及其支流的生态流量管控指标，核定沮漳河流域水电站、水库等水利工程的最小下泄生态流量"⟩
theorem rule_eec162da5149_15 (e : Evidence) :
    review check_eec162da5149_15 e = outcome .duty (e check_eec162da5149_15).performed ∧
      outcome .duty (e check_eec162da5149_15).performed ≠ .pending ↔
    corresponds check_eec162da5149_15 e ∧ outcome .duty (e check_eec162da5149_15).performed ≠ .pending :=
  review_iff check_eec162da5149_15 e
example : tests check_eec162da5149_15 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
