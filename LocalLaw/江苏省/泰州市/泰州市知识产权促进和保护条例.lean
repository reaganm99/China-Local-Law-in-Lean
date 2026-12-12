import Std

/- 《泰州市知识产权促进和保护条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-01-26，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市知识产权促进和保护条例»

/- 原文
第二十四条　负有知识产权管理职责的部门应当会同商务、卫生健康等部门，加强泰州早茶习俗、淮剧、溱潼会船、靖江宝卷、传统木船制造技艺等非物质文化遗产以及老字号、中医药等领域的知识产权保护，优化名录管理和分类服务，支持、指导相关单位、个人通过著作权登记、专利申请、商标注册、商业秘密保护等方式维护自身合法权益，实现传承和创新发展。
-/

/- 相关领域知识产权保护的列举途径。将著作权登记、专利申请、商标注册和商业秘密保护作为本条明确列举的支持指导途径，可同时采用多种。 -/
def article24UsesListedRoute (coveredField copyright patent trademark tradeSecret : Bool) :
    Bool :=
  coveredField && (copyright || patent || trademark || tradeSecret)

theorem article24TradeSecretRouteIsListed :
    article24UsesListedRoute true false false false true = true := by decide

example : article24UsesListedRoute true true false true false = true := by decide
example : article24UsesListedRoute true false false false false = false := by decide
example : article24UsesListedRoute false true false false false = false := by decide

/- 原文
第三十六条　自然人、法人和非法人组织有重复侵犯知识产权、拒不执行行政处理决定等知识产权违法行为，情节严重的，除依法承担法律责任外，负有知识产权管理职责的部门及有关部门可以采取下列措施：
（一）不适用告知承诺等便利化行政管理措施；
（二）列为重点监管对象，加强现场检查；
（三）在其申请政府补贴、政策支持事项中，作出相应限制；
（四）在政府知识产权表彰奖励活动中，作出相应限制；
（五）法律、法规规定的其他措施。
-/

/- 法定主体严重知识产权违法时可采取附加措施的条件。以自然人、法人或非法人组织为主体，对重复侵权、拒不执行行政处理决定等违法行为核对情节严重条件。满足时相关部门可以采取本条列举的措施。 -/
def article36SupplementalMeasuresAvailable
    (eligibleSubject repeatInfringement refusedDecision otherViolation serious : Bool) : Bool :=
  eligibleSubject && (repeatInfringement || refusedDecision || otherViolation) && serious

theorem article36SeriousnessIsRequired
    (repeatInfringement refusedDecision otherViolation : Bool) :
    article36SupplementalMeasuresAvailable true repeatInfringement refusedDecision
      otherViolation false = false := by
  simp [article36SupplementalMeasuresAvailable]

example : article36SupplementalMeasuresAvailable true true false false true = true := by decide
example : article36SupplementalMeasuresAvailable true false true false true = true := by decide
example : article36SupplementalMeasuresAvailable true false true false false = false := by decide
example : article36SupplementalMeasuresAvailable true false false false true = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市知识产权促进和保护条例»
