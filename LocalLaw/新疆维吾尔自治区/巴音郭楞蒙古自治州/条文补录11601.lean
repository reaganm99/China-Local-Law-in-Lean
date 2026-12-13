import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第十七条（节选）　常务委员会工作机构根据各方面的立法建议，统一研究、协调论证，提出立法规划草案和年度立法计划草案，提请常务委员会主任会议审议，按程序报请批准后，向社会公布。
送交审议或审核与办理记录
-/
def check_995ca5643240_17 : Rule :=
  ⟨"常务委员会工作机构根据各方面的立法建议，统一研究、协调论证，提出立法规划草案和年度立法计划草案，", "提请", "常务委员会主任会议", "审议", .review⟩
theorem rule_995ca5643240_17 (e : Evidence) :
    review check_995ca5643240_17 e = .confirmed ↔ e.scope check_995ca5643240_17.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_995ca5643240_17.send = .yes ∧ e.recipient check_995ca5643240_17.office = .yes ∧
      e.purpose check_995ca5643240_17.act = .yes ∧ outcome check_995ca5643240_17 e = .yes :=
  confirmed_iff check_995ca5643240_17 e
example : tests check_995ca5643240_17 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
