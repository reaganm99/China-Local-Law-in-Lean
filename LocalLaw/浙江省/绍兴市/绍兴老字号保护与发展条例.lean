import Std

/- 《绍兴老字号保护与发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴老字号保护与发展条例»

/- 原文
第二十八条　市商务主管部门应当会同相关部门，定期对绍兴老字号开展复核，发现不符合绍兴老字号认定条件的，可以作出取消绍兴老字号称号、收回证书以及牌匾的决定，并向社会公布。
-/

/- 定期复核及取消决定的公开。市商务主管部门会同相关部门定期复核，对发现不符合认定条件者可以取消称号并收回证书和牌匾，作出决定后向社会公布 -/
structure BrandReview where
  isShaoxingBrand : Bool
  nonconformityFound : Bool
  cancellationDecided : Bool

def periodicJointReviewRequired (review : BrandReview) : Bool :=
  review.isShaoxingBrand

def mayCancelAndRecover (review : BrandReview) : Bool :=
  review.isShaoxingBrand && review.nonconformityFound

def mustPublishCancellation (review : BrandReview) : Bool :=
  mayCancelAndRecover review && review.cancellationDecided

theorem jointReviewFindingAllowsDecision (decided : Bool) :
    mayCancelAndRecover ⟨true, true, decided⟩ = true ∧
    mustPublishCancellation ⟨true, true, decided⟩ = decided := by
  cases decided <;> exact ⟨rfl, rfl⟩

example : mustPublishCancellation ⟨true, true, true⟩ = true := rfl
example : mustPublishCancellation ⟨true, true, false⟩ = false := rfl
example : mayCancelAndRecover ⟨true, false, false⟩ = false := rfl

/- 原文
第三十四条　本市行政区域内中华老字号、浙江老字号的保护与发展，可以参照本条例相关规定执行。
-/

/- 中华老字号和浙江老字号的参照适用。位于绍兴市行政区域内的中华老字号或浙江老字号，在保护与发展事项上可以参照相关规定 -/
inductive BrandDesignation where
  | chinese | zhejiang | other

inductive BrandMatter where
  | protection | development | other

def mayReferToOrdinance (inShaoxing : Bool) (brand : BrandDesignation)
    (matter : BrandMatter) : Bool :=
  match brand, matter with
  | .chinese, .protection | .chinese, .development
  | .zhejiang, .protection | .zhejiang, .development => inShaoxing
  | _, _ => false

theorem localRecognizedBrandsMayRefer (inShaoxing : Bool) :
    mayReferToOrdinance inShaoxing .chinese .protection = inShaoxing ∧
    mayReferToOrdinance inShaoxing .chinese .development = inShaoxing ∧
    mayReferToOrdinance inShaoxing .zhejiang .protection = inShaoxing ∧
    mayReferToOrdinance inShaoxing .zhejiang .development = inShaoxing :=
  ⟨rfl, rfl, rfl, rfl⟩

example : mayReferToOrdinance true .zhejiang .development = true := rfl
example : mayReferToOrdinance false .chinese .protection = false := rfl
example : mayReferToOrdinance true .zhejiang .other = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴老字号保护与发展条例»
