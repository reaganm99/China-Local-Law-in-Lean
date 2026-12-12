import Std

/- 《江苏省实施《中华人民共和国工会法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国工会法》办法»

/- 原文
第十一条　工会委员会由会员大会或者会员代表大会民主选举产生。企业法定代表人、主要行政负责人、合伙人以及他们的近亲属不得作为本企业工会委员会成员的人选，分管劳动、工资、人事的企业负责人不宜兼任工会主席、副主席。
工会主席、副主席实行任期制，可以连选连任。上级工会可以推荐基层工会主席候选人。
-/

/- 本企业工会委员会人选资格限制。企业法定代表人、主要行政负责人、合伙人以及他们的近亲属不得作为本企业工会委员会成员人选。 -/
def barredFromEnterpriseUnionCommittee (legalRepresentative chiefAdministrator partner closeRelativeOfAny : Bool) : Bool :=
  legalRepresentative || chiefAdministrator || partner || closeRelativeOfAny

theorem candidateExclusionApplies (legalRepresentative chiefAdministrator partner closeRelativeOfAny : Bool) :
    barredFromEnterpriseUnionCommittee legalRepresentative chiefAdministrator partner closeRelativeOfAny = true ↔
      legalRepresentative = true ∨ chiefAdministrator = true ∨ partner = true ∨ closeRelativeOfAny = true := by
  cases legalRepresentative <;> cases chiefAdministrator <;> cases partner <;>
    cases closeRelativeOfAny <;> decide

example : barredFromEnterpriseUnionCommittee false false false true = true := by decide
example : barredFromEnterpriseUnionCommittee false false false false = false := by decide

/- 原文
第三十二条　用人单位少拨缴或者拖延拨缴工会经费的，基层工会或者上级工会应当及时催缴，经催缴无效的，从欠缴之日起按照国家有关规定加收滞纳金。
-/

/- 工会经费催缴和滞纳金。用人单位少拨缴或拖延拨缴工会经费时，基层工会或上级工会应及时催缴。催缴无效的，按国家规定从欠缴之日起加收滞纳金。 -/
def unionDuesCollectionRequired (underpaid delayed : Bool) : Bool :=
  underpaid || delayed

def unionDuesLateFeeApplies (underpaid delayed collectionFailed : Bool) : Bool :=
  unionDuesCollectionRequired underpaid delayed && collectionFailed

theorem lateFeeRequiresFailedCollection (underpaid delayed collectionFailed : Bool) :
    unionDuesLateFeeApplies underpaid delayed collectionFailed = true ↔
      (underpaid = true ∨ delayed = true) ∧ collectionFailed = true := by
  cases underpaid <;> cases delayed <;> cases collectionFailed <;> decide

example : unionDuesLateFeeApplies false true true = true := by decide
example : unionDuesLateFeeApplies true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国工会法》办法»
