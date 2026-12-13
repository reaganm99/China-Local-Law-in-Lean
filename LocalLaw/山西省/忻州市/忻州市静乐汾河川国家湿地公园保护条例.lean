import Std

/- 《忻州市静乐汾河川国家湿地公园保护条例》
忻州市人民代表大会常务委员会 · 索引公布日 2021-08-09，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市静乐汾河川国家湿地公园保护条例»

/- 原文
第十七条　湿地修复应当实行“自然恢复为主、自然恢复与人工修复相结合”的原则，恢复湿地面积和湿地生态功能，提高湿地生态系统质量。
-/

/- 湿地修复原则。自然恢复为主，并结合人工修复 -/
def restorationPrinciple (naturalPrimary combinesArtificial : Bool) : Bool :=
  naturalPrimary && combinesArtificial

theorem noCombinationFails (naturalPrimary : Bool) :
    restorationPrinciple naturalPrimary false = false := by
  cases naturalPrimary <;> rfl

example : restorationPrinciple true true = true := rfl
example : restorationPrinciple true false = false := rfl

/- 原文
第二十一条　开发利用湿地公园内生态资源，不得改变湿地生态系统的基本功能，不得超出资源的再生能力，不得给野生动植物物种造成损害，不得破坏野生动物的栖息环境。
-/

/- 生态资源开发利用的四项限制。维持生态系统基本功能，不超出再生能力，不损害野生动植物物种，不破坏野生动物栖息环境 -/
def resourceUseMeetsRestrictions (preservesFunctions : Bool) (use capacity : Nat)
    (avoidsSpeciesDamage preservesHabitat : Bool) : Bool :=
  preservesFunctions && decide (use ≤ capacity) && avoidsSpeciesDamage && preservesHabitat

theorem exceedingCapacityFails (use capacity : Nat) (h : capacity < use)
    (preservesFunctions avoidsSpeciesDamage preservesHabitat : Bool) :
    resourceUseMeetsRestrictions preservesFunctions use capacity avoidsSpeciesDamage preservesHabitat =
      false := by
  simp [resourceUseMeetsRestrictions, Nat.not_le_of_gt h]

example : resourceUseMeetsRestrictions true 10 10 true true = true := by decide
example : resourceUseMeetsRestrictions true 11 10 true true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市静乐汾河川国家湿地公园保护条例»
