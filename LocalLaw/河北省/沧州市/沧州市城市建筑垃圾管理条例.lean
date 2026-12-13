import Std

/- 《沧州市城市建筑垃圾管理条例》
沧州市人民代表大会常务委员会 · 索引公布日 2020-10-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市城市建筑垃圾管理条例»

/- 原文
第八条　产生建筑垃圾的建设单位、施工单位或者建筑垃圾运输单位应当向行政审批主管部门提出城市建筑垃圾处置申请，获得核准后方可处置。
-/

/- 城市建筑垃圾处置核准。产生建筑垃圾的建设单位、施工单位或者建筑垃圾运输单位向行政审批主管部门申请，获得核准后方可处置。 -/
inductive DisposalApplicant where
  | projectOwner
  | contractor
  | wasteCarrier

def disposalApprovalMet (applicant : DisposalApplicant) (approved : Bool) : Bool :=
  match applicant with
  | .projectOwner | .contractor | .wasteCarrier => approved

theorem CoveredDisposalRequiresApproval (applicant : DisposalApplicant) :
    disposalApprovalMet applicant false = false := by
  cases applicant <;> rfl

example : disposalApprovalMet .wasteCarrier true = true := by decide
example : disposalApprovalMet .contractor false = false := by decide

/- 原文
第十四条　任何单位和个人不得在下列区域设置建筑垃圾消纳处置场所：
（一）自然保护区、风景名胜区；
（二）基本农田和生态公益林地；
（三）河流、湖泊、水库、渠道等保护范围；
（四）地下水集中供水水源地及补给区；
（五）泄洪道及其周边区域；
（六）法律、法规规定的其他区域。
-/

/- 建筑垃圾消纳处置场所的禁设区域。单位和个人均不得在六类法定区域内设置建筑垃圾消纳处置场所。 -/
def disposalSiteBarred (reserve agricultural water groundwater flood otherLegal : Bool) : Bool :=
  reserve || agricultural || water || groundwater || flood || otherLegal

theorem AnyProtectedZoneBarsFacility
    (reserve agricultural water groundwater flood otherLegal : Bool) :
    disposalSiteBarred reserve agricultural water groundwater flood otherLegal = true ↔
      reserve = true ∨ agricultural = true ∨ water = true ∨ groundwater = true ∨
        flood = true ∨ otherLegal = true := by
  cases reserve <;> cases agricultural <;> cases water <;> cases groundwater <;>
    cases flood <;> cases otherLegal <;> decide

example : disposalSiteBarred false false false true false false = true := by decide
example : disposalSiteBarred false false false false false false = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市城市建筑垃圾管理条例»
