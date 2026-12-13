import Std

/- 《中山市电力设施保护条例》
中山市人民代表大会常务委员会 · 索引公布日 2017-10-17，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
-/

namespace LocalLaw.«广东省».«中山市».«中山市电力设施保护条例»

/- 原文
第四条　市电力主管部门负责本市辖区内电力设施保护工作的统筹、协调和监督，依法查处危害电力设施安全的违法行为，指导、监督电力企业、有关单位及个人做好电力设施保护工作，确保电力安全有序供应。
市电力主管部门可以组织有关单位协助开展电力设施保护工作，或者委托符合法定条件的单位实施行政执法，并对其执法工作进行监督和指导。
市公安、城管执法、发展改革、城乡规划、国土、建设、公路、农业、林业、海事、航道等部门应按照各自的职能分工，在其职责范围内做好电力设施保护和安全管理的相关工作。
-/

/- 行政执法委托的受托单位资格。市电力主管部门可以委托符合法定条件的单位实施行政执法，并对执法工作进行监督和指导。模型记录受托单位资格与监督指导。 -/
def delegatedPowerEnforcementCheck (eligible supervised guided : Bool) : Bool :=
  eligible && supervised && guided

theorem oversightDoesNotReplaceEligibility (supervised guided : Bool) :
    delegatedPowerEnforcementCheck false supervised guided = false := by cases supervised <;> cases guided <;> decide

example : delegatedPowerEnforcementCheck true true true = true := by decide
example : delegatedPowerEnforcementCheck true false true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市电力设施保护条例»
