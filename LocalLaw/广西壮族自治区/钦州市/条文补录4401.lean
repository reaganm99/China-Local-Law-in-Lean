import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十四条（节选）　市自然资源部门应当会同市住房城乡建设、文化广电体育旅游、农业农村等有关部门，对传统村落保护状况、传统村落保护发展规划编制以及规划实施情况进行定期检查和跟踪监测。
会同办理义务核对
-/
def check_7e4f1afb9755_14 : Rule := ⟨"", "市自然资源部门", .duty, .joint, "市住房城乡建设、文化广电体育旅游、农业农村等有关部门", "对传统村落保护状况、传统村落保护发展规划编制以及规划实施情况进行定期检查和跟踪监测"⟩
theorem rule_7e4f1afb9755_14 (e : Evidence) :
    review check_7e4f1afb9755_14 e = outcome .duty (e check_7e4f1afb9755_14).performed ∧
      outcome .duty (e check_7e4f1afb9755_14).performed ≠ .pending ↔
    corresponds check_7e4f1afb9755_14 e ∧ outcome .duty (e check_7e4f1afb9755_14).performed ≠ .pending :=
  review_iff check_7e4f1afb9755_14 e
example : tests check_7e4f1afb9755_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十六条（节选）　专项规划或者技术规范，由市城市管理行政执法主管部门会同同级住房和城乡建设主管部门制定并公布。
会同分工核对
-/
def check_c2d1111a3d47_26 : Rule := ⟨"专项规划或者技术规范，", "市城市管理行政执法主管部门", .assignment, .joint, "同级住房和城乡建设主管部门", "制定并公布"⟩
theorem rule_c2d1111a3d47_26 (e : Evidence) :
    review check_c2d1111a3d47_26 e = outcome .assignment (e check_c2d1111a3d47_26).performed ∧
      outcome .assignment (e check_c2d1111a3d47_26).performed ≠ .pending ↔
    corresponds check_c2d1111a3d47_26 e ∧ outcome .assignment (e check_c2d1111a3d47_26).performed ≠ .pending :=
  review_iff check_c2d1111a3d47_26 e
example : tests check_c2d1111a3d47_26 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
