import Std

/- 《江苏省非物质文化遗产保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2013-01-15
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
-/

namespace LocalLaw.«江苏省».«本级».«江苏省非物质文化遗产保护条例»

/- 原文
第十四条　文化主管部门和其他有关部门对在调查中取得的非物质文化遗产资料和实物，应当妥善保存，防止损毁、流失；其他有关部门取得的资料复制件、实物图片及电子档案，应当汇总后提交同级文化主管部门保存。
-/

/- 调查资料的汇总提交。其他有关部门在调查中取得的资料复制件、实物图片、电子档案应汇总后提交同级文化主管部门保存 -/
def mustSubmitSurveyCopies (otherDepartment obtainedInSurvey : Bool)
    (documentCopy objectPhoto digitalRecord : Bool) : Prop :=
  otherDepartment = true ∧ obtainedInSurvey = true ∧
    (documentCopy = true ∨ objectPhoto = true ∨ digitalRecord = true)

theorem submission_requires_listed_material
    {department survey copy photo record : Bool}
    (h : mustSubmitSurveyCopies department survey copy photo record) :
    department = true ∧ (copy = true ∨ photo = true ∨ record = true) :=
  ⟨h.1, h.2.2⟩

example : mustSubmitSurveyCopies true true false true false := by
  unfold mustSubmitSurveyCopies
  decide

example : ¬ mustSubmitSurveyCopies true false true false false := by
  unfold mustSubmitSurveyCopies
  decide

/- 原文
第二十五条　对列入非物质文化遗产代表性项目名录的项目，文化主管部门可以认定保护单位和代表性传承人。
认定保护单位和代表性传承人，应当经五名以上专家评议、专家评审委员会审议并公示。公示有异议的，按照本条例第二十条第二款的规定处理。
-/

/- 名录项目的认定程序。保护单位或代表性传承人的认定要求项目列入名录，至少五名专家评议，经专家评审委员会审议并公示，如有异议须按第二十条第二款处理 -/
def recognitionRequirements (listed : Bool) (expertCount : Nat)
    (committeeDeliberated publicized objection processedUnderArticle20 : Bool) : Prop :=
  listed = true ∧ 5 ≤ expertCount ∧ committeeDeliberated = true ∧
    publicized = true ∧ (objection = false ∨ processedUnderArticle20 = true)

theorem unresolved_objection_blocks_recognition
    (listed : Bool) (experts : Nat) (deliberated publicized : Bool) :
    ¬ recognitionRequirements listed experts deliberated publicized true false := by
  intro h
  rcases h.2.2.2.2 with impossible | impossible <;> contradiction

example : recognitionRequirements true 5 true true false false := by
  unfold recognitionRequirements
  decide

example : ¬ recognitionRequirements true 4 true true false false := by
  unfold recognitionRequirements
  decide

end LocalLaw.«江苏省».«本级».«江苏省非物质文化遗产保护条例»
