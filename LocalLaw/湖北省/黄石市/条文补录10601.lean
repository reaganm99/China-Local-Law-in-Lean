import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十七条（节选）　既有住宅的阳台排水管道未接入污水管网的，由县（市、区）人民政府根据实际情况制定改造计划并逐步实施。
明示前提的承办核对
-/
def check_81ad4ce469b3_17 : Rule :=
  ⟨"既有住宅的阳台排水管道未接入污水管网的", .ifCase, "县（市、区）人民政府根据实际情况制定改造计划并逐步实施"⟩
theorem rule_81ad4ce469b3_17 (e : Evidence) :
    review check_81ad4ce469b3_17 e = .recorded ↔ e.scope check_81ad4ce469b3_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_81ad4ce469b3_17 e = .yes ∧ e.office check_81ad4ce469b3_17.handling = .yes ∧
      e.action check_81ad4ce469b3_17.handling = .yes :=
  recorded_iff check_81ad4ce469b3_17 e
example : tests check_81ad4ce469b3_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第十九条（节选）　工业遗产保护单位、工业遗产保护区自核定公布之日起一年内，由相应的人民政府划定保护范围和建设控制地带，设立标识、界桩等保护设施，并保持其完好。
明列事项的承办核对
-/
def check_50efdab57984_19 : Rule :=
  ⟨"工业遗产保护单位、工业遗产保护区自核定公布之日起一年内", .matter, "相应的人民政府划定保护范围和建设控制地带，设立标识、界桩等保护设施，并保持其完好"⟩
theorem rule_50efdab57984_19 (e : Evidence) :
    review check_50efdab57984_19 e = .recorded ↔ e.scope check_50efdab57984_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_50efdab57984_19 e = .yes ∧ e.office check_50efdab57984_19.handling = .yes ∧
      e.action check_50efdab57984_19.handling = .yes :=
  recorded_iff check_50efdab57984_19 e
example : tests check_50efdab57984_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十条（节选）　按照第一款、第二款规定仍无法确定责任人的，由所在地的县（市、区）城市管理部门确定。
明示前提的承办核对
-/
def check_87aa5a181f3a_10 : Rule :=
  ⟨"按照第一款、第二款规定仍无法确定责任人的", .ifCase, "所在地的县（市、区）城市管理部门确定"⟩
theorem rule_87aa5a181f3a_10 (e : Evidence) :
    review check_87aa5a181f3a_10 e = .recorded ↔ e.scope check_87aa5a181f3a_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_87aa5a181f3a_10 e = .yes ∧ e.office check_87aa5a181f3a_10.handling = .yes ∧
      e.action check_87aa5a181f3a_10.handling = .yes :=
  recorded_iff check_87aa5a181f3a_10 e
example : tests check_87aa5a181f3a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
