import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三条（节选）　凡在本市市区内的一切单位和个人均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_06e405dce61d_3 : Rule :=
  ⟨"凡在本市市区内的一切单位和个人均", .subject, "须遵守本条例"⟩
theorem rule_06e405dce61d_3 (e : Evidence) :
    review check_06e405dce61d_3 e = .supports ↔ e.scope check_06e405dce61d_3.lead = .yes ∧
      e.subject check_06e405dce61d_3.lead = .yes ∧ frameMatches check_06e405dce61d_3 e = .yes ∧ e.excepted = .no ∧
      found check_06e405dce61d_3 e true = true ∧ found check_06e405dce61d_3 e false = false :=
  support_iff check_06e405dce61d_3 e
example : tests check_06e405dce61d_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二条（节选）　在本市行政区域内从事能源开发、利用、管理及其相关活动的单位和个人，均须遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_8cf206011961_2 : Rule :=
  ⟨"在本市行政区域内从事能源开发、利用、管理及其相关活动的单位和个人，均", .subject, "须遵守本条例"⟩
theorem rule_8cf206011961_2 (e : Evidence) :
    review check_8cf206011961_2 e = .supports ↔ e.scope check_8cf206011961_2.lead = .yes ∧
      e.subject check_8cf206011961_2.lead = .yes ∧ frameMatches check_8cf206011961_2 e = .yes ∧ e.excepted = .no ∧
      found check_8cf206011961_2 e true = true ∧ found check_8cf206011961_2 e false = false :=
  support_iff check_8cf206011961_2 e
example : tests check_8cf206011961_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
