import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十二条（节选）　传统村落、民族村寨核心保护区应当整体保护，保持传统格局、历史风貌和空间尺度。
主语或事项与履行记录
-/
def check_d877b82cdf5d_22 : Rule :=
  ⟨"传统村落、民族村寨核心保护区", .subject, "应当整体保护，保持传统格局、历史风貌和空间尺度"⟩
theorem rule_d877b82cdf5d_22 (e : Evidence) :
    review check_d877b82cdf5d_22 e = .supports ↔ e.scope check_d877b82cdf5d_22.lead = .yes ∧
      e.subject check_d877b82cdf5d_22.lead = .yes ∧ frameMatches check_d877b82cdf5d_22 e = .yes ∧ e.excepted = .no ∧
      found check_d877b82cdf5d_22 e true = true ∧ found check_d877b82cdf5d_22 e false = false :=
  support_iff check_d877b82cdf5d_22 e
example : tests check_d877b82cdf5d_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十九条（节选）　餐饮服务业经营者从事生产经营活动，应当配备防鼠、防蝇、防尘、油烟净化等设施，保证生产经营的环境卫生。
主语或事项与履行记录
-/
def check_5dcd7165284e_19 : Rule :=
  ⟨"餐饮服务业经营者从事生产经营活动，", .subject, "应当配备防鼠、防蝇、防尘、油烟净化等设施，保证生产经营的环境卫生"⟩
theorem rule_5dcd7165284e_19 (e : Evidence) :
    review check_5dcd7165284e_19 e = .supports ↔ e.scope check_5dcd7165284e_19.lead = .yes ∧
      e.subject check_5dcd7165284e_19.lead = .yes ∧ frameMatches check_5dcd7165284e_19 e = .yes ∧ e.excepted = .no ∧
      found check_5dcd7165284e_19 e true = true ∧ found check_5dcd7165284e_19 e false = false :=
  support_iff check_5dcd7165284e_19 e
example : tests check_5dcd7165284e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
