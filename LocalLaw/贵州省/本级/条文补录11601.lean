import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十一条（节选）　市、州人民检察院检察长由本级人民代表大会选举和罢免，由省人民检察院检察长提请省人大常委会批准。
报请批准或通过与结果记录
-/
def check_9cd7689d1c35_11 : Rule :=
  ⟨"市、州人民检察院检察长由本级人民代表大会选举和罢免，由省人民检察院检察长", "提请", "省人大常委会", "批准", .approval⟩
theorem rule_9cd7689d1c35_11 (e : Evidence) :
    review check_9cd7689d1c35_11 e = .confirmed ↔ e.scope check_9cd7689d1c35_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9cd7689d1c35_11.send = .yes ∧ e.recipient check_9cd7689d1c35_11.office = .yes ∧
      e.purpose check_9cd7689d1c35_11.act = .yes ∧ outcome check_9cd7689d1c35_11 e = .yes :=
  confirmed_iff check_9cd7689d1c35_11 e
example : tests check_9cd7689d1c35_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第二十六条（节选）　对无法辨认的选票，在公开唱票、计票前经监票人认定，提交居民选举委员会审查。
送交审议或审核与办理记录
-/
def check_4b702b7d787b_26 : Rule :=
  ⟨"对无法辨认的选票，在公开唱票、计票前经监票人认定，", "提交", "居民选举委员会", "审查", .review⟩
theorem rule_4b702b7d787b_26 (e : Evidence) :
    review check_4b702b7d787b_26 e = .confirmed ↔ e.scope check_4b702b7d787b_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_4b702b7d787b_26.send = .yes ∧ e.recipient check_4b702b7d787b_26.office = .yes ∧
      e.purpose check_4b702b7d787b_26.act = .yes ∧ outcome check_4b702b7d787b_26 e = .yes :=
  confirmed_iff check_4b702b7d787b_26 e
example : tests check_4b702b7d787b_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_9c33de8baf07_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_9c33de8baf07_3 (e : Evidence) :
    review check_9c33de8baf07_3 e = .confirmed ↔ e.scope check_9c33de8baf07_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9c33de8baf07_3.send = .yes ∧ e.recipient check_9c33de8baf07_3.office = .yes ∧
      e.purpose check_9c33de8baf07_3.act = .yes ∧ outcome check_9c33de8baf07_3 e = .yes :=
  confirmed_iff check_9c33de8baf07_3 e
example : tests check_9c33de8baf07_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第六条（节选）　实行火葬及土葬改革地区的划定，由县级人民政府提出，经市、州人民政府同意，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_d2ece5196b79_6 : Rule :=
  ⟨"实行火葬及土葬改革地区的划定，由县级人民政府提出，经市、州人民政府同意，", "报", "省人民政府", "批准", .approval⟩
theorem rule_d2ece5196b79_6 (e : Evidence) :
    review check_d2ece5196b79_6 e = .confirmed ↔ e.scope check_d2ece5196b79_6.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d2ece5196b79_6.send = .yes ∧ e.recipient check_d2ece5196b79_6.office = .yes ∧
      e.purpose check_d2ece5196b79_6.act = .yes ∧ outcome check_d2ece5196b79_6 e = .yes :=
  confirmed_iff check_d2ece5196b79_6 e
example : tests check_d2ece5196b79_6 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十三条（节选）　殡葬设施的数量、布局规划由省人民政府民政部门提出，报省人民政府审批。
送交审议或审核与办理记录
-/
def check_d2ece5196b79_13 : Rule :=
  ⟨"殡葬设施的数量、布局规划由省人民政府民政部门提出，", "报", "省人民政府", "审批", .review⟩
theorem rule_d2ece5196b79_13 (e : Evidence) :
    review check_d2ece5196b79_13 e = .confirmed ↔ e.scope check_d2ece5196b79_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d2ece5196b79_13.send = .yes ∧ e.recipient check_d2ece5196b79_13.office = .yes ∧
      e.purpose check_d2ece5196b79_13.act = .yes ∧ outcome check_d2ece5196b79_13 e = .yes :=
  confirmed_iff check_d2ece5196b79_13 e
example : tests check_d2ece5196b79_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
