import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十条（节选）　公告满一年无人主张权利或者无法确定权利人的，由村级组织代为管理。
明示前提的承办核对
-/
def check_2049b3595901_40 : Rule :=
  ⟨"公告满一年无人主张权利或者无法确定权利人的", .ifCase, "村级组织代为管理"⟩
theorem rule_2049b3595901_40 (e : Evidence) :
    review check_2049b3595901_40 e = .recorded ↔ e.scope check_2049b3595901_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2049b3595901_40 e = .yes ∧ e.office check_2049b3595901_40.handling = .yes ∧
      e.action check_2049b3595901_40.handling = .yes :=
  recorded_iff check_2049b3595901_40 e
example : tests check_2049b3595901_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十三条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况和主要问题的报告，由分组会议进一步审议。
明列事项的承办核对
-/
def check_b2c79f8cedf7_43 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况和主要问题的报告", .matter, "分组会议进一步审议"⟩
theorem rule_b2c79f8cedf7_43 (e : Evidence) :
    review check_b2c79f8cedf7_43 e = .recorded ↔ e.scope check_b2c79f8cedf7_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b2c79f8cedf7_43 e = .yes ∧ e.office check_b2c79f8cedf7_43.handling = .yes ∧
      e.action check_b2c79f8cedf7_43.handling = .yes :=
  recorded_iff check_b2c79f8cedf7_43 e
example : tests check_b2c79f8cedf7_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
