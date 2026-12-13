import Std

/- 《广州市公共休闲场地安全管理规定》
广州市人民代表大会常务委员会 · 索引公布日 2023-12-07，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
-/

namespace LocalLaw.«广东省».«广州市».«广州市公共休闲场地安全管理规定»

/- 原文
第一条　为了保障公共休闲场地公众人身安全，提供文明、舒适、安全的休闲环境，以“绣花”功夫提升城市精细化管理水平，根据有关法律、法规，结合本市实际，制定本规定。
-/

/- 公共休闲场地规定的立法目的。列举条文所载的公众人身安全、休闲环境和精细化管理目的。 -/
inductive PolicyObjective where
  | publicPersonalSafety | civilComfortableSafeLeisure | refinedUrbanManagement | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .publicPersonalSafety | .civilComfortableSafeLeisure | .refinedUrbanManagement => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .publicPersonalSafety = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .civilComfortableSafeLeisure = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide

end LocalLaw.«广东省».«广州市».«广州市公共休闲场地安全管理规定»
