import Std

/- 《山西省动物防疫条例》
山西省人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-06-05
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
-/

namespace LocalLaw.«山西省».«本级».«山西省动物防疫条例»

/- 原文
第五条　县级以上人民政府应当将下列动物防疫工作经费纳入本级预算：
（一）动物疫病预防、监测、检测、流行病学调查、控制、净化、消灭以及应急物资储备经费；
（二）动物疫苗冷链体系建设、维护和运行经费；
（三）动物防疫执法经费；
（四）动物和动物产品检疫、检测经费；
（五）病死动物以及病害动物产品无害化处理工作经费；
（六）指定通道的动物防疫监督检查站建设、维护和运行经费；
（七）动物检疫证、章、标志工本费；
（八）畜牧兽医医疗卫生津贴、村级防疫员劳务报酬；
（九）其他动物防疫工作经费。
-/

/- 人员经费的预算义务。县级以上人民政府应将畜牧兽医医疗卫生津贴及村级防疫员劳务报酬纳入本级预算 -/
def personnelBudgetSatisfied (countyOrAbove allowanceBudgeted payBudgeted : Bool) : Prop :=
  countyOrAbove = true → allowanceBudgeted = true ∧ payBudgeted = true

theorem personnelBudgetRequiresBoth (allowanceBudgeted payBudgeted : Bool)
    (satisfied : personnelBudgetSatisfied true allowanceBudgeted payBudgeted) :
    allowanceBudgeted = true ∧ payBudgeted = true := satisfied rfl

example : personnelBudgetSatisfied true true true := by
  unfold personnelBudgetSatisfied
  decide
example : ¬ personnelBudgetSatisfied true false true := by
  unfold personnelBudgetSatisfied
  decide

/- 原文
第二十九条　承担动物检疫职责的机构及其工作人员违反本条例规定，有下列行为之一，由本级人民政府或者农业农村主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）无正当理由不履行检疫职责的；
（二）对未经检疫或者检疫不合格的动物、动物产品出具动物检疫证明、加施检疫标志，或者对检疫合格的动物、动物产品拒不出具动物检疫证明、加施检疫标志的；
（三）对附有动物检疫证明、检疫标志的动物、动物产品重复检疫的；
（四）从事与动物防疫有关的经营性活动，或者违法收取费用的；
（五）跨管辖区域出具动物检疫证明的；
（六）将检疫出证账号出借他人使用的；
（七）倒卖动物检疫证、章、标志的；
（八）其他未依照法律、法规履行职责的行为。
-/

/- 违法收费和经营活动的行政责任。法定责任主体从事本条禁止的经营活动或者违法收取费用的，由本级人民政府或者农业农村主管部门责令改正并通报批评 -/
def requiresCorrectionAndCriticism (coveredActor businessActivity unlawfulFee : Bool) : Bool :=
  coveredActor && (businessActivity || unlawfulFee)

theorem unlawfulFeeTriggersCorrectionAndCriticism (businessActivity : Bool) :
    requiresCorrectionAndCriticism true businessActivity true = true := by
  cases businessActivity <;> rfl

example : requiresCorrectionAndCriticism true true false = true := by decide
example : requiresCorrectionAndCriticism true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省动物防疫条例»
