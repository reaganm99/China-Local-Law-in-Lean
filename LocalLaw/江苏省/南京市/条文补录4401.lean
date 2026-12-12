import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十九条（节选）　人力资源和社会保障主管部门应当会同有关部门定期举办家政服务行业专场招聘活动，提供职业指导、职业介绍等服务；
会同办理义务核对
-/
def check_592ed8f3fb06_29 : Rule := ⟨"", "人力资源和社会保障主管部门", .duty, .joint, "有关部门", "定期举办家政服务行业专场招聘活动，提供职业指导、职业介绍等服务"⟩
theorem rule_592ed8f3fb06_29 (e : Evidence) :
    review check_592ed8f3fb06_29 e = outcome .duty (e check_592ed8f3fb06_29).performed ∧
      outcome .duty (e check_592ed8f3fb06_29).performed ≠ .pending ↔
    corresponds check_592ed8f3fb06_29 e ∧ outcome .duty (e check_592ed8f3fb06_29).performed ≠ .pending :=
  review_iff check_592ed8f3fb06_29 e
example : tests check_592ed8f3fb06_29 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第九条（节选）　订立技术合同使用的示范文本，由市科学技术行政部门会同工商行政部门制定，向社会公示。
会同分工核对
-/
def check_6746d94ace10_9 : Rule := ⟨"订立技术合同使用的示范文本，", "市科学技术行政部门", .assignment, .joint, "工商行政部门", "制定，向社会公示"⟩
theorem rule_6746d94ace10_9 (e : Evidence) :
    review check_6746d94ace10_9 e = outcome .assignment (e check_6746d94ace10_9).performed ∧
      outcome .assignment (e check_6746d94ace10_9).performed ≠ .pending ↔
    corresponds check_6746d94ace10_9 e ∧ outcome .assignment (e check_6746d94ace10_9).performed ≠ .pending :=
  review_iff check_6746d94ace10_9 e
example : tests check_6746d94ace10_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第八条（节选）　科学技术协会应当协助政府建立、完善全民科学素质建设工作机制；
协助办理义务核对
-/
def check_f49981c16bb1_8 : Rule := ⟨"", "科学技术协会", .duty, .assist, "政府", "建立、完善全民科学素质建设工作机制"⟩
theorem rule_f49981c16bb1_8 (e : Evidence) :
    review check_f49981c16bb1_8 e = outcome .duty (e check_f49981c16bb1_8).performed ∧
      outcome .duty (e check_f49981c16bb1_8).performed ≠ .pending ↔
    corresponds check_f49981c16bb1_8 e ∧ outcome .duty (e check_f49981c16bb1_8).performed ≠ .pending :=
  review_iff check_f49981c16bb1_8 e
example : tests check_f49981c16bb1_8 =
    [.otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
