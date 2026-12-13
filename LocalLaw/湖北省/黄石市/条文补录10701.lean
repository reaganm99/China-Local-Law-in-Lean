import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第十一条（节选）　编制或者修改控制性详细规划以及道路、绿地、水系、排水防涝、绿色建筑等相关专项规划，应当与海绵城市专项规划相衔接。
主语或事项与履行记录
-/
def check_1dc2b558c1ff_11 : Rule :=
  ⟨"编制或者修改控制性详细规划以及道路、绿地、水系、排水防涝、绿色建筑等相关专项规划，", .subject, "应当与海绵城市专项规划相衔接"⟩
theorem rule_1dc2b558c1ff_11 (e : Evidence) :
    review check_1dc2b558c1ff_11 e = .supports ↔ e.scope check_1dc2b558c1ff_11.lead = .yes ∧
      e.subject check_1dc2b558c1ff_11.lead = .yes ∧ frameMatches check_1dc2b558c1ff_11 e = .yes ∧ e.excepted = .no ∧
      found check_1dc2b558c1ff_11 e true = true ∧ found check_1dc2b558c1ff_11 e false = false :=
  support_iff check_1dc2b558c1ff_11 e
example : tests check_1dc2b558c1ff_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
