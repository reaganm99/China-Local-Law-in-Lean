import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十七条（节选）　常务委员会决定接受辞职后，报下一次省人民代表大会会议备案。
备案报送与收件事实
-/
def check_5c39907991c8_47 : Rule :=
  ⟨"常务委员会决定接受辞职后，", "报", "下一次省人民代表大会会议", "备案", .filing⟩
theorem rule_5c39907991c8_47 (e : Evidence) :
    review check_5c39907991c8_47 e = .confirmed ↔ e.scope check_5c39907991c8_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5c39907991c8_47.send = .yes ∧ e.recipient check_5c39907991c8_47.office = .yes ∧
      e.purpose check_5c39907991c8_47.act = .yes ∧ outcome check_5c39907991c8_47 e = .yes :=
  confirmed_iff check_5c39907991c8_47 e
example : tests check_5c39907991c8_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第十四条（节选）　无法解决本地区供水需求确需跨区域调水的，所在地县级以上地方人民政府应当向上一级人民政府水行政主管部门提出，由调出地和调入地共同的上一级人民政府水行政主管部门商有关地方人民政府确定后，报本级人民政府批准后执行。
报请批准或通过与结果记录
-/
def check_0188c5294eeb_14 : Rule :=
  ⟨"无法解决本地区供水需求确需跨区域调水的，所在地县级以上地方人民政府应当向上一级人民政府水行政主管部门提出，由调出地和调入地共同的上一级人民政府水行政主管部门商有关地方人民政府确定后，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_0188c5294eeb_14 (e : Evidence) :
    review check_0188c5294eeb_14 e = .confirmed ↔ e.scope check_0188c5294eeb_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0188c5294eeb_14.send = .yes ∧ e.recipient check_0188c5294eeb_14.office = .yes ∧
      e.purpose check_0188c5294eeb_14.act = .yes ∧ outcome check_0188c5294eeb_14 e = .yes :=
  confirmed_iff check_0188c5294eeb_14 e
example : tests check_0188c5294eeb_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十七条（节选）　行政执法机关之间发生行政执法管辖争议的，依法协商解决；协商不一致的，提请共同的上一级行政机关决定。
提请决定与决定记录
-/
def check_10af3cef6da8_17 : Rule :=
  ⟨"行政执法机关之间发生行政执法管辖争议的，依法协商解决；协商不一致的，", "提请", "共同的上一级行政机关", "决定", .decision⟩
theorem rule_10af3cef6da8_17 (e : Evidence) :
    review check_10af3cef6da8_17 e = .confirmed ↔ e.scope check_10af3cef6da8_17.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_10af3cef6da8_17.send = .yes ∧ e.recipient check_10af3cef6da8_17.office = .yes ∧
      e.purpose check_10af3cef6da8_17.act = .yes ∧ outcome check_10af3cef6da8_17 e = .yes :=
  confirmed_iff check_10af3cef6da8_17 e
example : tests check_10af3cef6da8_17 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
