import LocalLaw.OpenSessions

/- 仅核对公开举行及所列会议信息的公开情况。适用的会议、必要性、决定与实际公开范围先由外部核实。
原文明示可以暂不公开有关议程时，仍查其余议程、日程、会议情况及明列的会期。
未列本项例外时只核对一般公开路径。旁听办法和其他事项另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OpenSessions

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十六条（节选）　常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。
会议公开和议程暂缓条件
-/
def check_ccd1be703674_16 : Rule :=
  ⟨"常务委员会会议", true, true⟩
theorem rule_ccd1be703674_16 (e : Evidence) :
    review check_ccd1be703674_16 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_ccd1be703674_16.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_ccd1be703674_16.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_ccd1be703674_16 e
example : tests check_ccd1be703674_16 =
    [true, false, false, false, false, false, false, true, false, false, false, false, false, false] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十九条（节选）　省人民代表大会会议公开举行。省人民代表大会会议议程、日程和会议情况予以公开。
会议信息公开项目核对
-/
def check_9e9f764b8b56_19 : Rule :=
  ⟨"省人民代表大会会议", false, false⟩
theorem rule_9e9f764b8b56_19 (e : Evidence) :
    review check_9e9f764b8b56_19 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_9e9f764b8b56_19.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_9e9f764b8b56_19.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_9e9f764b8b56_19 e
example : tests check_9e9f764b8b56_19 =
    [true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
