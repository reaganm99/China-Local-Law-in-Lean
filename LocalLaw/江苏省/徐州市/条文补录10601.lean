import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二十条（节选）　市人大常委会的执法检查报告、审议意见、决议，以及市人民政府、市中级人民法院或者市人民检察院研究处理情况的报告、执行决议情况的报告，由常委会办公室向市人民代表大会代表通报并向社会公布。
明列事项的承办核对
-/
def check_a9f430f5395c_20 : Rule :=
  ⟨"市人大常委会的执法检查报告、审议意见、决议，以及市人民政府、市中级人民法院或者市人民检察院研究处理情况的报告、执行决议情况的报告", .matter, "常委会办公室向市人民代表大会代表通报并向社会公布"⟩
theorem rule_a9f430f5395c_20 (e : Evidence) :
    review check_a9f430f5395c_20 e = .recorded ↔ e.scope check_a9f430f5395c_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9f430f5395c_20 e = .yes ∧ e.office check_a9f430f5395c_20.handling = .yes ∧
      e.action check_a9f430f5395c_20.handling = .yes :=
  recorded_iff check_a9f430f5395c_20 e
example : tests check_a9f430f5395c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第九条（节选）　街路巷的命名、更名，由镇人民政府（街道办事处）、建设单位或者民政部门提出申请，报市、县（市）人民政府批准。
明列事项的承办核对
-/
def check_9d4a8e95732d_9 : Rule :=
  ⟨"街路巷的命名、更名", .matter, "镇人民政府（街道办事处）、建设单位或者民政部门提出申请，报市、县（市）人民政府批准"⟩
theorem rule_9d4a8e95732d_9 (e : Evidence) :
    review check_9d4a8e95732d_9 e = .recorded ↔ e.scope check_9d4a8e95732d_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9d4a8e95732d_9 e = .yes ∧ e.office check_9d4a8e95732d_9.handling = .yes ∧
      e.action check_9d4a8e95732d_9.handling = .yes :=
  recorded_iff check_9d4a8e95732d_9 e
example : tests check_9d4a8e95732d_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
