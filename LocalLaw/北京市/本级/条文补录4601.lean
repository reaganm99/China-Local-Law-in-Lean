import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十二条（节选）　乡、民族乡、镇人民代表大会代表每届任期五年，从每届本级人民代表大会举行第一次会议开始，到下届本级人民代表大会举行第一次会议为止。
每届会议任期起止核对
-/
def check_e99c62bae113_42 : Rule := ⟨"乡、民族乡、镇人民代表大会代表", 5, "本级人民代表大会"⟩
theorem rule_e99c62bae113_42 (x : Record) : review check_e99c62bae113_42 x = .current ↔
    x.nominalYears = 5 ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_e99c62bae113_42 x
example : tests check_e99c62bae113_42 =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl

end LocalLaw.Supplement
