import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十四条（节选）　新建、改建、扩建建筑物配建停车场、公共停车场，设置临时公共停车场，应当符合停车设施专项规划和有关标准规范。
主语或事项与履行记录
-/
def check_5ddcb8b48d9d_14 : Rule :=
  ⟨"新建、改建、扩建建筑物配建停车场、公共停车场，设置临时公共停车场，", .subject, "应当符合停车设施专项规划和有关标准规范"⟩
theorem rule_5ddcb8b48d9d_14 (e : Evidence) :
    review check_5ddcb8b48d9d_14 e = .supports ↔ e.scope check_5ddcb8b48d9d_14.lead = .yes ∧
      e.subject check_5ddcb8b48d9d_14.lead = .yes ∧ frameMatches check_5ddcb8b48d9d_14 e = .yes ∧ e.excepted = .no ∧
      found check_5ddcb8b48d9d_14 e true = true ∧ found check_5ddcb8b48d9d_14 e false = false :=
  support_iff check_5ddcb8b48d9d_14 e
example : tests check_5ddcb8b48d9d_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
