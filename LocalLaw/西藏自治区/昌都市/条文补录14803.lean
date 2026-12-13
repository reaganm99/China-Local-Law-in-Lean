import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十五条（节选）　建筑垃圾消纳场所、中转场所应当按照规定设置遮挡围墙和车辆清洗设施，进出口的路面应硬化处理，在场地堆存的建筑垃圾应采用密闭式防尘网遮盖，防止尘土、污水污染环境。
主语或事项与履行记录
-/
def check_aca150766727_35 : Rule :=
  ⟨"建筑垃圾消纳场所、中转场所", .subject, "应当按照规定设置遮挡围墙和车辆清洗设施，进出口的路面应硬化处理，在场地堆存的建筑垃圾应采用密闭式防尘网遮盖，防止尘土、污水污染环境"⟩
theorem rule_aca150766727_35 (e : Evidence) :
    review check_aca150766727_35 e = .supports ↔ e.scope check_aca150766727_35.lead = .yes ∧
      e.subject check_aca150766727_35.lead = .yes ∧ frameMatches check_aca150766727_35 e = .yes ∧ e.excepted = .no ∧
      found check_aca150766727_35 e true = true ∧ found check_aca150766727_35 e false = false :=
  support_iff check_aca150766727_35 e
example : tests check_aca150766727_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第十条（节选）　各级爱卫会由同级政府有关部门组成，各成员单位应当在爱卫会的协调下，按照工作分工履行职责。
主语或事项与履行记录
-/
def check_3f81fb051c07_10 : Rule :=
  ⟨"各级爱卫会由同级政府有关部门组成，各成员单位", .subject, "应当在爱卫会的协调下，按照工作分工履行职责"⟩
theorem rule_3f81fb051c07_10 (e : Evidence) :
    review check_3f81fb051c07_10 e = .supports ↔ e.scope check_3f81fb051c07_10.lead = .yes ∧
      e.subject check_3f81fb051c07_10.lead = .yes ∧ frameMatches check_3f81fb051c07_10 e = .yes ∧ e.excepted = .no ∧
      found check_3f81fb051c07_10 e true = true ∧ found check_3f81fb051c07_10 e false = false :=
  support_iff check_3f81fb051c07_10 e
example : tests check_3f81fb051c07_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
