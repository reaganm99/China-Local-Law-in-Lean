import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十一条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等配建、增建的停车场、公共停车场，应当符合停车设施专项规划和有关标准规范。
主语或事项与履行记录
-/
def check_b2fa615ae99b_11 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等配建、增建的停车场、公共停车场，", .subject, "应当符合停车设施专项规划和有关标准规范"⟩
theorem rule_b2fa615ae99b_11 (e : Evidence) :
    review check_b2fa615ae99b_11 e = .supports ↔ e.scope check_b2fa615ae99b_11.lead = .yes ∧
      e.subject check_b2fa615ae99b_11.lead = .yes ∧ frameMatches check_b2fa615ae99b_11 e = .yes ∧ e.excepted = .no ∧
      found check_b2fa615ae99b_11 e true = true ∧ found check_b2fa615ae99b_11 e false = false :=
  support_iff check_b2fa615ae99b_11 e
example : tests check_b2fa615ae99b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
