import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第十三条（节选）　市人民代表大会专门委员会或者市人大常委会工作委员会应当对市人大常委会作出的有关重大事项决议或者决定的贯彻执行情况进行检查，并向市人大常委会主任会议提出报告，必要时主任会议可以决定提请市人大常委会会议审议。
送交审议或审核与办理记录
-/
def check_d5224918ca12_13 : Rule :=
  ⟨"市人民代表大会专门委员会或者市人大常委会工作委员会应当对市人大常委会作出的有关重大事项决议或者决定的贯彻执行情况进行检查，并向市人大常委会主任会议提出报告，必要时主任会议可以决定", "提请", "市人大常委会会议", "审议", .review⟩
theorem rule_d5224918ca12_13 (e : Evidence) :
    review check_d5224918ca12_13 e = .confirmed ↔ e.scope check_d5224918ca12_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d5224918ca12_13.send = .yes ∧ e.recipient check_d5224918ca12_13.office = .yes ∧
      e.purpose check_d5224918ca12_13.act = .yes ∧ outcome check_d5224918ca12_13 e = .yes :=
  confirmed_iff check_d5224918ca12_13 e
example : tests check_d5224918ca12_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第八条（节选）　主任会议拟订常务委员会会议议程草案，提请常务委员会全体会议决定。
提请决定与决定记录
-/
def check_38835c5162f5_8 : Rule :=
  ⟨"主任会议拟订常务委员会会议议程草案，", "提请", "常务委员会全体会议", "决定", .decision⟩
theorem rule_38835c5162f5_8 (e : Evidence) :
    review check_38835c5162f5_8 e = .confirmed ↔ e.scope check_38835c5162f5_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_38835c5162f5_8.send = .yes ∧ e.recipient check_38835c5162f5_8.office = .yes ∧
      e.purpose check_38835c5162f5_8.act = .yes ∧ outcome check_38835c5162f5_8 e = .yes :=
  confirmed_iff check_38835c5162f5_8 e
example : tests check_38835c5162f5_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第三十条（节选）　供水价格由市水务局或者区供水行政主管部门拟定，经同级物价部门审核后，报同级人民政府批准。
报请批准或通过与结果记录
-/
def check_40a5d7374c2c_30 : Rule :=
  ⟨"供水价格由市水务局或者区供水行政主管部门拟定，经同级物价部门审核后，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_40a5d7374c2c_30 (e : Evidence) :
    review check_40a5d7374c2c_30 e = .confirmed ↔ e.scope check_40a5d7374c2c_30.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_40a5d7374c2c_30.send = .yes ∧ e.recipient check_40a5d7374c2c_30.office = .yes ∧
      e.purpose check_40a5d7374c2c_30.act = .yes ∧ outcome check_40a5d7374c2c_30 e = .yes :=
  confirmed_iff check_40a5d7374c2c_30 e
example : tests check_40a5d7374c2c_30 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第五十一条（节选）　地方性法规解释草案，由常务委员会法制工作机构研究拟订，由主任会议决定提请常务委员会会议审议。
送交审议或审核与办理记录
-/
def check_46784262d050_51 : Rule :=
  ⟨"地方性法规解释草案，由常务委员会法制工作机构研究拟订，由主任会议决定", "提请", "常务委员会会议", "审议", .review⟩
theorem rule_46784262d050_51 (e : Evidence) :
    review check_46784262d050_51 e = .confirmed ↔ e.scope check_46784262d050_51.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_46784262d050_51.send = .yes ∧ e.recipient check_46784262d050_51.office = .yes ∧
      e.purpose check_46784262d050_51.act = .yes ∧ outcome check_46784262d050_51 e = .yes :=
  confirmed_iff check_46784262d050_51 e
example : tests check_46784262d050_51 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
