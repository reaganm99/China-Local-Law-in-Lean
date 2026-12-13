import Std

/- 《广州市野生动物放生管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
-/

namespace LocalLaw.«广东省».«广州市».«广州市野生动物放生管理规定»

/- 原文
第一条　为了规范野生动物放生行为，防范外来物种侵害，保护生物安全和生态环境，根据《中华人民共和国生物安全法》《中华人民共和国野生动物保护法》等有关法律法规，结合本市实际，制定本规定。
-/

/- 立法目的。规范放生行为、防范外来物种侵害并保护生物安全及生态环境。 -/
inductive ReleasePurpose where
  | regulateRelease | preventInvasiveHarm | protectBiosafety | protectEnvironment
  deriving DecidableEq

def listedReleasePurposes : List ReleasePurpose :=
  [.regulateRelease, .preventInvasiveHarm, .protectBiosafety, .protectEnvironment]

theorem allReleasePurposesListed (purpose : ReleasePurpose) :
    purpose ∈ listedReleasePurposes := by
  cases purpose <;> decide

example : ReleasePurpose.protectEnvironment ∈ listedReleasePurposes := by decide
example : listedReleasePurposes.length ≠ 3 := by decide

end LocalLaw.«广东省».«广州市».«广州市野生动物放生管理规定»
