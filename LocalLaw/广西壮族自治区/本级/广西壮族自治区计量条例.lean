import Std

/- 《广西壮族自治区计量条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-03-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区计量条例»

/- 原文
第十条　从事计量器具安装业务的单位和个人，应当报县级以上质量技术监督行政部门备案。
计量器具安装完毕后，必须经计量检定或者验收合格方可使用。
-/

/- 完成安装的计量器具投入使用。完成安装后，使用前应当经计量检定合格或者验收合格。 -/
def installedInstrumentUseCondition (passedVerification passedAcceptance : Bool) : Bool :=
  passedVerification || passedAcceptance

theorem passedAcceptanceSatisfiesInstalledInstrumentRequirement (verified : Bool) :
    installedInstrumentUseCondition verified true = true := by
  simp [installedInstrumentUseCondition]

example : installedInstrumentUseCondition true false = true := by decide
example : installedInstrumentUseCondition false false = false := by decide

/- 原文
第十四条　计量检定机构应当自接到受检计量器具之日起十五日内完成计量检定工作。特殊情况需要延长的，由计量检定机构与送检者协商确定。
-/

/- 计量检定机构办理受检器具的检定期限。普通期限为接到受检器具之日起十五日。特殊情况需要延期时，由计量检定机构与送检者协商确定。 -/
def verificationTimely
    (elapsedDays : Nat) (specialNeed : Prop) (agreedDeadline : Option Nat) : Prop :=
  elapsedDays ≤ 15 ∨
    (specialNeed ∧ ∃ deadline, agreedDeadline = some deadline ∧ elapsedDays ≤ deadline)

theorem lateVerificationRequiresAgreedExtension
    (elapsed : Nat) (specialNeed : Prop) (late : 15 < elapsed) :
    ¬ verificationTimely elapsed specialNeed none := by
  intro timely
  rcases timely with withinOrdinary | ⟨_, deadline, agreed, _⟩
  · exact (Nat.not_le_of_gt late) withinOrdinary
  · cases agreed

example : verificationTimely 19 True (some 20) := by
  exact Or.inr ⟨True.intro, 20, rfl, by decide⟩

example : ¬ verificationTimely 19 True none := by
  exact lateVerificationRequiresAgreedExtension 19 True (by decide)

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区计量条例»
