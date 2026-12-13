import Std

/- 《昌都市文明行为促进条例》
昌都市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市文明行为促进条例»

/- 原文
第三十一条　对不文明行为，相关执法机关和行政执法人员可以依法采用拍照、录像、视频监控、询问笔录等方式予以取证。
-/

/- 第三十一条取证权限的主体和适用条件。对不文明行为，相关执法机关和行政执法人员可以依法取证。将依法取证作为外部判据 -/
inductive Article31Actor where
  | relevantEnforcementAuthority
  | administrativeEnforcementOfficer
  | other

def article31MayCollect (actor : Article31Actor)
    (concernsUncivilConduct lawful : Bool) : Bool :=
  match actor with
  | .relevantEnforcementAuthority | .administrativeEnforcementOfficer =>
    concernsUncivilConduct && lawful
  | .other => false

theorem article31_coveredActorMayCollect (actor : Article31Actor)
    (covered : actor = .relevantEnforcementAuthority ∨
      actor = .administrativeEnforcementOfficer) :
    article31MayCollect actor true true = true := by
  rcases covered with rfl | rfl <;> rfl

example : article31MayCollect .administrativeEnforcementOfficer true true = true := rfl
example : article31MayCollect .relevantEnforcementAuthority true false = false := rfl
example : article31MayCollect .administrativeEnforcementOfficer false true = false := rfl
example : article31MayCollect .other true true = false := rfl

end LocalLaw.«西藏自治区».«昌都市».«昌都市文明行为促进条例»
