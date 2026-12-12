import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四十一条（节选）　市发展改革、工业和信息化部门应当会同自然资源和规划、农业农村等部门，编制农村地区充（换）电设施建设规划。
会同办理义务核对
-/
def check_5e1a84009411_41 : Rule := ⟨"", "市发展改革、工业和信息化部门", .duty, .joint, "自然资源和规划、农业农村等部门", "编制农村地区充（换）电设施建设规划"⟩
theorem rule_5e1a84009411_41 (e : Evidence) :
    review check_5e1a84009411_41 e = outcome .duty (e check_5e1a84009411_41).performed ∧
      outcome .duty (e check_5e1a84009411_41).performed ≠ .pending ↔
    corresponds check_5e1a84009411_41 e ∧ outcome .duty (e check_5e1a84009411_41).performed ≠ .pending :=
  review_iff check_5e1a84009411_41 e
example : tests check_5e1a84009411_41 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第三十一条（节选）　住房城乡建设主管部门应当会同自然资源和规划等部门，加快海绵城市建设；
会同办理义务核对
-/
def check_16696d088346_31 : Rule := ⟨"", "住房城乡建设主管部门", .duty, .joint, "自然资源和规划等部门", "加快海绵城市建设"⟩
theorem rule_16696d088346_31 (e : Evidence) :
    review check_16696d088346_31 e = outcome .duty (e check_16696d088346_31).performed ∧
      outcome .duty (e check_16696d088346_31).performed ≠ .pending ↔
    corresponds check_16696d088346_31 e ∧ outcome .duty (e check_16696d088346_31).performed ≠ .pending :=
  review_iff check_16696d088346_31 e
example : tests check_16696d088346_31 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第八条（节选）　科学技术主管部门应当会同财政等相关部门，加强财政科技创新资金的管理，建立绩效评价制度，提高科研绩效。
会同办理义务核对
-/
def check_b13862ed2e0b_8 : Rule := ⟨"", "科学技术主管部门", .duty, .joint, "财政等相关部门", "加强财政科技创新资金的管理，建立绩效评价制度，提高科研绩效"⟩
theorem rule_b13862ed2e0b_8 (e : Evidence) :
    review check_b13862ed2e0b_8 e = outcome .duty (e check_b13862ed2e0b_8).performed ∧
      outcome .duty (e check_b13862ed2e0b_8).performed ≠ .pending ↔
    corresponds check_b13862ed2e0b_8 e ∧ outcome .duty (e check_b13862ed2e0b_8).performed ≠ .pending :=
  review_iff check_b13862ed2e0b_8 e
example : tests check_b13862ed2e0b_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
