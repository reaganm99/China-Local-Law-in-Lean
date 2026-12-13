import Std

/- 《包头市城市绿化条例》
包头市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市城市绿化条例»

/- 原文
第二十八条　五十年以上树龄的树木和具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木，经依法认定后，由市人民政府城市绿化主管部门建立档案、设置保护标志，提出具体保护措施，实行严格保护。
-/

/- 树木严格保护。五十年以上树龄或具有法定重要价值或纪念意义的树木，经依法认定后实行严格保护 -/
def strictProtectionRequired (ageYears : Nat)
    (importantValue importantCommemoration legallyRecognized : Bool) : Bool :=
  legallyRecognized && (decide (50 ≤ ageYears) || importantValue || importantCommemoration)

theorem recognizedEligibleTree (age : Nat) (v m r : Bool) (hr : r = true)
    (h : 50 ≤ age ∨ v = true ∨ m = true) : strictProtectionRequired age v m r = true := by
  rcases h with ha | hv | hm
  · simp [strictProtectionRequired, hr, ha]
  · simp [strictProtectionRequired, hr, hv]
  · simp [strictProtectionRequired, hr, hm]

example : strictProtectionRequired 50 false false true = true := by decide
example : strictProtectionRequired 49 true false true = true := by decide
example : strictProtectionRequired 50 true true false = false := by decide
example : strictProtectionRequired 49 false false true = false := by decide

/- 原文
第三十条　单位和个人因实际需要申请对城市道路绿化隔离带开口的，需经自然资源主管部门出具规划意见后，由道路产权单位、绿化产权单位和公安机关联合办理。相关交通安全设施应当按照国家标准与道路同时设计、同时施工、同时投入使用。
-/

/- 道路绿化隔离带开口办理。相关交通安全设施应符合国家标准并与道路同时设计、同时施工、同时投入使用 -/
def facilitiesMeetRequirements (nationalStandard sameDesign sameConstruction sameService : Bool) : Bool :=
  nationalStandard && sameDesign && sameConstruction && sameService

theorem missingConcurrentStage (n d c s : Bool) (h : d = false ∨ c = false ∨ s = false) :
    facilitiesMeetRequirements n d c s = false := by
  rcases h with hd | hc | hs
  · simp [facilitiesMeetRequirements, hd]
  · simp [facilitiesMeetRequirements, hc]
  · simp [facilitiesMeetRequirements, hs]

example : facilitiesMeetRequirements true true true true = true := by decide
example : facilitiesMeetRequirements true true true false = false := by decide
example : facilitiesMeetRequirements false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市城市绿化条例»
