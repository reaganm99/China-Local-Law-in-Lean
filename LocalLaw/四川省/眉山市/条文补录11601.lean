import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四十一条（节选）　对公众利益、公共环境和历史、自然、文化遗产可能产生重大影响，或者社会争议较大的建设项目，应当报本级人民代表大会常务委员会审议，审议意见交本级人民政府处理。
送交审议或审核与办理记录
-/
def check_adfa622165bf_41 : Rule :=
  ⟨"对公众利益、公共环境和历史、自然、文化遗产可能产生重大影响，或者社会争议较大的建设项目，应当", "报", "本级人民代表大会常务委员会", "审议", .review⟩
theorem rule_adfa622165bf_41 (e : Evidence) :
    review check_adfa622165bf_41 e = .confirmed ↔ e.scope check_adfa622165bf_41.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_adfa622165bf_41.send = .yes ∧ e.recipient check_adfa622165bf_41.office = .yes ∧
      e.purpose check_adfa622165bf_41.act = .yes ∧ outcome check_adfa622165bf_41 e = .yes :=
  confirmed_iff check_adfa622165bf_41 e
example : tests check_adfa622165bf_41 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
