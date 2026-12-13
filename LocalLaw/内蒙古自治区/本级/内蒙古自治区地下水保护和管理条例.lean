import Std

/- 《内蒙古自治区地下水保护和管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地下水保护和管理条例»

/- 原文
第十一条　对于地下水取用水总量超过控制指标或者水位不符合控制指标的管理单元，由自治区人民政府水行政主管部门将其所在旗县（市、区）确定为取水许可限批区域，并明确限批期限和整改要求。
在限批期内，除城乡居民生活或者供热管网补水等特殊情形外，应当暂停审批新增取用地下水。
在限批期内，被限批地区旗县级人民政府应当采取整改措施。整改完成后，经自治区人民政府水行政主管部门审核，解除限批。
-/

/- 取水许可限批及审批暂停。超总量指标或水位不达标触发限批划定，限批期内一般暂停新增地下水取用审批，整改完成并经主管部门审核后解除 -/
def mustDesignateRestrictedArea (used quota : Nat) (waterLevelComplies : Bool) : Prop :=
  used > quota ∨ waterLevelComplies = false

def mustSuspendGroundwaterApproval (duringRestriction newWithdrawal specialCase : Bool) : Bool :=
  duringRestriction && newWithdrawal && !specialCase

def mayLiftApprovalRestriction (rectified authorityReviewed : Bool) : Bool :=
  rectified && authorityReviewed

theorem noncomplianceTriggersRestriction (used quota : Nat) :
    mustDesignateRestrictedArea used quota false ∧
    mustSuspendGroundwaterApproval true true true = false := by
  exact ⟨Or.inr rfl, rfl⟩

example : mustDesignateRestrictedArea 101 100 true := Or.inl (by decide)
example : ¬ mustDesignateRestrictedArea 100 100 true := by
  unfold mustDesignateRestrictedArea
  decide
example : mustSuspendGroundwaterApproval true true false = true := rfl
example : mayLiftApprovalRestriction true false = false := rfl

/- 原文
第二十三条　下列区域应当划为限采区：
（一）地下水开采量接近可开采量的区域；
（二）开采地下水可能引发地质灾害或者生态损害的区域；
（三）法律、法规规定其他需要划为限采区的区域。
-/

/- 地下水限采区划定。开采量接近可开采量、开采可能引发地质灾害或生态损害、法律法规另有规定均可独立触发划定 -/
def mustDesignateRestrictedZone (nearAvailable geologicalRisk ecologicalRisk otherLegalRule : Bool) : Bool :=
  nearAvailable || geologicalRisk || ecologicalRisk || otherLegalRule

theorem hazardTriggersRestrictedZone (geologicalRisk ecologicalRisk : Bool)
    (risk : geologicalRisk = true ∨ ecologicalRisk = true) :
    mustDesignateRestrictedZone false geologicalRisk ecologicalRisk false = true := by
  rcases risk with h | h <;> simp [mustDesignateRestrictedZone, h]

example : mustDesignateRestrictedZone false false false true = true := rfl
example : mustDesignateRestrictedZone false false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区地下水保护和管理条例»
