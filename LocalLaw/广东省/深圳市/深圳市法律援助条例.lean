import Std

/- 《深圳市法律援助条例》
深圳市人民代表大会常务委员会 · 索引公布日 2008-12-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市法律援助条例»

/- 原文
第四条　市、区人民政府司法行政部门（以下简称市、区司法行政部门）负责组织实施本行政区域内的法律援助工作，并对法律援助机构及其活动进行监督管理。
-/

/- 组织实施和监督管理机关。本行政区域的法律援助由同级司法行政部门组织实施并监督管理 -/
inductive AidLevel where
  | city | district

inductive JusticeAdministration where
  | cityDepartment | districtDepartment
  deriving DecidableEq

def aidOrganizingAndSupervisingDepartment : AidLevel → JusticeAdministration
  | .city => .cityDepartment
  | .district => .districtDepartment

theorem districtJusticeAdministrationResponsible :
    aidOrganizingAndSupervisingDepartment .district = .districtDepartment := rfl

example : aidOrganizingAndSupervisingDepartment .city = .cityDepartment := rfl
example : aidOrganizingAndSupervisingDepartment .city ≠ .districtDepartment := by decide

/- 原文
第五条　设立市、区法律援助协调指导委员会。
法律援助协调指导委员会由司法、公安、劳动等行政部门和人民法院、人民检察院以及工会、共青团、妇联、律师协会等社会团体组成，负责协调、指导本行政区域内的法律援助工作。
法律援助协调指导委员会办公室设在司法行政部门，负责处理委员会的日常事务。
-/

/- 协调指导委员会办公室。办公室设在司法行政部门，负责日常事务 -/
inductive OfficeHost where
  | justiceAdministration | peoplesCourt
  deriving DecidableEq

def hostsLegalAidCommitteeOffice (host : OfficeHost) : Prop :=
  host = .justiceAdministration

theorem courtDoesNotHostOffice : ¬ hostsLegalAidCommitteeOffice .peoplesCourt := by
  unfold hostsLegalAidCommitteeOffice; decide

example : hostsLegalAidCommitteeOffice .justiceAdministration := rfl
example : ¬ hostsLegalAidCommitteeOffice .peoplesCourt := by unfold hostsLegalAidCommitteeOffice; decide

/- 原文
第八条　提供无偿法律服务的法律援助经费纳入同级人民政府财政预算，专款专用，依法接受财政、审计部门监督。
-/

/- 法律援助经费。无偿法律服务经费列入同级预算，专款专用并受财政和审计监督 -/
def meetsAidFundingRequirements (sameLevelBudget dedicated fiscalOversight auditOversight : Bool) :
    Bool :=
  sameLevelBudget && dedicated && fiscalOversight && auditOversight

theorem divertedFundsFail (budget fiscal audit : Bool) :
    meetsAidFundingRequirements budget false fiscal audit = false := by
  simp [meetsAidFundingRequirements]

example : meetsAidFundingRequirements true true true true = true := by decide
example : meetsAidFundingRequirements true true true false = false := by decide

/- 原文
第三十五条　法律援助机构从名册中指派法律援助人员承办具体法律援助事项。
申请人可以在名册中选择法律援助人员，经法律援助机构与法律援助人员协商后，指派该法律援助人员承办。
-/

/- 申请人从名册选择。所选人员须在名册中，机构与该人员协商后指派 -/
def meetsChosenProviderProcedure (onRoster consulted : Bool) : Bool :=
  onRoster && consulted

theorem consultationPrecedesAssignment (onRoster : Bool) :
    meetsChosenProviderProcedure onRoster false = false := by
  simp [meetsChosenProviderProcedure]

example : meetsChosenProviderProcedure true true = true := by decide
example : meetsChosenProviderProcedure false true = false := by decide

/- 原文
第五十一条　辅助性法律援助除适用本章规定外，还应当适用本条例除第三十九、第四十条、第四十一条之外的其他相关规定。
-/

/- 辅助性法律援助的排除条款。其他相关条款可适用，但第三十九至四十一条除外 -/
def appliesAsRelatedProvision (article : Nat) (related : Bool) : Bool :=
  related && !(decide (39 ≤ article) && decide (article ≤ 41))

theorem excludedArticlesDoNotApply (article : Nat) (related : Bool)
    (first : 39 ≤ article) (last : article ≤ 41) :
    appliesAsRelatedProvision article related = false := by
  simp [appliesAsRelatedProvision, first, last]

example : appliesAsRelatedProvision 42 true = true := by decide
example : appliesAsRelatedProvision 40 true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市法律援助条例»
