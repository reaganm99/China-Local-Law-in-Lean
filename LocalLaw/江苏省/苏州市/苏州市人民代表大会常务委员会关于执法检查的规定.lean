import Std

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
苏州市人民代表大会常务委员会 · 施行日 2007-07-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会常务委员会关于执法检查的规定»

/- 原文
第七条　执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
有关专门委员会或者工作机构根据执法检查计划，负责制定实施方案，报主任会议审定。实施方案包括检查的组织、范围、重点内容、方法步骤、日程安排和要求等。
常务委员会办事机构应当在执法检查的七日前，书面通知被检查的法律、法规实施机关。
-/

/- 第三款，执法检查通知。本级常务委员会办事机构应当在执法检查的七日前书面通知被检查的法律、法规实施机关。 -/
def noticeMeetsArticle7 (fromStandingCommitteeOffice toInspectedAgency written : Bool)
    (daysBefore : Nat) : Prop :=
  fromStandingCommitteeOffice = true ∧ toInspectedAgency = true ∧
  written = true ∧ 7 ≤ daysBefore

theorem written_notice_at_least_seven_days (daysBefore : Nat) :
    noticeMeetsArticle7 true true true daysBefore ↔ 7 ≤ daysBefore := by
  simp [noticeMeetsArticle7]

example : noticeMeetsArticle7 true true true 7 := by
  unfold noticeMeetsArticle7
  decide

example : ¬ noticeMeetsArticle7 true true true 6 := by
  unfold noticeMeetsArticle7
  decide

example : ¬ noticeMeetsArticle7 true false true 8 := by
  unfold noticeMeetsArticle7
  decide

/- 原文
第十五条　执法检查中发现本级人民政府及其工作部门制定的规章或者其他规范性文件与法律、法规相抵触的，常务委员会可以依法予以撤销，或者建议有关机关依法予以改变或者撤销。
-/

/- 常委会处理相抵触的规章或其他规范性文件。执法检查发现本级人民政府及其工作部门制定的规章或其他规范性文件与法律、法规相抵触时，常委会可以依法撤销，或者建议有关机关依法改变或撤销。 -/
inductive InspectingResponse where
  | revoke
  | recommendAmendment
  | recommendRevocation
  | amendDirectly
  deriving DecidableEq

def responsePermitted (foundInInspection sameLevelIssuer coveredInstrument
    conflictsWithLaw lawful : Bool) (response : InspectingResponse) : Prop :=
  foundInInspection = true ∧ sameLevelIssuer = true ∧ coveredInstrument = true ∧
  conflictsWithLaw = true ∧ lawful = true ∧ response ≠ .amendDirectly

theorem three_responses_for_conflicting_instruments :
    responsePermitted true true true true true .revoke ∧
    responsePermitted true true true true true .recommendAmendment ∧
    responsePermitted true true true true true .recommendRevocation := by
  unfold responsePermitted
  decide

example : responsePermitted true true true true true .recommendAmendment := by
  unfold responsePermitted
  decide

example : ¬ responsePermitted true false true true true .revoke := by
  unfold responsePermitted
  decide

example : ¬ responsePermitted true true true true true .amendDirectly := by
  unfold responsePermitted
  decide

end LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会常务委员会关于执法检查的规定»


/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
苏州市人民代表大会常务委员会 · 施行日 2007-07-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会常务委员会关于执法检查的规定».Extra4

/- 原文
第四条　执法检查的对象主要是本行政区域内法律、法规实施机关，重点是本级人民政府及其工作部门和本级人民法院、人民检察院。
-/

/- 检查对象与重点。执法检查主要针对辖区的法律法规实施机关，重点为本级政府、政府工作部门、法院和检察院。 -/
inductive ImplementationBody where
  | government | governmentDepartment | court | procuratorate | other
  deriving DecidableEq

def isPrincipalInspectionObject (inJurisdiction implementsLaw : Bool) : Bool :=
  inJurisdiction && implementsLaw

def hasInspectionPriority (inJurisdiction implementsLaw sameLevel : Bool) (body : ImplementationBody) : Bool :=
  isPrincipalInspectionObject inJurisdiction implementsLaw && sameLevel && (body != .other)

theorem sameLevelCourtInspectionPriority (inJurisdiction implementsLaw : Bool) :
    hasInspectionPriority inJurisdiction implementsLaw true .court = true ↔
    inJurisdiction = true ∧ implementsLaw = true := by
  simp [hasInspectionPriority, isPrincipalInspectionObject, Bool.and_eq_true]

example : hasInspectionPriority true true true .governmentDepartment = true := by decide
example : hasInspectionPriority true true false .court = false := by decide
example : hasInspectionPriority false true true .court = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市人民代表大会常务委员会关于执法检查的规定».Extra4
