import Std

/- 《扬州市产业科创促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-01-24，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市产业科创促进条例»

/- 原文
第三十条　市、县（市、区）人民政府应当建立健全产业科创资源共享机制，为产业科创活动提供大型科学仪器设施、科技文献、科学数据等开放共享和增值服务。发挥科技创新券在科技资源共享中的促进、引导作用。
利用财政性资金购置、建设的科技资源，除有保密要求和特殊规定外，资源管理单位应当在保证自身使用需求的前提下，面向社会开放共享。鼓励以社会资金购置、建设的科技资源向社会开放共享。
-/

/- 第二款第一句，财政性资金购建科技资源的社会开放共享。财政购建的科技资源在满足单位自身使用需求且无保密要求或特殊规定时，资源管理单位承担面向社会开放共享义务 -/
def fiscalSharingRequired (fiscalFunding ownNeedsMet confidential specialRule : Bool) : Bool :=
  fiscalFunding && ownNeedsMet && !confidential && !specialRule

theorem fiscalSharingExceptions (fiscalFunding ownNeedsMet : Bool) :
    fiscalSharingRequired fiscalFunding ownNeedsMet true false = false ∧
    fiscalSharingRequired fiscalFunding ownNeedsMet false true = false := by
  cases fiscalFunding <;> cases ownNeedsMet <;> decide

example : fiscalSharingRequired true true false false = true := by decide
example : fiscalSharingRequired true false false false = false := by decide

/- 原文
第三十五条　市、县（市、区）人民政府科学技术、财政等行政主管部门应当对科技计划项目申报、评审、立项、执行和验收进行监督，加强对财政性科技资金统筹，健全科技计划项目信用和经费管理机制，强化项目绩效评价，提高资金配置效率和使用效益。资金管理和使用情况应当接受审计、财政等行政主管部门的监督检查。
监察、财政、审计、科技等主管部门加强监察监督、财会监督、审计监督与日常监督的贯通协调，实行监督检查信息共享、结果互认。
-/

/- 第一款第一句，科技计划项目监督的环节范围。市、县（市、区）人民政府科学技术、财政等行政主管部门对申报、评审、立项、执行、验收实施监督 -/
def projectOversightComplete (application review approval execution acceptance : Bool) : Bool :=
  application && review && approval && execution && acceptance

theorem acceptanceNeededForProjectOversight (acceptance : Bool) :
    projectOversightComplete true true true true acceptance = acceptance := by
  rfl

example : projectOversightComplete true true true true true = true := by decide
example : projectOversightComplete true false true true true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市产业科创促进条例»
