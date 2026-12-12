import Std

/- 《徐州市地下水资源管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市地下水资源管理条例»

/- 原文
第七条　取用地下水的单位和个人，应当依法向水行政主管部门申请领取取水许可证。法律、法规规定不需要申请领取取水许可证的除外。
-/

/- 地下水取用单位和个人的取水许可证申请义务及法定例外。地下水取用者应依法向水行政主管部门申请领取取水许可证，法律、法规规定无需申请的情形除外 -/
def groundwaterPermitRule (takesGroundwater statutoryExemption appliedToWaterAuthority : Prop) : Prop :=
  takesGroundwater → ¬ statutoryExemption → appliedToWaterAuthority

theorem groundwaterPermit_application_required
    {takesGroundwater statutoryExemption appliedToWaterAuthority : Prop}
    (compliant : groundwaterPermitRule takesGroundwater statutoryExemption appliedToWaterAuthority)
    (takes : takesGroundwater) (noExemption : ¬ statutoryExemption) :
    appliedToWaterAuthority :=
  compliant takes noExemption

example : groundwaterPermitRule True True False :=
  fun _ noExemption => noExemption trivial

example : ¬ groundwaterPermitRule True False False := by
  intro h
  exact groundwaterPermit_application_required h trivial (fun hExemption => hExemption)

/- 原文
第十八条　报废、闲置或者施工未成的深井，所属单位应当向水行政主管部门办理注销取水许可手续，并按照规定采取封填措施，防止地下水污染。
-/

/- 报废、闲置或者施工未成深井所属单位的注销和封填义务。深井报废、闲置或施工未成时，所属单位须向水行政主管部门办理注销取水许可手续，并按规定封填 -/
def deepWellClosureRule
    (retired idle unfinished cancellationWithWaterAuthority sealedAsRequired : Prop) : Prop :=
  retired ∨ idle ∨ unfinished → cancellationWithWaterAuthority ∧ sealedAsRequired

theorem deepWell_closure_requires_both_steps
    {retired idle unfinished cancellationWithWaterAuthority sealedAsRequired : Prop}
    (h : deepWellClosureRule retired idle unfinished cancellationWithWaterAuthority sealedAsRequired)
    (status : retired ∨ idle ∨ unfinished) :
    cancellationWithWaterAuthority ∧ sealedAsRequired :=
  h status

example : deepWellClosureRule False True False True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ deepWellClosureRule True False False True False := by
  intro h
  exact (deepWell_closure_requires_both_steps h (Or.inl trivial)).2

example : ¬ deepWellClosureRule False False True False True := by
  intro h
  exact (deepWell_closure_requires_both_steps h (Or.inr (Or.inr trivial))).1

end LocalLaw.«江苏省».«徐州市».«徐州市地下水资源管理条例»
