import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第五条（节选）　乡镇人民代表大会每届任期五年，从本届乡镇人民代表大会举行第一次会议开始，到下届乡镇人民代表大会举行第一次会议为止。
每届会议任期起止核对
-/
def check_771f7932214d_5 : Rule := ⟨"乡镇人民代表大会", 5, "乡镇人民代表大会"⟩
theorem rule_771f7932214d_5 (x : Record) : review check_771f7932214d_5 x = .current ↔
    x.nominalYears = 5 ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_771f7932214d_5 x
example : tests check_771f7932214d_5 =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl

end LocalLaw.Supplement
