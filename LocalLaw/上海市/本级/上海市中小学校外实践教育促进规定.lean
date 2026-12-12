import Std

/- 《上海市中小学校外实践教育促进规定》
上海市人民代表大会常务委员会 · 索引公布日 2024-08-22，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
-/

namespace LocalLaw.«上海市».«上海市中小学校外实践教育促进规定»

/- 原文
第十一条　本市对校外实践教育场所实行分级管理，推动建立校外实践教育场所资源库。
市教育部门会同相关部门根据市校外实践教育场所评估办法开展评估，将符合标准的场所纳入市校外实践教育场所资源库。市校外实践教育场所评估办法，由市教育部门会同相关部门另行制定。
区教育部门可以结合本区实际，会同相关部门制定区评估办法并开展评估，将符合标准的场所纳入区校外实践教育场所资源库。
市、区校外实践教育场所资源库应当向社会公布，载明场所名称、地址、联系方式、开放时间、可容纳人数等内容，并实行动态调整。
-/

/- 第四款，市、区资源库的公开要求。资源库应公开，载明原文明列的五项信息，并实行动态调整。 -/
def directoryMeetsListedRequirements
    (publicized name address contact hours capacity dynamicallyUpdated : Bool) : Bool :=
  publicized && name && address && contact && (hours && capacity) && dynamicallyUpdated

theorem directoryIncludesVisitInformation
    (publicized name address contact hours capacity dynamicallyUpdated : Bool)
    (h : directoryMeetsListedRequirements publicized name address contact
      hours capacity dynamicallyUpdated = true) : hours = true ∧ capacity = true := by
  unfold directoryMeetsListedRequirements at h
  have fields := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp h).1).2
  exact Bool.and_eq_true_iff.mp fields

example : directoryMeetsListedRequirements true true true true true true true = true := by decide
example : directoryMeetsListedRequirements true true true true true false true = false := by decide

end LocalLaw.«上海市».«上海市中小学校外实践教育促进规定»
