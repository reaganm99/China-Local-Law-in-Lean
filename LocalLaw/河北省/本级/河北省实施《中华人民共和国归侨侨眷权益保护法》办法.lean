import Std

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-05-30
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国归侨侨眷权益保护法》办法»

/- 原文
第二条　归侨，是指回国定居的华侨。华侨，是指定居在国外的中国公民。
侨眷，是指华侨、归侨在国内的眷属。包括华侨、归侨的配偶，父母，子女及其配偶，兄弟姐妹，祖父母、外祖父母，孙子女、外孙子女，以及同华侨、归侨有5年以上扶养关系的其他亲属。
-/

/- 其他亲属的侨眷范围。华侨或归侨在国内的其他亲属须有五年以上扶养关系 -/
def otherRelativeEligible (domestic otherRelative sponsorEligible : Bool) (years : Nat) : Bool :=
  domestic && otherRelative && sponsorEligible && decide (5 ≤ years)

theorem otherRelativeThreshold (years : Nat) :
    otherRelativeEligible true true true years = true ↔ 5 ≤ years := by
  simp [otherRelativeEligible]

example : otherRelativeEligible true true true 5 = true := by decide
example : otherRelativeEligible true true true 4 = false := by decide
example : otherRelativeEligible false true true 8 = false := by decide

/- 原文
第六条　省、设区的市人民代表大会和归侨、侨眷较多的县（市、区）人民代表大会，应当有适当名额的归侨、侨眷代表。
-/

/- 地方人大侨界代表名额。省和设区的市适用，县级仅在归侨侨眷较多时适用 -/
inductive CongressLevel where
  | province | cityWithDistricts | county

def requiresRepresentation (level : CongressLevel) (manyReturneesAndRelatives : Bool) : Bool :=
  match level with
  | .province | .cityWithDistricts => true
  | .county => manyReturneesAndRelatives

theorem countyRepresentation (many : Bool) :
    requiresRepresentation .county many = true ↔ many = true := by
  rfl

example : requiresRepresentation .province false = true := by decide
example : requiresRepresentation .county true = true := by decide
example : requiresRepresentation .county false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国归侨侨眷权益保护法》办法»
