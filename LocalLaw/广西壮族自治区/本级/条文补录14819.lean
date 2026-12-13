import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十七条（节选）　开辟或者调整公共汽车、长途汽车的行驶路线或者车站，在城市道路范围内设置出租车临时停靠站点，应当征求社会公众意见。
主语或事项与履行记录
-/
def check_2ae4e0e4396f_27 : Rule :=
  ⟨"开辟或者调整公共汽车、长途汽车的行驶路线或者车站，在城市道路范围内设置出租车临时停靠站点，", .subject, "应当征求社会公众意见"⟩
theorem rule_2ae4e0e4396f_27 (e : Evidence) :
    review check_2ae4e0e4396f_27 e = .supports ↔ e.scope check_2ae4e0e4396f_27.lead = .yes ∧
      e.subject check_2ae4e0e4396f_27.lead = .yes ∧ frameMatches check_2ae4e0e4396f_27 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_27 e true = true ∧ found check_2ae4e0e4396f_27 e false = false :=
  support_iff check_2ae4e0e4396f_27 e
example : tests check_2ae4e0e4396f_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十四条（节选）　当事人应当接收、保管从现场清理的所属物品。
主语或事项与履行记录
-/
def check_2ae4e0e4396f_44 : Rule :=
  ⟨"当事人", .subject, "应当接收、保管从现场清理的所属物品"⟩
theorem rule_2ae4e0e4396f_44 (e : Evidence) :
    review check_2ae4e0e4396f_44 e = .supports ↔ e.scope check_2ae4e0e4396f_44.lead = .yes ∧
      e.subject check_2ae4e0e4396f_44.lead = .yes ∧ frameMatches check_2ae4e0e4396f_44 e = .yes ∧ e.excepted = .no ∧
      found check_2ae4e0e4396f_44 e true = true ∧ found check_2ae4e0e4396f_44 e false = false :=
  support_iff check_2ae4e0e4396f_44 e
example : tests check_2ae4e0e4396f_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
