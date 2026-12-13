import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十三条（节选）　责任区的具体范围和责任要求，由县（市）区城市管理部门书面告知责任人并与其签订市容和环境卫生责任书。
明列事项的承办核对
-/
def check_de04d8fbddfd_13 : Rule :=
  ⟨"责任区的具体范围和责任要求", .matter, "县（市）区城市管理部门书面告知责任人并与其签订市容和环境卫生责任书"⟩
theorem rule_de04d8fbddfd_13 (e : Evidence) :
    review check_de04d8fbddfd_13 e = .recorded ↔ e.scope check_de04d8fbddfd_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de04d8fbddfd_13 e = .yes ∧ e.office check_de04d8fbddfd_13.handling = .yes ∧
      e.action check_de04d8fbddfd_13.handling = .yes :=
  recorded_iff check_de04d8fbddfd_13 e
example : tests check_de04d8fbddfd_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第十九条（节选）　现有设置在城市道路规划红线范围内的化粪池，由产权所有人负责疏浚，保障畅通，并逐步迁出或改造。
明列事项的承办核对
-/
def check_bf2c6b460b4e_19 : Rule :=
  ⟨"现有设置在城市道路规划红线范围内的化粪池", .matter, "产权所有人负责疏浚，保障畅通，并逐步迁出或改造"⟩
theorem rule_bf2c6b460b4e_19 (e : Evidence) :
    review check_bf2c6b460b4e_19 e = .recorded ↔ e.scope check_bf2c6b460b4e_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf2c6b460b4e_19 e = .yes ∧ e.office check_bf2c6b460b4e_19.handling = .yes ∧
      e.action check_bf2c6b460b4e_19.handling = .yes :=
  recorded_iff check_bf2c6b460b4e_19 e
example : tests check_bf2c6b460b4e_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第七条（节选）　国家所有的水工程的管理和保护范围，由市、县（区）水行政主管部门依据有关规定标准提出方案，报同级人民政府划定。
明列事项的承办核对
-/
def check_5f508ca6ec35_7 : Rule :=
  ⟨"国家所有的水工程的管理和保护范围", .matter, "市、县（区）水行政主管部门依据有关规定标准提出方案，报同级人民政府划定"⟩
theorem rule_5f508ca6ec35_7 (e : Evidence) :
    review check_5f508ca6ec35_7 e = .recorded ↔ e.scope check_5f508ca6ec35_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5f508ca6ec35_7 e = .yes ∧ e.office check_5f508ca6ec35_7.handling = .yes ∧
      e.action check_5f508ca6ec35_7.handling = .yes :=
  recorded_iff check_5f508ca6ec35_7 e
example : tests check_5f508ca6ec35_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
