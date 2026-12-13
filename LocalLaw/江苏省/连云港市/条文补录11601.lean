import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第十九条（节选）　立法计划在执行过程中需要调整的，市人民政府或者有关专门委员会、常务委员会工作机构提出报告，由法制工作委员会会同有关方面研究后，提请主任会议决定，并及时书面报送省人民代表大会常务委员会。
提请决定与决定记录
-/
def check_f3d48d5c2350_19 : Rule :=
  ⟨"立法计划在执行过程中需要调整的，市人民政府或者有关专门委员会、常务委员会工作机构提出报告，由法制工作委员会会同有关方面研究后，", "提请", "主任会议", "决定", .decision⟩
theorem rule_f3d48d5c2350_19 (e : Evidence) :
    review check_f3d48d5c2350_19 e = .confirmed ↔ e.scope check_f3d48d5c2350_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f3d48d5c2350_19.send = .yes ∧ e.recipient check_f3d48d5c2350_19.office = .yes ∧
      e.purpose check_f3d48d5c2350_19.act = .yes ∧ outcome check_f3d48d5c2350_19 e = .yes :=
  confirmed_iff check_f3d48d5c2350_19 e
example : tests check_f3d48d5c2350_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
