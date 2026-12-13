import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第十八条（节选）　市人大常委会主任会议提出的人事任免案，直接提请市人大常委会会议审议。
送交审议或审核与办理记录
-/
def check_ca8334b4bb06_18 : Rule :=
  ⟨"市人大常委会主任会议提出的人事任免案，直接", "提请", "市人大常委会会议", "审议", .review⟩
theorem rule_ca8334b4bb06_18 (e : Evidence) :
    review check_ca8334b4bb06_18 e = .confirmed ↔ e.scope check_ca8334b4bb06_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ca8334b4bb06_18.send = .yes ∧ e.recipient check_ca8334b4bb06_18.office = .yes ∧
      e.purpose check_ca8334b4bb06_18.act = .yes ∧ outcome check_ca8334b4bb06_18 e = .yes :=
  confirmed_iff check_ca8334b4bb06_18 e
example : tests check_ca8334b4bb06_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第五十四条（节选）　市人民代表大会会议期间，市人民代表大会常务委员会组成人员，市人民代表大会专门委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长提出辞职的，由主席团将其辞职请求交各代表团审议后，提交大会全体会议决定。
提请决定与决定记录
-/
def check_ba56b5dabdff_54 : Rule :=
  ⟨"市人民代表大会会议期间，市人民代表大会常务委员会组成人员，市人民代表大会专门委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长提出辞职的，由主席团将其辞职请求交各代表团审议后，", "提交", "大会全体会议", "决定", .decision⟩
theorem rule_ba56b5dabdff_54 (e : Evidence) :
    review check_ba56b5dabdff_54 e = .confirmed ↔ e.scope check_ba56b5dabdff_54.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_ba56b5dabdff_54.send = .yes ∧ e.recipient check_ba56b5dabdff_54.office = .yes ∧
      e.purpose check_ba56b5dabdff_54.act = .yes ∧ outcome check_ba56b5dabdff_54 e = .yes :=
  confirmed_iff check_ba56b5dabdff_54 e
example : tests check_ba56b5dabdff_54 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十二条（节选）　在河道、湖泊、渠道、水库等水利工程内设置或者改建、扩建排污口的，应当经水行政主管部门审核同意后，报环境保护行政主管部门批准。
报请批准或通过与结果记录
-/
def check_16ca5008cc00_12 : Rule :=
  ⟨"在河道、湖泊、渠道、水库等水利工程内设置或者改建、扩建排污口的，应当经水行政主管部门审核同意后，", "报", "环境保护行政主管部门", "批准", .approval⟩
theorem rule_16ca5008cc00_12 (e : Evidence) :
    review check_16ca5008cc00_12 e = .confirmed ↔ e.scope check_16ca5008cc00_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_16ca5008cc00_12.send = .yes ∧ e.recipient check_16ca5008cc00_12.office = .yes ∧
      e.purpose check_16ca5008cc00_12.act = .yes ∧ outcome check_16ca5008cc00_12 e = .yes :=
  confirmed_iff check_16ca5008cc00_12 e
example : tests check_16ca5008cc00_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
