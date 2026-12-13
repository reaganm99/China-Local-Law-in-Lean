import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三条（节选）　乡、民族乡、镇人民代表大会每届任期五年，从本届人民代表大会举行第一次会议开始，到下届人民代表大会举行第一次会议为止。
每届会议任期起止核对
-/
def check_6407868738d0_3 : Rule := ⟨"乡、民族乡、镇人民代表大会", 5, "人民代表大会"⟩
theorem rule_6407868738d0_3 (x : Record) : review check_6407868738d0_3 x = .current ↔
    x.nominalYears = 5 ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_6407868738d0_3 x
example : tests check_6407868738d0_3 =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl

end LocalLaw.Supplement
