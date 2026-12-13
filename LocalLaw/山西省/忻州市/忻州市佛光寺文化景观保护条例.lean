import Std

/- 《忻州市佛光寺文化景观保护条例》
忻州市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市佛光寺文化景观保护条例»

/- 原文
第五条　佛光寺文化景观是不可再生的文化景观资源，一切机关、组织和个人都有依法保护的义务。
-/

/- 保护义务。机关、组织和个人均负有依法保护佛光寺文化景观的义务 -/
inductive ActorKind where
  | agency
  | organization
  | individual

def ProtectionObligationMet (actor : ActorKind) (protectsAccordingToLaw : Bool) : Prop :=
  match actor with
  | .agency | .organization | .individual => protectsAccordingToLaw = true

theorem all_actor_kinds_must_protect (actor : ActorKind) :
    ProtectionObligationMet actor true ∧ ¬ ProtectionObligationMet actor false := by
  cases actor <;> unfold ProtectionObligationMet <;> decide

example : ProtectionObligationMet .organization true := by
  unfold ProtectionObligationMet
  decide
example : ¬ ProtectionObligationMet .individual false := by
  unfold ProtectionObligationMet
  decide

/- 原文
第九条　参照全国重点文物保护规划，确定佛光寺文化景观保护范围是四周山脊线围合区域，东界至佛光梁山脊线，南界至大梁山脊线，西界至峨盂山山脊线，北界至小土木梁山脊线。
-/

/- 保护范围的四至。按东南西北方向对应条文指定的山脊线，四条山脊线围合保护区域 -/
inductive Ridge where
  | foguangliang
  | daliang
  | eyushan
  | xiaotumuliang
  deriving DecidableEq

def HasSpecifiedBoundaries (east south west north : Ridge) : Prop :=
  east = .foguangliang ∧ south = .daliang ∧ west = .eyushan ∧ north = .xiaotumuliang

theorem specified_boundaries_require_foguangliang_to_east (east south west north : Ridge)
    (boundaries : HasSpecifiedBoundaries east south west north) : east = .foguangliang :=
  boundaries.1

example : HasSpecifiedBoundaries .foguangliang .daliang .eyushan .xiaotumuliang := by
  unfold HasSpecifiedBoundaries
  decide

example : ¬ HasSpecifiedBoundaries .daliang .foguangliang .eyushan .xiaotumuliang := by
  unfold HasSpecifiedBoundaries
  decide

end LocalLaw.«山西省».«忻州市».«忻州市佛光寺文化景观保护条例»
