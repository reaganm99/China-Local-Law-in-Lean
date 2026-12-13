import Std

/- 《烟台市数字经济促进条例》
烟台市人民代表大会常务委员会 · 索引公布日 2024-11-21，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市数字经济促进条例»

/- 原文
第五十五条　任何组织、个人不得侵占或者擅自迁移、拆除数字基础设施，不得实施违法侵入、干扰、破坏数字基础设施的活动，不得危害数字基础设施安全。
-/

/- 数字基础设施保护。禁止组织和个人实施条文所列侵害行为，迁移或拆除以擅自实施为本项禁止条件 -/
inductive Article55Actor where
  | organization
  | individual

inductive Article55Conduct where
  | occupation
  | relocation (authorized : Bool)
  | removal (authorized : Bool)
  | intrusion (unlawful : Bool)
  | interference (unlawful : Bool)
  | damage (unlawful : Bool)
  | endangerSafety
  | other

def article55Prohibited (_actor : Article55Actor) (conduct : Article55Conduct) : Bool :=
  match conduct with
  | .occupation | .endangerSafety => true
  | .relocation authorized | .removal authorized => !authorized
  | .intrusion unlawful | .interference unlawful | .damage unlawful => unlawful
  | .other => false

theorem unauthorizedRelocationProhibited (actor : Article55Actor) :
    article55Prohibited actor (.relocation false) = true := by rfl

example : article55Prohibited .individual (.relocation true) = false := by decide
example : article55Prohibited .organization .endangerSafety = true := by decide

end LocalLaw.«山东省».«烟台市».«烟台市数字经济促进条例»
