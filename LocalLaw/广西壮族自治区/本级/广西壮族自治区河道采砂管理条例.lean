import Std

/- 《广西壮族自治区河道采砂管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区河道采砂管理条例»

/- 原文
第十二条　下列时段为禁采期:
（一）水位达到或者超过警戒水位时;
（二）非渠化通航河道达到或者低于航道设计最低通航水位时;
（三）法律法规规定禁止采砂的其他时段。
-/

/- 河道禁采期。达到警戒水位、非渠化通航河道水位不高于设计最低通航水位，或者有其他法定禁采时段，任一情形成立即属于禁采期。 -/
def closedSeason (water warningLevel minimumNavigation : Nat)
    (nonCanalizedNavigable otherStatutoryClosure : Bool) : Prop :=
  warningLevel ≤ water ∨
    (nonCanalizedNavigable = true ∧ water ≤ minimumNavigation) ∨
    otherStatutoryClosure = true

theorem warningLevelIsClosed (warningLevel minimumNavigation : Nat)
    (nonCanalizedNavigable otherStatutoryClosure : Bool) :
    closedSeason warningLevel warningLevel minimumNavigation
      nonCanalizedNavigable otherStatutoryClosure :=
  Or.inl (Nat.le_refl warningLevel)

example : closedSeason 2 10 2 true false := by unfold closedSeason; decide
example : ¬ closedSeason 2 10 2 false false := by unfold closedSeason; decide

/- 原文
第十七条　申请从事河道采砂的投标人、竞买人应当符合下列条件:
（一）有依法取得的营业执照;
（二）有符合规定的采砂作业方式;
（三）有符合要求的采砂设备和采砂技术人员;
（四）用船舶采砂的，船舶、船员的证书齐全;
（五）五年内没有违法采砂记录;
（六）法律法规规定的其他条件。
-/

/- 采砂投标与竞买资格。营业执照、作业方式、设备和人员、五年内无违法记录及其他法定条件均须满足，船舶采砂另需船舶和船员证书齐全。 -/
def applicantEligible (businessLicense compliantMethod equipmentAndStaff
    usesVessel vesselAndCrewCertificates noViolationWithinFiveYears
    otherConditions : Bool) : Prop :=
  (businessLicense && compliantMethod && equipmentAndStaff &&
    (!usesVessel || vesselAndCrewCertificates) &&
    noViolationWithinFiveYears && otherConditions) = true

theorem eligibleVesselHasCertificates (license method equipment certificates clean other : Bool)
    (eligible : applicantEligible license method equipment true certificates clean other) :
    certificates = true := by
  cases certificates <;> simp [applicantEligible, Bool.and_assoc] at eligible ⊢

example : applicantEligible true true true false false true true := by unfold applicantEligible; decide
example : ¬ applicantEligible true true true true false true true := by unfold applicantEligible; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区河道采砂管理条例»
