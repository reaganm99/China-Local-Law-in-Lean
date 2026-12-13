import LocalLaw.OpenSessions

/- 仅核对公开举行及所列会议信息的公开情况。适用的会议、必要性、决定与实际公开范围先由外部核实。
原文明示可以暂不公开有关议程时，仍查其余议程、日程、会议情况及明列的会期。
未列本项例外时只核对一般公开路径。旁听办法和其他事项另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OpenSessions

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十三条（节选）　常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。
会议公开和议程暂缓条件
-/
def check_b034799a37f9_13 : Rule :=
  ⟨"常务委员会会议", true, true⟩
theorem rule_b034799a37f9_13 (e : Evidence) :
    review check_b034799a37f9_13 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_b034799a37f9_13.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_b034799a37f9_13.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_b034799a37f9_13 e
example : tests check_b034799a37f9_13 =
    [true, false, false, false, false, false, false, true, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
