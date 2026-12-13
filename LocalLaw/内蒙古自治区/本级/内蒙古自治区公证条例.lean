import Std

/- 《内蒙古自治区公证条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-05-26，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公证条例»

/- 原文
第三条　旗县级以上人民政府司法行政部门依法对公证机构、公证员和公证协会进行监督指导。
自治区公证协会，盟、设区的市的公证协会依照《中华人民共和国公证法》和协会章程开展活动，对公证机构和公证员的执业活动进行监督。
-/

/- 公证协会的执业监督范围。根据本条第二款，自治区、盟、设区的市的公证协会监督公证机构和公证员的执业活动 -/
inductive AssociationLevel where
  | autonomousRegion
  | league
  | districtedCity
  | other

inductive AssociationSupervisionTarget where
  | notarialInstitution
  | notary
  | other

def associationPracticeCovered (level : AssociationLevel)
    (target : AssociationSupervisionTarget) (professionalActivity : Bool) : Bool :=
  (match level with
   | .autonomousRegion | .league | .districtedCity => true
   | .other => false) &&
  (match target with
   | .notarialInstitution | .notary => true
   | .other => false) && professionalActivity

theorem associationPracticeOversight (level : AssociationLevel)
    (target : AssociationSupervisionTarget) :
    associationPracticeCovered level target false = false := by
  simp [associationPracticeCovered]

example : associationPracticeCovered .league .notary true = true := by decide
example : associationPracticeCovered .districtedCity .notarialInstitution false = false := by
  decide

/- 原文
第四条　自治区人民政府司法行政部门对公证机构的下列事项实施监督：
（一）公证机构保持法定设立条件的情况；
（二）公证机构执行应当报批或者备案事项的情况；
（三）公证机构和公证员的执业情况；
（四）公证质量的监控情况；
（五）法律、法规规定的其他监督检查事项。
-/

/- 自治区司法行政部门监督公证机构的事项。法定设立条件、报批或备案、执业及质量监控属于列举事项，其余事项须由法律或法规规定 -/
inductive NotarialOversightMatter where
  | establishmentConditions
  | approvalOrFiling
  | professionalPractice
  | qualityMonitoring
  | other

def notarialOversightCovered (matter : NotarialOversightMatter)
    (providedByLaw providedByRegulation : Bool) : Bool :=
  match matter with
  | .establishmentConditions | .approvalOrFiling | .professionalPractice
  | .qualityMonitoring => true
  | .other => providedByLaw || providedByRegulation

theorem additionalOversightGround (law regulation : Bool) :
    notarialOversightCovered .other law regulation = true ↔
      law = true ∨ regulation = true := by
  simp [notarialOversightCovered]

example : notarialOversightCovered .qualityMonitoring false false = true := by decide
example : notarialOversightCovered .other false false = false := by decide
example : notarialOversightCovered .other false true = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区公证条例»
