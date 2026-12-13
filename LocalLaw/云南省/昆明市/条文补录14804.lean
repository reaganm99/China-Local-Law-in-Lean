import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二十二条（节选）　车辆通过城市道路，应当遵守限载、限速、限高的规定。
主语或事项与履行记录
-/
def check_683f3652a228_22 : Rule :=
  ⟨"车辆通过城市道路，", .subject, "应当遵守限载、限速、限高的规定"⟩
theorem rule_683f3652a228_22 (e : Evidence) :
    review check_683f3652a228_22 e = .supports ↔ e.scope check_683f3652a228_22.lead = .yes ∧
      e.subject check_683f3652a228_22.lead = .yes ∧ frameMatches check_683f3652a228_22 e = .yes ∧ e.excepted = .no ∧
      found check_683f3652a228_22 e true = true ∧ found check_683f3652a228_22 e false = false :=
  support_iff check_683f3652a228_22 e
example : tests check_683f3652a228_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十八条（节选）　当事人应当接收、保管从现场清理的物品。
主语或事项与履行记录
-/
def check_fbea430a187b_58 : Rule :=
  ⟨"当事人", .subject, "应当接收、保管从现场清理的物品"⟩
theorem rule_fbea430a187b_58 (e : Evidence) :
    review check_fbea430a187b_58 e = .supports ↔ e.scope check_fbea430a187b_58.lead = .yes ∧
      e.subject check_fbea430a187b_58.lead = .yes ∧ frameMatches check_fbea430a187b_58 e = .yes ∧ e.excepted = .no ∧
      found check_fbea430a187b_58 e true = true ∧ found check_fbea430a187b_58 e false = false :=
  support_iff check_fbea430a187b_58 e
example : tests check_fbea430a187b_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
