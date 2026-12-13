import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第七条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，接受监督。
主语或事项与履行记录
-/
def check_0b08bedcdc43_7 : Rule :=
  ⟨"常务委员会行使监督职权的情况，", .subject, "应当向本级人民代表大会报告，接受监督"⟩
theorem rule_0b08bedcdc43_7 (e : Evidence) :
    review check_0b08bedcdc43_7 e = .supports ↔ e.scope check_0b08bedcdc43_7.lead = .yes ∧
      e.subject check_0b08bedcdc43_7.lead = .yes ∧ frameMatches check_0b08bedcdc43_7 e = .yes ∧ e.excepted = .no ∧
      found check_0b08bedcdc43_7 e true = true ∧ found check_0b08bedcdc43_7 e false = false :=
  support_iff check_0b08bedcdc43_7 e
example : tests check_0b08bedcdc43_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十八条（节选）　从林区运出木材，必须持有县级以上人民政府林业主管部门核发的木材运输证件。
主语或事项与履行记录
-/
def check_16e65e9f344c_28 : Rule :=
  ⟨"从林区运出木材，", .subject, "必须持有县级以上人民政府林业主管部门核发的木材运输证件"⟩
theorem rule_16e65e9f344c_28 (e : Evidence) :
    review check_16e65e9f344c_28 e = .supports ↔ e.scope check_16e65e9f344c_28.lead = .yes ∧
      e.subject check_16e65e9f344c_28.lead = .yes ∧ frameMatches check_16e65e9f344c_28 e = .yes ∧ e.excepted = .no ∧
      found check_16e65e9f344c_28 e true = true ∧ found check_16e65e9f344c_28 e false = false :=
  support_iff check_16e65e9f344c_28 e
example : tests check_16e65e9f344c_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
