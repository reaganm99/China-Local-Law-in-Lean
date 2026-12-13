import LocalLaw.OpenSessions

/- 仅核对公开举行及所列会议信息的公开情况。适用的会议、必要性、决定与实际公开范围先由外部核实。
原文明示可以暂不公开有关议程时，仍查其余议程、日程、会议情况及明列的会期。
未列本项例外时只核对一般公开路径。旁听办法和其他事项另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OpenSessions

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十三条（节选）　市人民代表大会会议公开举行。市人民代表大会会议议程、日程和会议情况应当公开。
会议信息公开项目核对
-/
def check_ebd26707a46a_23 : Rule :=
  ⟨"市人民代表大会会议", false, false⟩
theorem rule_ebd26707a46a_23 (e : Evidence) :
    review check_ebd26707a46a_23 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_ebd26707a46a_23.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_ebd26707a46a_23.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_ebd26707a46a_23 e
example : tests check_ebd26707a46a_23 =
    [true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
