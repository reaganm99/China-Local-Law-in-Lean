import Std

/- 《广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2005-12-03
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d9a7015a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第三条　归侨、侨眷的身份，由其常住户口所在地的县级以上人民政府负责侨务工作的机构根据本人申请，并按照法律法规的有关规定进行审核认定。
与华侨、归侨有五年以上扶养关系，并在提出认定侨眷身份申请时仍保持扶养关系的亲属，有权依法申请认定侨眷身份；申请时应当提供由公证机构出具的扶养证明。
申请人对县级以上人民政府负责侨务工作的机构作出的不予认定其归侨、侨眷身份的决定不服的，有权依法申请行政复议或者提起行政诉讼。
-/

/- 以扶养关系申请认定侨眷身份的亲属。扶养满五年，申请时关系仍存续，并提交公证机构出具的扶养证明 -/
def supportBasedApplicationConditions
    (years : Nat) (supportContinues notarizedProof : Bool) : Bool :=
  decide (5 ≤ years) && supportContinues && notarizedProof

theorem fewer_than_five_years_insufficient (years : Nat) (short : years < 5)
    (supportContinues notarizedProof : Bool) :
    supportBasedApplicationConditions years supportContinues notarizedProof = false := by
  have belowThreshold : ¬ 5 ≤ years := Nat.not_le.mpr short
  simp [supportBasedApplicationConditions, belowThreshold]

example : supportBasedApplicationConditions 5 true true = true := by decide
example : supportBasedApplicationConditions 8 false true = false := by decide

/- 原文
第六条　华侨回国在本自治区定居的，可以由下列地方的县级人民政府和有关部门按照国家有关规定予以安置：
（一）原籍地；
（二）直系亲属所在地；
（三）与华侨订立扶养协议的非直系亲属所在地；
（四）购买、自建住宅所在地。
-/

/- 华侨回国在自治区定居的安置地点。原籍地、直系亲属所在地、订立扶养协议的非直系亲属所在地、购买或自建住宅所在地 -/
def settlementLocation
    (origin directRelative nonDirectRelative supportAgreement purchasedOrBuiltHome : Bool) : Bool :=
  origin || directRelative || (nonDirectRelative && supportAgreement) || purchasedOrBuiltHome

theorem non_direct_relative_alone_requires_agreement (agreement : Bool) :
    settlementLocation false false true agreement false = agreement := by
  cases agreement <;> decide

example : settlementLocation false false true true false = true := by decide
example : settlementLocation false false true false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国归侨侨眷权益保护法》办法»
