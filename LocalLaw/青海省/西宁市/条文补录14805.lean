import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第三十四条（节选）　运载液体、散装货物和垃圾的车辆应当装载适量，密闭运输，按规定倾倒。
主语或事项与履行记录
-/
def check_c1b654bc03ab_34 : Rule :=
  ⟨"运载液体、散装货物和垃圾的车辆", .subject, "应当装载适量，密闭运输，按规定倾倒"⟩
theorem rule_c1b654bc03ab_34 (e : Evidence) :
    review check_c1b654bc03ab_34 e = .supports ↔ e.scope check_c1b654bc03ab_34.lead = .yes ∧
      e.subject check_c1b654bc03ab_34.lead = .yes ∧ frameMatches check_c1b654bc03ab_34 e = .yes ∧ e.excepted = .no ∧
      found check_c1b654bc03ab_34 e true = true ∧ found check_c1b654bc03ab_34 e false = false :=
  support_iff check_c1b654bc03ab_34 e
example : tests check_c1b654bc03ab_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
