import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第八条（节选）　乡镇人民代表大会每届任期五年，从本届乡镇人民代表大会举行第一次会议开始，到下一届乡镇人民代表大会举行第一次会议为止。
每届会议任期起止核对
-/
def check_1c91a4cc3275_8 : Rule := ⟨"乡镇人民代表大会", 5, "乡镇人民代表大会"⟩
theorem rule_1c91a4cc3275_8 (x : Record) : review check_1c91a4cc3275_8 x = .current ↔
    x.nominalYears = 5 ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_1c91a4cc3275_8 x
example : tests check_1c91a4cc3275_8 =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl

end LocalLaw.Supplement
