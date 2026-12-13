import Std

/- 《张掖市农田防护林建设管理条例》
张掖市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市农田防护林建设管理条例»

/- 原文
第三条　农田防护林建设管理遵循政府主导、社会参与、统一规划、保护优先、永续利用的原则。
-/

/- 建设管理原则。建设管理同时遵循政府主导、社会参与、统一规划、保护优先和永续利用。 -/
def principles (government society plan protection sustainable : Bool) : Bool := government && society && plan && protection && sustainable
theorem principles_boundary (g p c s : Bool) : principles g false p c s = false := by cases g <;> rfl
example : principles true true true true true = true := by decide
example : principles true true false true true = false := by decide

/- 原文
第十二条　农田防护林建设应当优先使用耐旱、耐盐碱、抗风沙的乡土树种和林木良种，注重优化树种结构和配置模式。不得引进危害生物安全的外来树种，不得使用未经检疫、带有病虫害的林木种苗以及其他不符合质量标准的苗木。
-/

/- 苗木质量标准。禁止使用不符合质量标准的苗木。 -/
def qualityBar (acceptedStandard selected : Bool) : Bool := selected && !acceptedStandard
theorem qualityBar_boundary (s : Bool) : qualityBar true s = false := by cases s <;> decide
example : qualityBar false true = true := by decide
example : qualityBar false false = false := by decide

/- 原文
第十八条　农田防护林采伐应当遵循自然规律，科学有序进行，优先采用分段或者分行采伐方式；严禁采伐干旱缺水、沙化严重等区域的农田防护林。
每年5月1日至10月31日为全市林木禁伐期。禁伐期内除林业有害生物防治、森林防火、应对自然灾害、重大项目建设等情形外，禁止林木采伐。
-/

/- 每年禁伐期。以月日编码计算五月一日至十月三十一日的闭区间，输入为有效月日。 -/
def closedSeason (month day : Nat) : Bool := decide (501 ≤ month * 100 + day ∧ month * 100 + day ≤ 1031)
theorem closedSeason_boundary : closedSeason 5 1 = true ∧ closedSeason 10 31 = true := by decide
example : closedSeason 10 1 = true := by decide
example : closedSeason 11 1 = false := by decide

/- 原文
第二十一条　禁止擅自占用或者改变农田防护林地用途，确需占用或者征收、征用农田防护林地，应当依法办理相关手续。
-/

/- 用地手续。确需占用、征收或征用防护林地均须办理手续。 -/
def needsProcedure (occupy expropriate requisition : Bool) : Bool := occupy || expropriate || requisition
theorem needsProcedure_boundary : needsProcedure true false false = true := by decide
example : needsProcedure false false true = true := by decide
example : needsProcedure false false false = false := by decide

/- 原文
第二十二条　农田防护林经营单位和个人应当对其经营范围内的林业有害生物进行防治，发生一般性林业有害生物危害时，应当及时向市、县（区）林业和草原主管部门报告，按要求予以除治；发生重大和危险性林业有害生物危害时，应当按照市、县（区）人民政府统一要求，配合控制和防止林业有害生物扩散和蔓延。
需要伐除的农田防护林病虫木，经市、县（区）林业和草原主管部门进行林业有害生物防治检疫鉴定后伐除，并按有关规定就地进行除害处理。
市、县（区）林业和草原主管部门应当加强农田防护林有害生物调查、监测和预报工作，做好防治技术指导和服务工作。
-/

/- 一般危害报告程序。经营单位或个人发现经营范围内一般性危害时须及时向主管部门报告。 -/
def mustReport (withinOperation ordinaryHarm : Bool) : Bool := withinOperation && ordinaryHarm
theorem mustReport_boundary (h : Bool) : mustReport false h = false := by rfl
example : mustReport true true = true := by decide
example : mustReport true false = false := by decide

/- 原文
第二十八条　违反本条例规定，未按要求完成农田防护林更新造林任务的，由市、县（区）林业和草原主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 逾期未完成的罚款上限。逾期未完成时可罚，金额不超过所需费用二倍。 -/
def fineWithinCap (overdue : Bool) (cost amount : Nat) : Bool := overdue && decide (amount ≤ 2 * cost)
theorem fineWithinCap_boundary (c : Nat) : fineWithinCap true c (2 * c) = true := by simp [fineWithinCap]
example : fineWithinCap true 100 199 = true := by decide
example : fineWithinCap true 100 201 = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖市农田防护林建设管理条例»
