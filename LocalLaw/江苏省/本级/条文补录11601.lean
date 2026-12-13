import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十八条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会书面提出辞职，由主席团提请大会全体会议决定。
提请决定与决定记录
-/
def check_b2708d2804de_18 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，可以向本级人民代表大会书面提出辞职，由主席团", "提请", "大会全体会议", "决定", .decision⟩
theorem rule_b2708d2804de_18 (e : Evidence) :
    review check_b2708d2804de_18 e = .confirmed ↔ e.scope check_b2708d2804de_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b2708d2804de_18.send = .yes ∧ e.recipient check_b2708d2804de_18.office = .yes ∧
      e.purpose check_b2708d2804de_18.act = .yes ∧ outcome check_b2708d2804de_18 e = .yes :=
  confirmed_iff check_b2708d2804de_18 e
example : tests check_b2708d2804de_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第十九条（节选）　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职，由主席团提请大会全体会议决定。
提请决定与决定记录
-/
def check_b2708d2804de_19 : Rule :=
  ⟨"乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职，由主席团", "提请", "大会全体会议", "决定", .decision⟩
theorem rule_b2708d2804de_19 (e : Evidence) :
    review check_b2708d2804de_19 e = .confirmed ↔ e.scope check_b2708d2804de_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b2708d2804de_19.send = .yes ∧ e.recipient check_b2708d2804de_19.office = .yes ∧
      e.purpose check_b2708d2804de_19.act = .yes ∧ outcome check_b2708d2804de_19 e = .yes :=
  confirmed_iff check_b2708d2804de_19 e
example : tests check_b2708d2804de_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第四十七条（节选）　社会保险监督委员会的职责、组成人员产生办法、任期、议事规则等由其章程规定，并报统筹地区人民政府批准。
报请批准或通过与结果记录
-/
def check_c4ffbea6240c_47 : Rule :=
  ⟨"社会保险监督委员会的职责、组成人员产生办法、任期、议事规则等由其章程规定，并", "报", "统筹地区人民政府", "批准", .approval⟩
theorem rule_c4ffbea6240c_47 (e : Evidence) :
    review check_c4ffbea6240c_47 e = .confirmed ↔ e.scope check_c4ffbea6240c_47.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c4ffbea6240c_47.send = .yes ∧ e.recipient check_c4ffbea6240c_47.office = .yes ∧
      e.purpose check_c4ffbea6240c_47.act = .yes ∧ outcome check_c4ffbea6240c_47 e = .yes :=
  confirmed_iff check_c4ffbea6240c_47 e
example : tests check_c4ffbea6240c_47 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
