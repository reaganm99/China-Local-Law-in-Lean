import Std

/- 《平顶山市河道保护条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市河道保护条例»

/- 原文
第四十三条　平顶山城乡一体化示范区管委会、平顶山高新技术产业开发区管委会根据市人民政府的授权或者委托，依照本条例做好河道保护工作。
-/

/- 平顶山城乡一体化示范区管委会和平顶山高新技术产业开发区管委会。两管委会根据市人民政府的授权或者委托，依照本条例做好河道保护工作。 -/
inductive RiverProtectionBody where
  | urbanRuralDemonstrationCommittee
  | highTechDevelopmentCommittee
  | other
  deriving DecidableEq

def riverProtectionUnderRegulation
    (body : RiverProtectionBody) (cityAuthorized cityEntrusted : Bool) : Bool :=
  match body with
  | .urbanRuralDemonstrationCommittee | .highTechDevelopmentCommittee =>
      cityAuthorized || cityEntrusted
  | .other => false

theorem committeeEntrustedByCityActsUnderRegulation
    (body : RiverProtectionBody) (cityAuthorized : Bool)
    (listed : body = .urbanRuralDemonstrationCommittee ∨
        body = .highTechDevelopmentCommittee) :
    riverProtectionUnderRegulation body cityAuthorized true = true := by
  rcases listed with h | h <;>
    subst body <;>
    cases cityAuthorized <;>
    rfl

example : riverProtectionUnderRegulation .urbanRuralDemonstrationCommittee true false = true := rfl
example : riverProtectionUnderRegulation .highTechDevelopmentCommittee false true = true := rfl
example : riverProtectionUnderRegulation .highTechDevelopmentCommittee false false = false := rfl
example : riverProtectionUnderRegulation .other true true = false := rfl

end LocalLaw.«河南省».«平顶山市».«平顶山市河道保护条例»
