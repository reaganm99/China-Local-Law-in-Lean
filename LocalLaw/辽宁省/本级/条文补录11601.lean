import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十四条（节选）　大会主席团交由省人民代表大会专门委员会在大会闭会后审议的代表议案，有关的专门委员会在大会闭会后两个月内提出对代表议案的审议意见的报告，由常务委员会主任会议决定，提请省人民代表大会常务委员会会议审议通过。
报请批准或通过与结果记录
-/
def check_a0b54798f6c9_14 : Rule :=
  ⟨"大会主席团交由省人民代表大会专门委员会在大会闭会后审议的代表议案，有关的专门委员会在大会闭会后两个月内提出对代表议案的审议意见的报告，由常务委员会主任会议决定，", "提请", "省人民代表大会常务委员会会议", "审议通过", .approval⟩
theorem rule_a0b54798f6c9_14 (e : Evidence) :
    review check_a0b54798f6c9_14 e = .confirmed ↔ e.scope check_a0b54798f6c9_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a0b54798f6c9_14.send = .yes ∧ e.recipient check_a0b54798f6c9_14.office = .yes ∧
      e.purpose check_a0b54798f6c9_14.act = .yes ∧ outcome check_a0b54798f6c9_14 e = .yes :=
  confirmed_iff check_a0b54798f6c9_14 e
example : tests check_a0b54798f6c9_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第四条（节选）　特定问题调查委员会主任委员、副主任委员和委员的人选，由主任会议在常务委员会组成人员和其他省人大代表中提名，提请常务委员会全体会议通过。
报请批准或通过与结果记录
-/
def check_8b1f4985a375_4 : Rule :=
  ⟨"特定问题调查委员会主任委员、副主任委员和委员的人选，由主任会议在常务委员会组成人员和其他省人大代表中提名，", "提请", "常务委员会全体会议", "通过", .approval⟩
theorem rule_8b1f4985a375_4 (e : Evidence) :
    review check_8b1f4985a375_4 e = .confirmed ↔ e.scope check_8b1f4985a375_4.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8b1f4985a375_4.send = .yes ∧ e.recipient check_8b1f4985a375_4.office = .yes ∧
      e.purpose check_8b1f4985a375_4.act = .yes ∧ outcome check_8b1f4985a375_4 e = .yes :=
  confirmed_iff check_8b1f4985a375_4 e
example : tests check_8b1f4985a375_4 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十条（节选）　改变或者撤销省人民代表大会常务委员会关于预算、决算的不适当的决议，撤销省人民政府关于预算、决算的不适当的决定和命令，交由各代表团审议后，提请大会全体会议表决。
交付表决与表决记录
-/
def check_43e1d2b81e64_40 : Rule :=
  ⟨"改变或者撤销省人民代表大会常务委员会关于预算、决算的不适当的决议，撤销省人民政府关于预算、决算的不适当的决定和命令，交由各代表团审议后，", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_43e1d2b81e64_40 (e : Evidence) :
    review check_43e1d2b81e64_40 e = .confirmed ↔ e.scope check_43e1d2b81e64_40.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_43e1d2b81e64_40.send = .yes ∧ e.recipient check_43e1d2b81e64_40.office = .yes ∧
      e.purpose check_43e1d2b81e64_40.act = .yes ∧ outcome check_43e1d2b81e64_40 e = .yes :=
  confirmed_iff check_43e1d2b81e64_40 e
example : tests check_43e1d2b81e64_40 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第十四条（节选）　地名意义较强的单位及综合性办公楼等大型建筑物命名、更名，由本单位或产权所有人提出申请，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_30a7c90e68c7_14 : Rule :=
  ⟨"地名意义较强的单位及综合性办公楼等大型建筑物命名、更名，由本单位或产权所有人提出申请，", "报", "市人民政府", "批准", .approval⟩
theorem rule_30a7c90e68c7_14 (e : Evidence) :
    review check_30a7c90e68c7_14 e = .confirmed ↔ e.scope check_30a7c90e68c7_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_30a7c90e68c7_14.send = .yes ∧ e.recipient check_30a7c90e68c7_14.office = .yes ∧
      e.purpose check_30a7c90e68c7_14.act = .yes ∧ outcome check_30a7c90e68c7_14 e = .yes :=
  confirmed_iff check_30a7c90e68c7_14 e
example : tests check_30a7c90e68c7_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
