import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十二条（节选）　在市区运输施工物料、渣土、建筑垃圾、生活垃圾、餐厨垃圾等散体、流体物质的货运车辆应当密封、包扎、覆盖，避免泄漏、遗撒。
主语或事项与履行记录
-/
def check_9c5f62fb3172_22 : Rule :=
  ⟨"在市区运输施工物料、渣土、建筑垃圾、生活垃圾、餐厨垃圾等散体、流体物质的货运车辆", .subject, "应当密封、包扎、覆盖，避免泄漏、遗撒"⟩
theorem rule_9c5f62fb3172_22 (e : Evidence) :
    review check_9c5f62fb3172_22 e = .supports ↔ e.scope check_9c5f62fb3172_22.lead = .yes ∧
      e.subject check_9c5f62fb3172_22.lead = .yes ∧ frameMatches check_9c5f62fb3172_22 e = .yes ∧ e.excepted = .no ∧
      found check_9c5f62fb3172_22 e true = true ∧ found check_9c5f62fb3172_22 e false = false :=
  support_iff check_9c5f62fb3172_22 e
example : tests check_9c5f62fb3172_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第十七条（节选）　城市绿化应当培育和引进适应本地自然环境的植物品种，合理配置植物，适量增植常绿品种，鼓励发展菊花园艺，提高市花、市树的覆盖率。
主语或事项与履行记录
-/
def check_025ff1eca78b_17 : Rule :=
  ⟨"城市绿化", .subject, "应当培育和引进适应本地自然环境的植物品种，合理配置植物，适量增植常绿品种，鼓励发展菊花园艺，提高市花、市树的覆盖率"⟩
theorem rule_025ff1eca78b_17 (e : Evidence) :
    review check_025ff1eca78b_17 e = .supports ↔ e.scope check_025ff1eca78b_17.lead = .yes ∧
      e.subject check_025ff1eca78b_17.lead = .yes ∧ frameMatches check_025ff1eca78b_17 e = .yes ∧ e.excepted = .no ∧
      found check_025ff1eca78b_17 e true = true ∧ found check_025ff1eca78b_17 e false = false :=
  support_iff check_025ff1eca78b_17 e
example : tests check_025ff1eca78b_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
