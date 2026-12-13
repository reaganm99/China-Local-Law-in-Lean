import Std

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国集会游行示威法》办法»

/- 原文
第十一条　经人民政府复议许可的集会、游行、示威，其负责人应持复议决定书到原作出决定的主管机关办理有关手续。
-/

/- 复议许可后的手续。复议许可后由负责人持复议决定书回原主管机关办理手续。 -/
def reconsiderationPermitProcedure (approvedUponReconsideration leaderUsesWrittenDecision filesWithOriginalAuthority : Bool) : Bool :=
  !(approvedUponReconsideration) || (leaderUsesWrittenDecision && filesWithOriginalAuthority)
theorem reconsiderationPermitProcedureRequired (leaderUsesWrittenDecision filesWithOriginalAuthority : Bool) :
    reconsiderationPermitProcedure true leaderUsesWrittenDecision filesWithOriginalAuthority = true ↔ leaderUsesWrittenDecision = true ∧ filesWithOriginalAuthority = true := by
  simp [reconsiderationPermitProcedure, Bool.and_eq_true]
example : reconsiderationPermitProcedure true true true = true := by decide
example : reconsiderationPermitProcedure true false true = false := by decide

/- 原文
第十六条　机场、火车站、重要码头、军事设施等场所及其周边距离十米内为不许可集会、游行、示威区域。
集会、游行、示威在国家机关、军事机关、广播电台、电视台等单位所在地举行或者经过的，主管机关为了维护秩序，可以在上述单位所在地周边五米至三百米内设置金黄色绳带和标牌的临时警戒线，未经人民警察许可，任何人不得逾越。
-/

/- 区域限制与警戒行政程序节选。明列场所以及法定周边范围不许可；其他所列所在地临时警戒线由主管机关为维护秩序设置，未经许可不得越过。 -/
def gatheringPermitExcluded (listedPlaceOrStatutoryBuffer : Bool) (outsidePermitExclusion : Bool) : Bool :=
  listedPlaceOrStatutoryBuffer && !outsidePermitExclusion
def temporaryCordonCrossingAllowed (legallySetCordon crossing policePermission : Bool) : Bool :=
  !(legallySetCordon && crossing) || policePermission
theorem temporaryCordonPermissionIff (policePermission : Bool) :
    temporaryCordonCrossingAllowed true true policePermission = true ↔ policePermission = true := by rfl
example : temporaryCordonCrossingAllowed true true true = true := by decide
example : temporaryCordonCrossingAllowed true true false = false := by decide
example : gatheringPermitExcluded true false = true := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国集会游行示威法》办法»
