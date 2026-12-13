import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第十九条（节选）　风景区内因保护、开发或者管理确需建设的工程，由管委会根据风景区规划进行审核，经池州市人民政府审查后，依法报省人民政府建设行政主管部门审批。
送交审议或审核与办理记录
-/
def check_e398a73395eb_19 : Rule :=
  ⟨"风景区内因保护、开发或者管理确需建设的工程，由管委会根据风景区规划进行审核，经池州市人民政府审查后，依法", "报", "省人民政府建设行政主管部门", "审批", .review⟩
theorem rule_e398a73395eb_19 (e : Evidence) :
    review check_e398a73395eb_19 e = .confirmed ↔ e.scope check_e398a73395eb_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e398a73395eb_19.send = .yes ∧ e.recipient check_e398a73395eb_19.office = .yes ∧
      e.purpose check_e398a73395eb_19.act = .yes ∧ outcome check_e398a73395eb_19 e = .yes :=
  confirmed_iff check_e398a73395eb_19 e
example : tests check_e398a73395eb_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十三条（节选）　捐赠人单独捐赠的工程项目或者主要由捐赠人出资兴建的工程项目，可以由捐赠人提出工程项目的名称，由受赠人报县级以上人民政府批准。
报请批准或通过与结果记录
-/
def check_0cd88a91fe5b_13 : Rule :=
  ⟨"捐赠人单独捐赠的工程项目或者主要由捐赠人出资兴建的工程项目，可以由捐赠人提出工程项目的名称，由受赠人", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_0cd88a91fe5b_13 (e : Evidence) :
    review check_0cd88a91fe5b_13 e = .confirmed ↔ e.scope check_0cd88a91fe5b_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0cd88a91fe5b_13.send = .yes ∧ e.recipient check_0cd88a91fe5b_13.office = .yes ∧
      e.purpose check_0cd88a91fe5b_13.act = .yes ∧ outcome check_0cd88a91fe5b_13 e = .yes :=
  confirmed_iff check_0cd88a91fe5b_13 e
example : tests check_0cd88a91fe5b_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
