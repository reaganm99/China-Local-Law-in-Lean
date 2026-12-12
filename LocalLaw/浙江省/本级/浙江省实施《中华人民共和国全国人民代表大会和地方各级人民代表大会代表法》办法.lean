import Std

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2016-05-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第十五条　县级以上的地方各级人民代表大会代表在本级人民代表大会会议期间，有权依法提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
县级以上的地方各级人民代表大会代表，根据本级人民代表大会或者本级人民代表大会常务委员会的决定，参加关于特定问题的调查委员会。
-/

/- 县级以上地方人大代表参与特定问题调查委员会。分别判断会议期间依法提议组织调查委员会的权利，以及根据本级人大或其常委会决定参加委员会的依据。 -/
def article15MayPropose (countyOrAbove inOwnSession lawfulProposal : Bool) : Bool :=
  countyOrAbove && inOwnSession && lawfulProposal

def article15MayParticipate (countyOrAbove ownCongressDecided ownStandingCommitteeDecided : Bool) : Bool :=
  countyOrAbove && (ownCongressDecided || ownStandingCommitteeDecided)

theorem article15_standing_committee_decision_outside_session :
    article15MayPropose true false true = false ∧
    article15MayParticipate true false true = true := by decide

example : article15MayPropose true true true = true := by decide
example : article15MayParticipate false false true = false := by decide

/- 原文
第三十条　对同时担任县级以上两级或者两级以上人民代表大会代表，实行逮捕、刑事审判或者采取法律规定的其他限制人身自由的措施，执行机关应当同时依法报经各该级人民代表大会主席团或者人民代表大会常务委员会许可。
-/

/- 同时担任两个以上县级以上层级代表的人员。覆盖逮捕、刑事审判及法律规定的其他限制人身自由措施。以各该级均已由主席团或常委会依法许可记录许可是否齐备。 -/
inductive Article30Measure where
  | arrest | criminalTrial | otherStatutoryRestriction | outsideScope

def article30RequiresPermission (levels : Nat) (measure : Article30Measure) : Bool :=
  decide (2 ≤ levels) && (match measure with
    | .outsideScope => false
    | _ => true)

def article30PermissionsComplete (permissionsByLevel : List Bool) (measure : Article30Measure) : Bool :=
  !article30RequiresPermission permissionsByLevel.length measure || permissionsByLevel.all id

theorem article30_one_permission_is_insufficient :
    article30PermissionsComplete [true, false] .criminalTrial = false := by decide

example : article30PermissionsComplete [true, true, true] .arrest = true := by decide
example : article30RequiresPermission 1 .otherStatutoryRestriction = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
