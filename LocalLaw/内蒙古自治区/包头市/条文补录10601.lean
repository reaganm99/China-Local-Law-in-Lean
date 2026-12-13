import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十五条（节选）　立法规划和立法计划在执行中需要调整的，由地方性法规案提案人提出报告，提请常务委员会主任会议决定。
明示前提的承办核对
-/
def check_3cb1c0258161_15 : Rule :=
  ⟨"立法规划和立法计划在执行中需要调整的", .ifCase, "地方性法规案提案人提出报告，提请常务委员会主任会议决定"⟩
theorem rule_3cb1c0258161_15 (e : Evidence) :
    review check_3cb1c0258161_15 e = .recorded ↔ e.scope check_3cb1c0258161_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3cb1c0258161_15 e = .yes ∧ e.office check_3cb1c0258161_15.handling = .yes ∧
      e.action check_3cb1c0258161_15.handling = .yes :=
  recorded_iff check_3cb1c0258161_15 e
example : tests check_3cb1c0258161_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十七条（节选）　常务委员会会议第二次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于地方性法规草案审议结果的报告，由分组会议或者全体会议对地方性法规草案修改稿进行审议。
明列事项的承办核对
-/
def check_3cb1c0258161_37 : Rule :=
  ⟨"常务委员会会议第二次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于地方性法规草案审议结果的报告", .matter, "分组会议或者全体会议对地方性法规草案修改稿进行审议"⟩
theorem rule_3cb1c0258161_37 (e : Evidence) :
    review check_3cb1c0258161_37 e = .recorded ↔ e.scope check_3cb1c0258161_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3cb1c0258161_37 e = .yes ∧ e.office check_3cb1c0258161_37.handling = .yes ∧
      e.action check_3cb1c0258161_37.handling = .yes :=
  recorded_iff check_3cb1c0258161_37 e
example : tests check_3cb1c0258161_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十八条（节选）　常务委员会会议第三次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于地方性法规草案修改稿修改情况的报告，由分组会议对地方性法规草案第二次修改稿进行审议。
明列事项的承办核对
-/
def check_3cb1c0258161_38 : Rule :=
  ⟨"常务委员会会议第三次审议地方性法规案，在全体会议上听取市人民代表大会法制委员会关于地方性法规草案修改稿修改情况的报告", .matter, "分组会议对地方性法规草案第二次修改稿进行审议"⟩
theorem rule_3cb1c0258161_38 (e : Evidence) :
    review check_3cb1c0258161_38 e = .recorded ↔ e.scope check_3cb1c0258161_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3cb1c0258161_38 e = .yes ∧ e.office check_3cb1c0258161_38.handling = .yes ∧
      e.action check_3cb1c0258161_38.handling = .yes :=
  recorded_iff check_3cb1c0258161_38 e
example : tests check_3cb1c0258161_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三十七条（节选）　接管的供水设施，由供水主管部门委托符合条件的供水单位经营。
明列事项的承办核对
-/
def check_dd076b7da067_37 : Rule :=
  ⟨"接管的供水设施", .matter, "供水主管部门委托符合条件的供水单位经营"⟩
theorem rule_dd076b7da067_37 (e : Evidence) :
    review check_dd076b7da067_37 e = .recorded ↔ e.scope check_dd076b7da067_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dd076b7da067_37 e = .yes ∧ e.office check_dd076b7da067_37.handling = .yes ∧
      e.action check_dd076b7da067_37.handling = .yes :=
  recorded_iff check_dd076b7da067_37 e
example : tests check_dd076b7da067_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十一条（节选）　具有重要地理方位意义的住宅区、楼宇的命名、更名，由市、旗县区人民政府住房城乡建设部门征求同级人民政府地名行政主管部门的意见后批准。
明列事项的承办核对
-/
def check_be39493878b4_11 : Rule :=
  ⟨"具有重要地理方位意义的住宅区、楼宇的命名、更名", .matter, "市、旗县区人民政府住房城乡建设部门征求同级人民政府地名行政主管部门的意见后批准"⟩
theorem rule_be39493878b4_11 (e : Evidence) :
    review check_be39493878b4_11 e = .recorded ↔ e.scope check_be39493878b4_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_be39493878b4_11 e = .yes ∧ e.office check_be39493878b4_11.handling = .yes ∧
      e.action check_be39493878b4_11.handling = .yes :=
  recorded_iff check_be39493878b4_11 e
example : tests check_be39493878b4_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
