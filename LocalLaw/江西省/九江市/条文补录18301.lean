import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十六条（节选）　履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，事先须征得城市管理部门同意，并按照公安机关交通管理部门指定的时间、路线行驶。
单字义务词与前件与履行记录
-/
def check_b8255bb92e67_36 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，事先", .condition, "须征得城市管理部门同意，并按照公安机关交通管理部门指定的时间、路线行驶"⟩
theorem rule_b8255bb92e67_36 (e : Evidence) :
    review check_b8255bb92e67_36 e = .supports ↔ e.scope check_b8255bb92e67_36.lead = .yes ∧
      e.subject check_b8255bb92e67_36.lead = .yes ∧ frameMatches check_b8255bb92e67_36 e = .yes ∧ e.excepted = .no ∧
      found check_b8255bb92e67_36 e true = true ∧ found check_b8255bb92e67_36 e false = false :=
  support_iff check_b8255bb92e67_36 e
example : tests check_b8255bb92e67_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

end LocalLaw.Supplement
