import Std

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d71299d472d50
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第六条　归侨、侨眷的身份，由其户籍所在地的县级以上人民政府负责侨务工作的机构依法认定。
依法确认的侨眷身份不因华侨、归侨死亡而丧失。因与华侨、归侨以及华侨、归侨子女有婚姻关系或者与华侨、归侨有抚养关系而取得侨眷身份的，在婚姻关系或者抚养关系依法解除后，其侨眷身份自行丧失。
同华侨、归侨有５年以上抚养关系并在申请认定侨眷身份时仍保持抚养关系的，其侨眷身份经公证机构出具抚养公证后予以审核认定。
-/

/- 以抚养关系为依据的侨眷身份申请。对抚养关系满五年、申请时仍保持关系以及取得抚养公证三项条件建模。 -/
def supportReviewConditions (years : Nat) (ongoing notarized : Bool) : Bool :=
  decide (5 ≤ years) && ongoing && notarized

theorem underFiveFailsSupportReview (years : Nat) (h : years < 5) :
    supportReviewConditions years true true = false := by
  simp [supportReviewConditions, Nat.not_le.mpr h]

example : supportReviewConditions 5 true true = true := by decide
example : supportReviewConditions 5 false true = false := by decide

/- 原文
第七条　申请认定归侨、侨眷身份应当提交下列材料：
（一）本人的书面申请；
（二）归侨应当提交由公安机关核发的华侨回国定居证明或者其他足以证明其归侨身份的有关材料，侨眷应当提交经我国驻外使、领馆认证的国外亲属的定居证明和国内有关方面出具的亲属关系证明；
（三）其他按规定应当提交的材料。
负责侨务工作的机构应当自收到申请之日起10个工作日内，对符合条件的予以认定；对不符合条件的应当书面告知申请人。
-/

/- 归侨和侨眷身份申请的材料。两类申请均须提交本人书面申请及按规定还应提交的材料。归侨可以提交公安机关核发的回国定居证明或其他足以证明身份的材料。侨眷须同时提交经认证的境外亲属定居证明与国内亲属关系证明。 -/
inductive IdentityEvidence where
  | returnee (settlementPermit otherSufficientEvidence : Bool)
  | relative (certifiedSettlement domesticKinshipProof : Bool)

def identityMaterialsComplete (written otherRequired : Bool) (evidence : IdentityEvidence) : Bool :=
  written && otherRequired &&
    (match evidence with
     | .returnee permit other => permit || other
     | .relative settlement kinship => settlement && kinship)

theorem relativeNeedsCertifiedSettlement (written otherRequired kinship : Bool) :
    identityMaterialsComplete written otherRequired (.relative false kinship) = false := by
  simp [identityMaterialsComplete]

example : identityMaterialsComplete true true (.returnee false true) = true := by decide
example : identityMaterialsComplete true true (.relative true false) = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法»
