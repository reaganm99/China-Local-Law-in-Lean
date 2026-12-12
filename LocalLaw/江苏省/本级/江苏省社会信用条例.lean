import Std

/- 《江苏省社会信用条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
-/

namespace LocalLaw.«江苏省».«本级».«江苏省社会信用条例»

/- 原文
第二十七条　认定失信行为应当以下列具有法律效力的文书为依据：
（一）生效的裁判文书、仲裁文书；
（二）行政处罚、行政强制、行政裁决等行政行为决定文书；
（三）法律、法规或者国家有关文件规定可以作为认定失信行为依据的其他文书。
-/

/- 认定失信行为的文书依据。认定失信行为须依据具有法律效力的裁判或仲裁文书、行政行为决定文书，或者法律、法规或国家有关文件规定可用的其他文书。 -/
inductive CreditDocumentKind where
  | judgmentOrArbitration
  | administrativeDecision
  | other

def creditDocumentQualifies (kind : CreditDocumentKind)
    (legallyEffective authorizedOther : Bool) : Bool :=
  legallyEffective && (match kind with
    | .judgmentOrArbitration | .administrativeDecision => true
    | .other => authorizedOther)

theorem otherDocumentRequiresAuthorization (legallyEffective : Bool) :
    creditDocumentQualifies .other legallyEffective false = false := by
  cases legallyEffective <;> decide

example : creditDocumentQualifies .administrativeDecision true false = true := by decide
example : creditDocumentQualifies .judgmentOrArbitration false true = false := by decide

/- 原文
第三十六条　纳入地方公共信用信息补充目录的失信信息应当限制在下列范围：
（一）行政处罚、行政强制、行政裁决等行政行为中反映信用主体违法失信的信息；
（二）在信用承诺中虚假承诺或者不履行承诺的信息；
（三）提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息；
（四）违反诚信执业相关规范造成不良影响的信息；
（五）拒不履行生效法律文书确定义务的信息；
（六）地方性法规规定的其他失信行为的信息。
-/

/- 纳入地方公共信用信息补充目录的失信信息范围。信息须属于本条六类范围之一。违反诚信执业规范须造成不良影响，拒不履行的义务须由生效法律文书确定。 -/
def supplementalCatalogScope
    (administrativeRecord brokenCreditCommitment falsification professionalBreach
      adverseImpact refusedEffectiveLegalDuty otherLocalStatutoryAct : Bool) : Bool :=
  administrativeRecord || brokenCreditCommitment || falsification ||
    (professionalBreach && adverseImpact) || refusedEffectiveLegalDuty ||
    otherLocalStatutoryAct

theorem professionalBreachRequiresAdverseImpact (professionalBreach adverseImpact : Bool) :
    supplementalCatalogScope false false false professionalBreach adverseImpact false false =
      (professionalBreach && adverseImpact) := by
  cases professionalBreach <;> cases adverseImpact <;> decide

example : supplementalCatalogScope false false false true true false false = true := by decide
example : supplementalCatalogScope false false false true false false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省社会信用条例»
