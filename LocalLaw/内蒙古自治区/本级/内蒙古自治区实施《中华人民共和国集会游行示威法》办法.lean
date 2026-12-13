import Std

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
内蒙古自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d90a6017ee
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国集会游行示威法》办法»

/- 原文
第五条　集会、游行、示威的主管机关，是集会、游行、示威举行地的城市公安分局、旗、县(市)公安局；游行、示威路线经过两个以上旗、县(市)、区的，由所经过的旗、县、市、区的共同上一级公安机关主管。
-/

/- 跨行政区路线的主管机关。集会由举行地主管；游行、示威路线经过两个以上列举行政区时，由共同上一级公安机关主管。 -/
inductive EventKind where
  | assembly | procession | demonstration

inductive Competence where
  | localOffice | commonSuperior
  deriving DecidableEq

def eventCompetence (kind : EventKind) (districts : Nat) : Competence :=
  match kind with
  | .assembly => .localOffice
  | .procession | .demonstration =>
    if 2 ≤ districts then .commonSuperior else .localOffice

theorem routeAuthorityAtTwo (districts : Nat) (h : 2 ≤ districts) :
    eventCompetence .procession districts = .commonSuperior ∧
    eventCompetence .demonstration districts = .commonSuperior := by
  simp [eventCompetence, h]

example : eventCompetence .procession 1 = .localOffice := by decide
example : eventCompetence .demonstration 2 = .commonSuperior := by decide
example : eventCompetence .assembly 2 = .localOffice := by decide

/- 原文
第七条　举行集会、游行、示威必须有负责人。负责人有两人以上的，应确定一人为主要负责人。负责人代表集会、游行、示威群体提出申请或者复议申请，组织集会、游行、示威，负责维持秩序，并依法对群体行为承担责任。
-/

/- 负责人配置。至少有一名负责人；有两人以上时须从中确定一名主要负责人。 -/
def organizerArrangement (organizers designatedLeads : Nat) : Prop :=
  1 ≤ organizers ∧ (2 ≤ organizers → designatedLeads = 1)

theorem multipleOrganizersRequireOneLead (organizers designatedLeads : Nat)
    (h : 2 ≤ organizers) :
    organizerArrangement organizers designatedLeads ↔ designatedLeads = 1 := by
  have nonempty : 1 ≤ organizers := Nat.le_trans (by decide : 1 ≤ 2) h
  simp [organizerArrangement, nonempty, h]

example : organizerArrangement 2 1 := by unfold organizerArrangement; decide
example : ¬ organizerArrangement 2 2 := by unfold organizerArrangement; decide
example : ¬ organizerArrangement 0 0 := by unfold organizerArrangement; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国集会游行示威法》办法»
