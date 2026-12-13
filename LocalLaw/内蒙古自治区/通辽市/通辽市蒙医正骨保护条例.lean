import Std

/- 《通辽市蒙医正骨保护条例》
通辽市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙医正骨保护条例»

/- 原文
第十三条　蒙医正骨医疗机构、科研机构应当依法开展活动，申请和合法使用知识产权，登记和使用技术秘密，不得侵犯其他权利人的知识产权、技术秘密。
蒙医正骨知识产权可以依法转让，也可以作为智力要素作价出资，参与开发和利益分配。
-/

/- 知识产权保护。相关机构应依法申请和合法使用知识产权、登记和使用技术秘密，并尊重其他权利人的知识产权和技术秘密。 -/
def rightsProtectionMet (coveredInstitution lawfulHandling violatesIP violatesTradeSecret : Bool) : Bool :=
  !coveredInstitution || (lawfulHandling && !violatesIP && !violatesTradeSecret)

theorem third_party_rights_both_protected
    (lawfulHandling violatesIP violatesTradeSecret : Bool)
    (h : rightsProtectionMet true lawfulHandling violatesIP violatesTradeSecret = true) :
    violatesIP = false ∧ violatesTradeSecret = false := by
  cases lawfulHandling <;> cases violatesIP <;> cases violatesTradeSecret <;>
    simp_all [rightsProtectionMet]

example : rightsProtectionMet true true false false = true := by decide
example : rightsProtectionMet true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙医正骨保护条例»
