import Std

/- 《辽宁省专利条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-04-21，施行日 2022-04-21
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省专利条例»

/- 原文
第二十二条　专利管理部门处理专利案件（含调解专利纠纷、处理专利侵权纠纷、查处假冒专利行为，下同）按照下列分工执行：
（一）省专利管理部门负责全省范围内有重大影响的案件；依申请处理行为发生地涉及两个以上市的案件；
（二）市专利管理部门负责本市行政区域内发生的专利案件；
（三）县专利管理部门负责由上级专利管理部门委托的查处假冒专利行为、调解专利纠纷的案件。
-/

/- 第一项。省专利管理部门负责全省有重大影响的案件，以及依申请处理且行为发生地涉及至少两个市的案件 -/
def provincialPatentCase (majorImpact requested : Bool) (cities : Nat) : Prop :=
  majorImpact = true ∨ (requested = true ∧ 2 ≤ cities)

theorem provincialPatentCaseWithoutMajorImpact (requested : Bool) (cities : Nat) :
    provincialPatentCase false requested cities ↔ requested = true ∧ 2 ≤ cities := by
  simp [provincialPatentCase]

example : provincialPatentCase false true 2 := by unfold provincialPatentCase; decide
example : ¬ provincialPatentCase false true 1 := by unfold provincialPatentCase; decide
example : ¬ provincialPatentCase false false 3 := by unfold provincialPatentCase; decide
example : provincialPatentCase true false 1 := by unfold provincialPatentCase; decide

/- 原文
第二十九条　发展改革、经济和信息化、科学技术等行政部门应当将拥有专利的质量和数量，作为财政资金支持的研究开发、技术改造、高新技术产业化等项目立项和审批的重要条件，作为工程研究中心、工程技术中心、企业技术中心、重点实验室、工程实验室等认定和考核的指标。
-/

/- 财政资金支持项目的立项和审批。有关行政部门应当把专利质量与数量同时作为重要条件 -/
def patentProjectCriteriaMet (coveredProject qualityIncluded quantityIncluded : Bool) : Prop :=
  coveredProject = true → qualityIncluded = true ∧ quantityIncluded = true

theorem patentQuantityRequiredWithQuality (quantityIncluded : Bool) :
    patentProjectCriteriaMet true true quantityIncluded ↔ quantityIncluded = true := by
  simp [patentProjectCriteriaMet]

example : patentProjectCriteriaMet true true true := by unfold patentProjectCriteriaMet; decide
example : ¬ patentProjectCriteriaMet true true false := by unfold patentProjectCriteriaMet; decide
example : ¬ patentProjectCriteriaMet true false true := by unfold patentProjectCriteriaMet; decide

end LocalLaw.«辽宁省».«本级».«辽宁省专利条例»
