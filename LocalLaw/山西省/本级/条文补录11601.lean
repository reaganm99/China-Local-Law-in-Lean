import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第四十九条（节选）　选区投票结束后，在选举工作组主持下，将投票人数和收回选票数加以核对，计出有效票数、无效票数，作出记录，计票结果由监票人、计票人签字，于当日向选民公布，并上报选举委员会审核。
送交审议或审核与办理记录
-/
def check_4d4f4eb0ccae_49 : Rule :=
  ⟨"选区投票结束后，在选举工作组主持下，将投票人数和收回选票数加以核对，计出有效票数、无效票数，作出记录，计票结果由监票人、计票人签字，于当日向选民公布，并", "上报", "选举委员会", "审核", .review⟩
theorem rule_4d4f4eb0ccae_49 (e : Evidence) :
    review check_4d4f4eb0ccae_49 e = .confirmed ↔ e.scope check_4d4f4eb0ccae_49.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_4d4f4eb0ccae_49.send = .yes ∧ e.recipient check_4d4f4eb0ccae_49.office = .yes ∧
      e.purpose check_4d4f4eb0ccae_49.act = .yes ∧ outcome check_4d4f4eb0ccae_49 e = .yes :=
  confirmed_iff check_4d4f4eb0ccae_49 e
example : tests check_4d4f4eb0ccae_49 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第七十八条（节选）　省人民代表大会常务委员会法制工作委员会应当对依照本条例第七十七条规定提出的立法解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_5801dd930fe3_78 : Rule :=
  ⟨"省人民代表大会常务委员会法制工作委员会应当对依照本条例第七十七条规定提出的立法解释要求进行审查，认为有必要解释的，应当拟订解释草案，由主任会议", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_5801dd930fe3_78 (e : Evidence) :
    review check_5801dd930fe3_78 e = .confirmed ↔ e.scope check_5801dd930fe3_78.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5801dd930fe3_78.send = .yes ∧ e.recipient check_5801dd930fe3_78.office = .yes ∧
      e.purpose check_5801dd930fe3_78.act = .yes ∧ outcome check_5801dd930fe3_78 e = .yes :=
  confirmed_iff check_5801dd930fe3_78 e
example : tests check_5801dd930fe3_78 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第十八条（节选）　制定和修改村民自治章程、村规民约，应当征求村民的意见，经村民会议通过，并报乡（镇）人民政府备案。
备案报送与收件事实
-/
def check_496b186005d9_18 : Rule :=
  ⟨"制定和修改村民自治章程、村规民约，应当征求村民的意见，经村民会议通过，并", "报", "乡（镇）人民政府", "备案", .filing⟩
theorem rule_496b186005d9_18 (e : Evidence) :
    review check_496b186005d9_18 e = .confirmed ↔ e.scope check_496b186005d9_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_496b186005d9_18.send = .yes ∧ e.recipient check_496b186005d9_18.office = .yes ∧
      e.purpose check_496b186005d9_18.act = .yes ∧ outcome check_496b186005d9_18 e = .yes :=
  confirmed_iff check_496b186005d9_18 e
example : tests check_496b186005d9_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
