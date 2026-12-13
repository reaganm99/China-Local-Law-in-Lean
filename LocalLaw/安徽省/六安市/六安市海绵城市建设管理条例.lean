import Std

/- 《六安市海绵城市建设管理条例》
六安市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-03
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
-/

namespace LocalLaw.«安徽省».«六安市».«六安市海绵城市建设管理条例»

/- 原文
第二十四条　建设、设计、施工、工程监理等单位违反本条例第十四条至第十八条规定，依据《中华人民共和国建筑法》《建设工程质量管理条例》等相关法律法规予以处罚。
-/

/- 第十四至十八条相关单位违法的处罚依据。建设、设计、施工、监理等相关单位违反指定区间条款时适用相关法律法规处罚 -/
def referToConstructionPenaltyLaw (coveredUnit violation : Bool) (article : Nat) : Bool :=
  coveredUnit && violation && (decide (14 ≤ article) && decide (article ≤ 18))

theorem outsideArticleRangeDoesNotTriggerReferral (article : Nat) (coveredUnit violation : Bool)
    (outside : article < 14 ∨ 18 < article) :
    referToConstructionPenaltyLaw coveredUnit violation article = false := by
  rcases outside with below | above
  · simp [referToConstructionPenaltyLaw, Nat.not_le_of_gt below]
  · simp [referToConstructionPenaltyLaw, Nat.not_le_of_gt above]

example : referToConstructionPenaltyLaw true true 18 = true := rfl
example : referToConstructionPenaltyLaw true true 19 = false := rfl

/- 原文
第二十五条　违反本条例第二十三条第一款第一项、第三项规定，由城市管理部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不采取补救措施或者造成严重后果的，按照下列规定处罚，并依法赔偿损失。
（一）危害市政道路和园林绿地中的海绵城市设施的，依据《城市道路管理条例》《六安市城市绿化条例》予以处罚；
（二）危害市政排水设施中的海绵城市设施的，依据《城镇排水与污水处理条例》予以处罚。
-/

/- 违反第二十三条第一款第一项或第三项时的补救和处罚条件。适用项下责令停止并限期补救；逾期未采取补救措施或造成严重后果时进入分项处罚并依法赔偿 -/
def spongeFacilityResponse (breachItemOne breachItemThree overdueWithoutRemedy
    seriousConsequences : Bool) : Bool × Bool :=
  let covered := breachItemOne || breachItemThree
  (covered, covered && (overdueWithoutRemedy || seriousConsequences))

theorem seriousConsequencesTriggerPenaltyAndCompensation
    (breachItemOne breachItemThree overdue serious : Bool)
    (covered : breachItemOne = true ∨ breachItemThree = true)
    (seriousProof : serious = true) :
    spongeFacilityResponse breachItemOne breachItemThree overdue serious = (true, true) := by
  rcases covered with first | third
  · simp [spongeFacilityResponse, first, seriousProof]
  · simp [spongeFacilityResponse, third, seriousProof]

example : spongeFacilityResponse false true false true = (true, true) := rfl
example : spongeFacilityResponse true false false false = (true, false) := rfl

end LocalLaw.«安徽省».«六安市».«六安市海绵城市建设管理条例»
