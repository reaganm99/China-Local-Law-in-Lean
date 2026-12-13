import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第三十条（节选）　临时占用道路停放机动车辆，应当统一规划、统一设置、统一管理。
主语或事项与履行记录
-/
def check_54e14f82404f_30 : Rule :=
  ⟨"临时占用道路停放机动车辆，", .subject, "应当统一规划、统一设置、统一管理"⟩
theorem rule_54e14f82404f_30 (e : Evidence) :
    review check_54e14f82404f_30 e = .supports ↔ e.scope check_54e14f82404f_30.lead = .yes ∧
      e.subject check_54e14f82404f_30.lead = .yes ∧ frameMatches check_54e14f82404f_30 e = .yes ∧ e.excepted = .no ∧
      found check_54e14f82404f_30 e true = true ∧ found check_54e14f82404f_30 e false = false :=
  support_iff check_54e14f82404f_30 e
example : tests check_54e14f82404f_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十六条（节选）　农民和农业生产经营组织进行农田开垦、耕地平整等活动或者使用非道路移动农业机械，应当采取保护性耕作方式，防治农业生产扬尘。
主语或事项与履行记录
-/
def check_6f3808e8ec6e_36 : Rule :=
  ⟨"农民和农业生产经营组织进行农田开垦、耕地平整等活动或者使用非道路移动农业机械，", .subject, "应当采取保护性耕作方式，防治农业生产扬尘"⟩
theorem rule_6f3808e8ec6e_36 (e : Evidence) :
    review check_6f3808e8ec6e_36 e = .supports ↔ e.scope check_6f3808e8ec6e_36.lead = .yes ∧
      e.subject check_6f3808e8ec6e_36.lead = .yes ∧ frameMatches check_6f3808e8ec6e_36 e = .yes ∧ e.excepted = .no ∧
      found check_6f3808e8ec6e_36 e true = true ∧ found check_6f3808e8ec6e_36 e false = false :=
  support_iff check_6f3808e8ec6e_36 e
example : tests check_6f3808e8ec6e_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
