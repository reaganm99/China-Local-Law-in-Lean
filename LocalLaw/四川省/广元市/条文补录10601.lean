import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十二条（节选）　编制年度立法计划，由常务委员会法制工作委员会征求有关的专门委员会、市人民政府及有关部门的意见，形成立法计划草案。
明列事项的承办核对
-/
def check_b6c931c2d55c_12 : Rule :=
  ⟨"编制年度立法计划", .matter, "常务委员会法制工作委员会征求有关的专门委员会、市人民政府及有关部门的意见，形成立法计划草案"⟩
theorem rule_b6c931c2d55c_12 (e : Evidence) :
    review check_b6c931c2d55c_12 e = .recorded ↔ e.scope check_b6c931c2d55c_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6c931c2d55c_12 e = .yes ∧ e.office check_b6c931c2d55c_12.handling = .yes ∧
      e.action check_b6c931c2d55c_12.handling = .yes :=
  recorded_iff check_b6c931c2d55c_12 e
example : tests check_b6c931c2d55c_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十九条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会审议意见，由分组会议重点对法规草案的合法性、适当性、必要性、可行性以及如何进行修改完善等进行审议。
明列事项的承办核对
-/
def check_b6c931c2d55c_39 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关的专门委员会审议意见", .matter, "分组会议重点对法规草案的合法性、适当性、必要性、可行性以及如何进行修改完善等进行审议"⟩
theorem rule_b6c931c2d55c_39 (e : Evidence) :
    review check_b6c931c2d55c_39 e = .recorded ↔ e.scope check_b6c931c2d55c_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6c931c2d55c_39 e = .yes ∧ e.office check_b6c931c2d55c_39.handling = .yes ∧
      e.action check_b6c931c2d55c_39.handling = .yes :=
  recorded_iff check_b6c931c2d55c_39 e
example : tests check_b6c931c2d55c_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十一条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况和主要问题的报告，由分组会议进一步审议。
明列事项的承办核对
-/
def check_b6c931c2d55c_41 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取法制委员会关于地方性法规草案修改情况和主要问题的报告", .matter, "分组会议进一步审议"⟩
theorem rule_b6c931c2d55c_41 (e : Evidence) :
    review check_b6c931c2d55c_41 e = .recorded ↔ e.scope check_b6c931c2d55c_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6c931c2d55c_41 e = .yes ∧ e.office check_b6c931c2d55c_41.handling = .yes ∧
      e.action check_b6c931c2d55c_41.handling = .yes :=
  recorded_iff check_b6c931c2d55c_41 e
example : tests check_b6c931c2d55c_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十二条（节选）　饮用水水源保护区的划定，由市、县区人民政府按照国家《饮用水水源保护区划分技术规范》要求提出划定方案，报省人民政府批准。
明列事项的承办核对
-/
def check_8c227f46cd81_12 : Rule :=
  ⟨"饮用水水源保护区的划定", .matter, "市、县区人民政府按照国家《饮用水水源保护区划分技术规范》要求提出划定方案，报省人民政府批准"⟩
theorem rule_8c227f46cd81_12 (e : Evidence) :
    review check_8c227f46cd81_12 e = .recorded ↔ e.scope check_8c227f46cd81_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c227f46cd81_12 e = .yes ∧ e.office check_8c227f46cd81_12.handling = .yes ∧
      e.action check_8c227f46cd81_12.handling = .yes :=
  recorded_iff check_8c227f46cd81_12 e
example : tests check_8c227f46cd81_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十六条（节选）　饮用水水源保护区范围确需调整的，由原报批机关组织相关部门、行业专家对调整或者取消的必要性、可行性进行论证，并及时提出重新划定或者调整的方案，按照规定程序申报批准。
明示前提的承办核对
-/
def check_8c227f46cd81_16 : Rule :=
  ⟨"饮用水水源保护区范围确需调整的", .ifCase, "原报批机关组织相关部门、行业专家对调整或者取消的必要性、可行性进行论证，并及时提出重新划定或者调整的方案，按照规定程序申报批准"⟩
theorem rule_8c227f46cd81_16 (e : Evidence) :
    review check_8c227f46cd81_16 e = .recorded ↔ e.scope check_8c227f46cd81_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c227f46cd81_16 e = .yes ∧ e.office check_8c227f46cd81_16.handling = .yes ∧
      e.action check_8c227f46cd81_16.handling = .yes :=
  recorded_iff check_8c227f46cd81_16 e
example : tests check_8c227f46cd81_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
