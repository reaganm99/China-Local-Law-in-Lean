import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第十二条（节选）　确因保护和管理需要调整湿地公园总体规划，变更湿地公园范围，或者撤销已经建成的湿地公园的，由确认设立湿地公园的人民政府报告同级人民代表大会常务委员会。
明示前提的承办核对
-/
def check_c73f9a51d1e1_12 : Rule :=
  ⟨"确因保护和管理需要调整湿地公园总体规划，变更湿地公园范围，或者撤销已经建成的湿地公园的", .ifCase, "确认设立湿地公园的人民政府报告同级人民代表大会常务委员会"⟩
theorem rule_c73f9a51d1e1_12 (e : Evidence) :
    review check_c73f9a51d1e1_12 e = .recorded ↔ e.scope check_c73f9a51d1e1_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c73f9a51d1e1_12 e = .yes ∧ e.office check_c73f9a51d1e1_12.handling = .yes ∧
      e.action check_c73f9a51d1e1_12.handling = .yes :=
  recorded_iff check_c73f9a51d1e1_12 e
example : tests check_c73f9a51d1e1_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第八条（节选）　社区的设立、变更或者撤销，由区（市、县）人民政府决定，报同级人民代表大会常务委员会和市人民政府备案。
明列事项的承办核对
-/
def check_9eca3a134421_8 : Rule :=
  ⟨"社区的设立、变更或者撤销", .matter, "区（市、县）人民政府决定，报同级人民代表大会常务委员会和市人民政府备案"⟩
theorem rule_9eca3a134421_8 (e : Evidence) :
    review check_9eca3a134421_8 e = .recorded ↔ e.scope check_9eca3a134421_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9eca3a134421_8 e = .yes ∧ e.office check_9eca3a134421_8.handling = .yes ∧
      e.action check_9eca3a134421_8.handling = .yes :=
  recorded_iff check_9eca3a134421_8 e
example : tests check_9eca3a134421_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第八条（节选）　高新区内的建设用地，由高新区管委会根据市人民政府授权，依据国土空间总体规划以及年度计划，实行统一征收、开发、出让、管理。
明列事项的承办核对
-/
def check_fbb5fd33cf3d_8 : Rule :=
  ⟨"高新区内的建设用地", .matter, "高新区管委会根据市人民政府授权，依据国土空间总体规划以及年度计划，实行统一征收、开发、出让、管理"⟩
theorem rule_fbb5fd33cf3d_8 (e : Evidence) :
    review check_fbb5fd33cf3d_8 e = .recorded ↔ e.scope check_fbb5fd33cf3d_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fbb5fd33cf3d_8 e = .yes ∧ e.office check_fbb5fd33cf3d_8.handling = .yes ∧
      e.action check_fbb5fd33cf3d_8.handling = .yes :=
  recorded_iff check_fbb5fd33cf3d_8 e
example : tests check_fbb5fd33cf3d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
