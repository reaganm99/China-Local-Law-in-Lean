import Std

/- 《浙江省电子商务条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
-/

namespace LocalLaw.«浙江省».«本级».«浙江省电子商务条例»

/- 原文
第十二条　电子商务平台经营者对标记为自营的商品或者服务，应当公示实际商品销售者或者服务提供者的真实信息，并依法承担商品销售者或者服务提供者的民事责任。
-/

/- 标记为自营的商品和服务。平台经营者应公示实际商品销售者或服务提供者真实信息，并依法承担相应民事责任。 -/
inductive OfferingKind where
  | product
  | service

def selfRunDutiesMet (labelledSelfRun : Bool) (kind : OfferingKind)
    (sellerDisclosed providerDisclosed sellerLiability providerLiability : Bool) : Bool :=
  !labelledSelfRun || (match kind with
    | .product => sellerDisclosed && sellerLiability
    | .service => providerDisclosed && providerLiability)

theorem selfRunDutiesApplyTogether (kind : OfferingKind)
    (sellerDisclosed providerDisclosed sellerLiability providerLiability : Bool)
    (h : selfRunDutiesMet true kind sellerDisclosed providerDisclosed
      sellerLiability providerLiability = true) :
    match kind with
    | .product => sellerDisclosed = true ∧ sellerLiability = true
    | .service => providerDisclosed = true ∧ providerLiability = true := by
  cases kind
  · exact Bool.and_eq_true_iff.mp h
  · exact Bool.and_eq_true_iff.mp h

example : selfRunDutiesMet true .product true false true false = true := rfl
example : selfRunDutiesMet true .product true false false true = false := rfl
example : selfRunDutiesMet true .service false true false true = true := rfl
example : selfRunDutiesMet true .service true false false true = false := rfl

/- 原文
第二十三条　电子商务经营者收集、存储、使用、加工、传输、提供、公开、删除相关数据，应当遵守网络安全、数据安全、个人信息保护等法律、法规的规定以及国家标准的强制性要求，不得损害国家利益、社会公共利益或者他人合法权益。
-/

/- 电子商务经营者处理相关数据的要求。处理相关数据应遵守相关法律法规和强制性国家标准要求，并且不得损害国家利益、社会公共利益或他人合法权益。 -/
def dataHandlingComplies (legalRequirements mandatoryStandards : Bool)
    (harmsState harmsPublic harmsOthers : Bool) : Bool :=
  legalRequirements && mandatoryStandards &&
    !(harmsState || harmsPublic || harmsOthers)

theorem anyProtectedHarmBarsCompliance (harmsState harmsPublic harmsOthers : Bool)
    (h : (harmsState || harmsPublic || harmsOthers) = true) :
    dataHandlingComplies true true harmsState harmsPublic harmsOthers = false := by
  unfold dataHandlingComplies
  rw [h]
  rfl

example : dataHandlingComplies true true false false false = true := rfl
example : dataHandlingComplies true false false false false = false := rfl
example : dataHandlingComplies true true false true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省电子商务条例»
