import LocalLaw.OpenSessions

/- 仅核对公开举行及所列会议信息的公开情况。适用的会议、必要性、决定与实际公开范围先由外部核实。
原文明示可以暂不公开有关议程时，仍查其余议程、日程、会议情况及明列的会期。
未列本项例外时只核对一般公开路径。旁听办法和其他事项另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OpenSessions

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第十六条（节选）　常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。
会议公开和议程暂缓条件
-/
def check_10f051256158_16 : Rule :=
  ⟨"常务委员会会议", true, true⟩
theorem rule_10f051256158_16 (e : Evidence) :
    review check_10f051256158_16 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_10f051256158_16.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_10f051256158_16.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_10f051256158_16 e
example : tests check_10f051256158_16 =
    [true, false, false, false, false, false, false, true, false, false, false, false, false, false] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十一条（节选）　市人民代表大会会议公开举行。会议议程、日程和会议情况予以公开。
会议信息公开项目核对
-/
def check_4644d65bf309_21 : Rule :=
  ⟨"市人民代表大会会议", false, false⟩
theorem rule_4644d65bf309_21 (e : Evidence) :
    review check_4644d65bf309_21 {e with agenda := .relevantPartDelayed} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_4644d65bf309_21.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_4644d65bf309_21.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_4644d65bf309_21 e
example : tests check_4644d65bf309_21 =
    [true, false, false, true, false, false, false, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
