import Std

/- 《辽宁省母婴保健条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285f1c5f1e4f
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省母婴保健条例»

/- 原文
第二十三条　新生儿父母或者其他监护人应当在新生儿出生两周内，持《孕产妇保健册》和《儿童保健手册》到指定的医疗保健机构办理新生儿《出生医学证明》，进行儿童保健登记，按时接受体格检查和预防接种。
-/

/- 办理出生医学证明。父母或其他监护人于新生儿出生两周内，持两份指定手册到指定机构办理。 -/
def birthCertificateProcedure (daysSinceBirth : Nat) (parent otherGuardian designatedOffice
    maternalBooklet childBooklet : Prop) : Prop :=
  (parent ∨ otherGuardian) ∧ daysSinceBirth ≤ 14 ∧ designatedOffice ∧
    maternalBooklet ∧ childBooklet

theorem birthCertificateBothBooklets (days : Nat) (p g office maternal child : Prop)
    (h : birthCertificateProcedure days p g office maternal child) : maternal ∧ child :=
  h.2.2.2

example : birthCertificateProcedure 14 False True True True True :=
  ⟨Or.inr trivial, by decide, trivial, trivial, trivial⟩

example : ¬ birthCertificateProcedure 14 True False True False True :=
  fun h => (birthCertificateBothBooklets _ _ _ _ _ _ h).1

/- 原文
第二十八条　对医疗保健机构出具的婚前医学检查、遗传病诊断、产前诊断结果持有异议的当事人，可以在接到检查、诊断结果15日内向当地母婴保健医学技术鉴定委员会提出医学技术鉴定的书面申请，同时提供有关资料，并按规定交纳鉴定费用。
-/

/- 书面鉴定申请程序。接到有异议的结果十五日内，向当地鉴定委员会提出书面申请，同时提供有关资料并按规定交费。 -/
def reviewApplication (daysSinceReceipt : Nat) (disputesResult localCommittee written
    submittedMaterials paidAsRequired : Prop) : Prop :=
  disputesResult ∧ daysSinceReceipt ≤ 15 ∧ localCommittee ∧ written ∧
    submittedMaterials ∧ paidAsRequired

theorem reviewApplicationFormalities (days : Nat) (dispute committee written materials paid : Prop)
    (h : reviewApplication days dispute committee written materials paid) :
    written ∧ materials ∧ paid :=
  h.2.2.2

example : reviewApplication 15 True True True True True :=
  ⟨trivial, by decide, trivial, trivial, trivial, trivial⟩

example : ¬ reviewApplication 16 True True True True True :=
  fun h => (by decide : ¬ 16 ≤ 15) h.2.1

end LocalLaw.«辽宁省».«本级».«辽宁省母婴保健条例»
