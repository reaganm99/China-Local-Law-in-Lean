import Std

/- 《淮南市住宅小区物业管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2022-04-11，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市住宅小区物业管理条例»

/- 原文
第二十四条　业主依法享有的物业共用部位、共用设施设备的所有权或者使用权，建设单位和物业服务企业不得擅自处分。
-/

/- 共用物业权益的擅自处分。建设单位与物业服务企业对业主依法享有的共用物业所有权或使用权均受擅自处分禁令约束。 -/
inductive Actor where
  | developer | propertyServiceCompany | other

inductive CommonPropertyRight where
  | ownership | use

def unauthorizedDispositionBarred (actor : Actor)
    (ownerLawfullyHoldsRight authorized : Bool) (_right : CommonPropertyRight) : Bool :=
  let coveredActor := match actor with
    | .developer | .propertyServiceCompany => true
    | .other => false
  coveredActor && ownerLawfullyHoldsRight && !authorized

theorem bothActorsBarredWithoutAuthorization (right : CommonPropertyRight) :
    unauthorizedDispositionBarred .developer true false right = true ∧
    unauthorizedDispositionBarred .propertyServiceCompany true false right = true := by
  constructor <;> rfl

example : unauthorizedDispositionBarred .developer true false .use = true := rfl
example : unauthorizedDispositionBarred .propertyServiceCompany true true .ownership = false := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市住宅小区物业管理条例»
