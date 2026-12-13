import Std

/- 《巴彦淖尔市农药污染防治条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例»

/- 原文
第十二条　市、旗县区人民政府农牧、林业草原主管部门及所属的技术推广机构应当指导农药使用者按照有关规定使用农药，防止环境污染、农药中毒和药害事故发生。
-/

/- 主管部门和技术推广机构的指导职责。市、旗县区农牧和林业草原主管部门及其所属的技术推广机构承担合规指导职责。 -/
inductive GuidanceOffice where
  | agriculture | forestryGrassland | other
  deriving DecidableEq

inductive GuidanceActor where
  | department (office : GuidanceOffice)
  | affiliatedExtensionBody (office : GuidanceOffice)
  | unaffiliatedBody

def mustProvideComplianceGuidance : GuidanceActor → Bool
  | .department office | .affiliatedExtensionBody office => office != .other
  | .unaffiliatedBody => false

theorem extension_guidance_depends_on_affiliation (office : GuidanceOffice) :
    mustProvideComplianceGuidance (.affiliatedExtensionBody office) =
      mustProvideComplianceGuidance (.department office) := rfl

example : mustProvideComplianceGuidance (.affiliatedExtensionBody .forestryGrassland) = true := by decide
example : mustProvideComplianceGuidance (.affiliatedExtensionBody .other) = false := by decide

/- 原文
第三十二条　市、旗县区人民政府农牧主管部门对辖区内农药的生产、经营、使用及其包装废弃物回收进行定期和不定期监督、检查，必要时按照规定抽取样品和索取有关资料，有关单位和个人不得拒绝和隐瞒。
-/

/- 农牧主管部门对辖区活动的监督检查权责。市、旗县区农牧主管部门对辖区内法定活动实施定期和不定期检查，必要时依规索取资料。 -/
inductive RegulatedMatter where
  | production | business | use | packagingRecovery | other
  deriving DecidableEq

def withinInspectionRemit (inJurisdiction : Bool) (matter : RegulatedMatter) : Bool :=
  inJurisdiction && (matter != .other)

def mayRequestRecords (inJurisdiction : Bool) (matter : RegulatedMatter)
    (necessary followsRules : Bool) : Bool :=
  withinInspectionRemit inJurisdiction matter && necessary && followsRules

theorem request_records_requires_local_matter_and_necessity
    (inJurisdiction : Bool) (matter : RegulatedMatter) (necessary followsRules : Bool)
    (h : mayRequestRecords inJurisdiction matter necessary followsRules = true) :
    inJurisdiction = true ∧ matter ≠ .other ∧ necessary = true ∧ followsRules = true := by
  cases inJurisdiction <;> cases matter <;> cases necessary <;> cases followsRules <;>
    simp_all [mayRequestRecords, withinInspectionRemit]

example : mayRequestRecords true .packagingRecovery true true = true := by decide
example : mayRequestRecords true .packagingRecovery false true = false := by decide
example : mayRequestRecords false .production true true = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例»
