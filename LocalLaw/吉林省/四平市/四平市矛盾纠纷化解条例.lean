import Std

/- 《四平市矛盾纠纷化解条例》
四平市人民代表大会常务委员会 · 索引公布日 2025-04-02，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
-/

namespace LocalLaw.«吉林省».«四平市».«四平市矛盾纠纷化解条例»

/- 原文
第十四条　承担矛盾纠纷化解职能的单位、组织收到当事人化解矛盾纠纷申请的，应当按照下列规定化解矛盾纠纷：
（一）申请解决事项属于其职责范围的，进行实质化解；
（二）申请解决事项不属于其职责范围的，移送相关单位或者告知当事人向有权处理的单位提出申请；
（三）申请解决事项跨区域、跨部门、跨行业或者重大疑难复杂的，提请共同上级主管单位或者统筹协调社会治安综合治理的部门解决。
-/

/- 三项申请处理路径。跨区域、跨部门、跨行业或者重大疑难复杂的申请提请协调解决，一般申请按职责范围实质化解或移送、告知 -/
inductive DisputeApplicationRoute where
  | resolveOnMerits | transferOrInform | seekCoordination
  deriving DecidableEq

def disputeApplicationRoute (withinDuties crossRegion crossDepartment crossIndustry
    majorDifficultComplex : Bool) : DisputeApplicationRoute :=
  if crossRegion || crossDepartment || crossIndustry || majorDifficultComplex then
    .seekCoordination
  else if withinDuties then
    .resolveOnMerits
  else
    .transferOrInform

theorem crossDepartmentApplicationReferred (within region industry complex : Bool) :
    disputeApplicationRoute within region true industry complex = .seekCoordination := by
  simp [disputeApplicationRoute]

example : disputeApplicationRoute true false true false false = .seekCoordination := by decide
example : disputeApplicationRoute true false false false false = .resolveOnMerits := by decide
example : disputeApplicationRoute false false false false false = .transferOrInform := by decide

end LocalLaw.«吉林省».«四平市».«四平市矛盾纠纷化解条例»
