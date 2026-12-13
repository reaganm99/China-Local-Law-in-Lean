import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十九条（节选）　举报有功人员不愿意接受公开奖励的，应为其保密。
单字义务词与前件与履行记录
-/
def check_814abf84965b_29 : Rule :=
  ⟨"举报有功人员不愿意接受公开奖励的，", .condition, "应为其保密"⟩
theorem rule_814abf84965b_29 (e : Evidence) :
    review check_814abf84965b_29 e = .supports ↔ e.scope check_814abf84965b_29.lead = .yes ∧
      e.subject check_814abf84965b_29.lead = .yes ∧ frameMatches check_814abf84965b_29 e = .yes ∧ e.excepted = .no ∧
      found check_814abf84965b_29 e true = true ∧ found check_814abf84965b_29 e false = false :=
  support_iff check_814abf84965b_29 e
example : tests check_814abf84965b_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
