import Std

/-
《北京市实施《中华人民共和国职业教育法》办法》 · 1997年9月5日通过，1997年10月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
-/

namespace LocalLaw.«北京市».«职业教育»

/- 原文
第十条
在本市行政区域内设立职业学校和职业培训机构应当具备法律规定的基本条件，并经过审批。职业学校和职业培训机构设立、变更、终止的审批办法，由市人民政府规定。
-/

-- 限于在北京市设立职业学校或职业培训机构的条件和审批，不涉及变更、终止或具体审批办法。
@[reducible]
def establishmentMeetsArticle (legalConditions approved : Bool) : Prop :=
  legalConditions = true ∧ approved = true

theorem qualifiedEstablishmentRequiresApproval (approved : Bool) :
    establishmentMeetsArticle true approved ↔ approved = true := by
  simp [establishmentMeetsArticle]

example : establishmentMeetsArticle true true := by decide
example : ¬ establishmentMeetsArticle true false := by decide
example : ¬ establishmentMeetsArticle false true := by decide

end LocalLaw.«北京市».«职业教育»
