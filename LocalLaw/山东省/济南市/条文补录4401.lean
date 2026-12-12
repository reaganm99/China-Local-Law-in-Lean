import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第四十三条（节选）　市住房城乡建设部门应当会同有关部门推动完善房屋安全体检、房屋安全管理资金、房屋质量安全保险等相关制度措施，强化房屋全生命周期安全管理。
会同办理义务核对
-/
def check_ee104240cedd_43 : Rule := ⟨"", "市住房城乡建设部门", .duty, .joint, "有关部门", "推动完善房屋安全体检、房屋安全管理资金、房屋质量安全保险等相关制度措施，强化房屋全生命周期安全管理"⟩
theorem rule_ee104240cedd_43 (e : Evidence) :
    review check_ee104240cedd_43 e = outcome .duty (e check_ee104240cedd_43).performed ∧
      outcome .duty (e check_ee104240cedd_43).performed ≠ .pending ↔
    corresponds check_ee104240cedd_43 e ∧ outcome .duty (e check_ee104240cedd_43).performed ≠ .pending :=
  review_iff check_ee104240cedd_43 e
example : tests check_ee104240cedd_43 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第十一条（节选）　宣传、司法行政部门应当会同有关部门，对全市公民普及法律知识，进行法制宣传教育，提高公民的法律意识和法制观念。
会同办理义务核对
-/
def check_fae13ab59e26_11 : Rule := ⟨"", "宣传、司法行政部门", .duty, .joint, "有关部门", "对全市公民普及法律知识，进行法制宣传教育，提高公民的法律意识和法制观念"⟩
theorem rule_fae13ab59e26_11 (e : Evidence) :
    review check_fae13ab59e26_11 e = outcome .duty (e check_fae13ab59e26_11).performed ∧
      outcome .duty (e check_fae13ab59e26_11).performed ≠ .pending ↔
    corresponds check_fae13ab59e26_11 e ∧ outcome .duty (e check_fae13ab59e26_11).performed ≠ .pending :=
  review_iff check_fae13ab59e26_11 e
example : tests check_fae13ab59e26_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
