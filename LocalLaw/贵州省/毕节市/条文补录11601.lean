import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三十九条（节选）　城乡规划中涉及生态环境、自然资源和民族历史文化保护等对公共环境、公众利益可能产生重大影响，或者社会争议较大的建设项目，市、县（区）人民政府应当提请本级人民代表大会常务委员会审议。
送交审议或审核与办理记录
-/
def check_2022ca70e534_39 : Rule :=
  ⟨"城乡规划中涉及生态环境、自然资源和民族历史文化保护等对公共环境、公众利益可能产生重大影响，或者社会争议较大的建设项目，市、县（区）人民政府应当", "提请", "本级人民代表大会常务委员会", "审议", .review⟩
theorem rule_2022ca70e534_39 (e : Evidence) :
    review check_2022ca70e534_39 e = .confirmed ↔ e.scope check_2022ca70e534_39.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2022ca70e534_39.send = .yes ∧ e.recipient check_2022ca70e534_39.office = .yes ∧
      e.purpose check_2022ca70e534_39.act = .yes ∧ outcome check_2022ca70e534_39 e = .yes :=
  confirmed_iff check_2022ca70e534_39 e
example : tests check_2022ca70e534_39 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
