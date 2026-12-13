import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十三条（节选）　政府投资建设的公共停车场以及道路停车泊位，经验收合格后，依法移交给国有资产监督管理部门，由国有资产监督管理部门依法确定经营、管理单位。
明列事项的承办核对
-/
def check_6c355f97f29f_23 : Rule :=
  ⟨"政府投资建设的公共停车场以及道路停车泊位，经验收合格后，依法移交给国有资产监督管理部门", .matter, "国有资产监督管理部门依法确定经营、管理单位"⟩
theorem rule_6c355f97f29f_23 (e : Evidence) :
    review check_6c355f97f29f_23 e = .recorded ↔ e.scope check_6c355f97f29f_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6c355f97f29f_23 e = .yes ∧ e.office check_6c355f97f29f_23.handling = .yes ∧
      e.action check_6c355f97f29f_23.handling = .yes :=
  recorded_iff check_6c355f97f29f_23 e
example : tests check_6c355f97f29f_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第四十一条（节选）　对城市管理中职责不明或者涉及多个部门管理职责等方面的问题，由区人民政府明确管理责任和牵头责任部门，建立互动、联动、协调管理的工作机制。
明列事项的承办核对
-/
def check_46977e581c83_41 : Rule :=
  ⟨"对城市管理中职责不明或者涉及多个部门管理职责等方面的问题", .matter, "区人民政府明确管理责任和牵头责任部门，建立互动、联动、协调管理的工作机制"⟩
theorem rule_46977e581c83_41 (e : Evidence) :
    review check_46977e581c83_41 e = .recorded ↔ e.scope check_46977e581c83_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_46977e581c83_41 e = .yes ∧ e.office check_46977e581c83_41.handling = .yes ∧
      e.action check_46977e581c83_41.handling = .yes :=
  recorded_iff check_46977e581c83_41 e
example : tests check_46977e581c83_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第十六条（节选）　现有设置在城市道路规划红线范围内的化粪池，由产权所有人负责疏浚，保障畅通，并逐步迁出。
明列事项的承办核对
-/
def check_060a05c4725d_16 : Rule :=
  ⟨"现有设置在城市道路规划红线范围内的化粪池", .matter, "产权所有人负责疏浚，保障畅通，并逐步迁出"⟩
theorem rule_060a05c4725d_16 (e : Evidence) :
    review check_060a05c4725d_16 e = .recorded ↔ e.scope check_060a05c4725d_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_060a05c4725d_16 e = .yes ∧ e.office check_060a05c4725d_16.handling = .yes ∧
      e.action check_060a05c4725d_16.handling = .yes :=
  recorded_iff check_060a05c4725d_16 e
example : tests check_060a05c4725d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
