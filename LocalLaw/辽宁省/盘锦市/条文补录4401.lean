import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十条（节选）　市、县（区）民政部门应当会同财政、自然资源、住房和城乡建设、农业农村、林业等有关部门，编制本行政区域公益性公墓建设规划，经本级人民政府批准，报上一级民政部门备案。
会同办理义务核对
-/
def check_dad7e0fe9aa0_10 : Rule := ⟨"", "市、县（区）民政部门", .duty, .joint, "财政、自然资源、住房和城乡建设、农业农村、林业等有关部门", "编制本行政区域公益性公墓建设规划，经本级人民政府批准，报上一级民政部门备案"⟩
theorem rule_dad7e0fe9aa0_10 (e : Evidence) :
    review check_dad7e0fe9aa0_10 e = outcome .duty (e check_dad7e0fe9aa0_10).performed ∧
      outcome .duty (e check_dad7e0fe9aa0_10).performed ≠ .pending ↔
    corresponds check_dad7e0fe9aa0_10 e ∧ outcome .duty (e check_dad7e0fe9aa0_10).performed ≠ .pending :=
  review_iff check_dad7e0fe9aa0_10 e
example : tests check_dad7e0fe9aa0_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第十一条（节选）　公益性公墓墓位定价按照非营利兼顾城乡居民承受能力的原则，镇级以上公益性公墓墓位价格实行政府统一定价，具体标准由县（区）或者市发展改革部门会同民政部门依法核定后向社会公布；
会同分工核对
-/
def check_dad7e0fe9aa0_11 : Rule := ⟨"公益性公墓墓位定价按照非营利兼顾城乡居民承受能力的原则，镇级以上公益性公墓墓位价格实行政府统一定价，具体标准", "县（区）或者市发展改革部门", .assignment, .joint, "民政部门", "依法核定后向社会公布"⟩
theorem rule_dad7e0fe9aa0_11 (e : Evidence) :
    review check_dad7e0fe9aa0_11 e = outcome .assignment (e check_dad7e0fe9aa0_11).performed ∧
      outcome .assignment (e check_dad7e0fe9aa0_11).performed ≠ .pending ↔
    corresponds check_dad7e0fe9aa0_11 e ∧ outcome .assignment (e check_dad7e0fe9aa0_11).performed ≠ .pending :=
  review_iff check_dad7e0fe9aa0_11 e
example : tests check_dad7e0fe9aa0_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
