import Std

/- 《河北省中小企业促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
-/

namespace LocalLaw.«河北省».«本级».«河北省中小企业促进条例»

/- 原文
第十三条　鼓励高等学校、科研机构等事业单位科研人员携带科研项目和成果离岗创业，在本省行政区域内创办中小企业的，经原单位同意，可以在三年内保留人事关系。离岗创业期间，与原单位其他在岗人员在职称评聘、岗位等级晋升等方面享有同等的权利；离岗创业期间取得的科技开发或者转化成果，可以作为其职称评聘的依据。科研人员离岗创业期间经协商可以提前回原单位，并按照规定享受相应的政策待遇。
-/

/- 科研人员离岗创业期间的人事关系。在省内创办中小企业并获原单位同意，可以在三年内保留人事关系 -/
def MayRetainPersonnelRelationship
    (institutionResearcher leavesWithResearch startsLocalSme employerConsents : Bool)
    (years : Nat) : Prop :=
  institutionResearcher = true ∧ leavesWithResearch = true ∧
    startsLocalSme = true ∧ employerConsents = true ∧ years ≤ 3

theorem retentionWithinThreeYears (years : Nat) (h : years ≤ 3) :
    MayRetainPersonnelRelationship true true true true years :=
  ⟨rfl, rfl, rfl, rfl, h⟩

example : MayRetainPersonnelRelationship true true true true 3 := by
  unfold MayRetainPersonnelRelationship
  decide
example : ¬ MayRetainPersonnelRelationship true true true false 2 := by
  unfold MayRetainPersonnelRelationship
  decide
example : ¬ MayRetainPersonnelRelationship true true true true 4 := by
  unfold MayRetainPersonnelRelationship
  decide

/- 原文
第五十八条　任何单位不得违反法律、法规向中小企业收取费用，不得实施没有法律、法规依据的罚款，不得向中小企业摊派财物。中小企业对违反上述规定的行为有权拒绝和举报、控告。
-/

/- 针对中小企业的收费、罚款和摊派。违法收费、无法律法规依据的罚款和摊派财物均属于本条禁止的行为 -/
def SmeMayRefuse (unlawfulFee unsupportedFine apportionsProperty : Bool) : Prop :=
  unlawfulFee = true ∨ unsupportedFine = true ∨ apportionsProperty = true

theorem apportionmentAllowsRefusal (fee fine : Bool) :
    SmeMayRefuse fee fine true :=
  Or.inr (Or.inr rfl)

example : SmeMayRefuse false true false := by
  unfold SmeMayRefuse
  decide
example : ¬ SmeMayRefuse false false false := by
  unfold SmeMayRefuse
  decide

end LocalLaw.«河北省».«本级».«河北省中小企业促进条例»
