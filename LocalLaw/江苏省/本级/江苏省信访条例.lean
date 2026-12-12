import Std

/- 《江苏省信访条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
-/

namespace LocalLaw.«江苏省».«本级».«江苏省信访条例»

/- 原文
第二十八条　人民政府信访工作机构收到信访事项，应当录入信访信息系统，在七个工作日内按照下列方式处理：
（一）属于本级人民政府及其工作部门职责范围的信访事项，转送有权处理的行政机关；
（二）属于下级人民政府及其工作部门职责范围的信访事项，转送下级信访工作机构或者直接转送有权处理的行政机关；
（三）属于其他国家机关职责范围的信访事项，转送有关国家机关。
对重要信访事项，可以直接交办有权处理的国家机关。
-/

/- 收到信访事项后的常规转送。录入系统，依事项所属职责在七个工作日内转送。重要事项另有直接交办权限。 -/
inductive PetitionJurisdiction where
  | sameLevel | lowerLevel | otherStateBody

inductive PetitionDestination where
  | competentAdministrativeBody | lowerLevelPetitionOffice | relevantStateBody

def ordinaryPetitionReferral (jurisdiction : PetitionJurisdiction)
    (destination : PetitionDestination) (recorded : Bool) (workdays : Nat) : Prop :=
  recorded = true ∧ workdays ≤ 7 ∧
    match jurisdiction, destination with
    | .sameLevel, .competentAdministrativeBody => True
    | .lowerLevel, .lowerLevelPetitionOffice => True
    | .lowerLevel, .competentAdministrativeBody => True
    | .otherStateBody, .relevantStateBody => True
    | _, _ => False

theorem lowerLevelDirectReferral (recorded : Bool) (workdays : Nat) :
    ordinaryPetitionReferral .lowerLevel .competentAdministrativeBody recorded workdays ↔
      recorded = true ∧ workdays ≤ 7 := by
  simp [ordinaryPetitionReferral]

example : ordinaryPetitionReferral .lowerLevel .competentAdministrativeBody true 7 := by
  unfold ordinaryPetitionReferral
  decide

example : ¬ ordinaryPetitionReferral .lowerLevel .lowerLevelPetitionOffice true 8 := by
  unfold ordinaryPetitionReferral
  decide

/- 原文
第三十七条　国家机关办理申诉、求决类信访事项，应当调查核实，作出处理意见，并书面答复信访人。
请求事实清楚，符合法律、法规、规章、政策或者其他有关规定的，予以支持。作出支持信访请求意见的国家机关，应当督促有关机关或者单位限期执行。
-/

/- 申诉、求决类信访事项处理。调查核实、作出处理意见并书面答复。事实清楚且符合有关规定时应予支持，支持请求后须督促限期执行。 -/
def petitionDisposition (investigated opinionIssued writtenReply factsClear compliant
    supported executionFollowup : Bool) : Prop :=
  investigated = true ∧ opinionIssued = true ∧ writtenReply = true ∧
    (factsClear = true → compliant = true → supported = true) ∧
    (supported = true → executionFollowup = true)

theorem supportRequiresExecutionFollowup
    (investigated opinionIssued writtenReply factsClear compliant supported executionFollowup : Bool)
    (disposition : petitionDisposition investigated opinionIssued writtenReply factsClear compliant
      supported executionFollowup)
    (issuedSupport : supported = true) : executionFollowup = true :=
  disposition.2.2.2.2 issuedSupport

example : petitionDisposition true true true true true true true := by
  simp [petitionDisposition]

example : ¬ petitionDisposition true true true true true true false := by
  simp [petitionDisposition]

end LocalLaw.«江苏省».«本级».«江苏省信访条例»
