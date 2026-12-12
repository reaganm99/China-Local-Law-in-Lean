import Std

/- 《温州市企业商业秘密保护规定》
温州市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
-/

namespace LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定»

/- 原文
第六条　企业应当对本单位合法拥有的技术信息、经营信息等商业信息进行核查、识别，确定需要纳入商业秘密管理的商业信息范围，并可以根据需要采取文字、数据、符号、图形、图像、视频和音频等方式记录商业秘密。
-/

/- 核查识别及确定管理范围。以依法持有商业信息为前提，检查核查、识别、确定管理范围三项步骤 -/
def managementScopeComplete (verified identified scopeSet : Bool) : Bool :=
  verified && identified && scopeSet

theorem managementScopeRequiresThreeSteps (verified identified scopeSet : Bool) :
    managementScopeComplete verified identified scopeSet = true ↔
    verified = true ∧ identified = true ∧ scopeSet = true := by
  cases verified <;> cases identified <;> cases scopeSet <;> decide

example : managementScopeComplete true true true = true := by decide
example : managementScopeComplete true true false = false := by decide

/- 原文
第十条　企业向行政机关、依法具有管理公共事务职能的组织提供的资料、信息中涉及商业秘密的，应当予以显著标识或者书面说明，并可以提出明确的保密要求；商业秘密不属于必须提供内容的，企业有权不予提供，也可以采取隐藏或者删除涉密信息、对涉密信息进行模糊化处理等隐密措施。
行政机关、依法具有管理公共事务职能的组织应当对行政管理过程中获取的涉及企业商业秘密的资料、信息依法履行保密义务。
-/

/- 提供涉商业秘密资料时的标识或书面说明。适用第一款所列提供场景时，显著标识与书面说明为可选的两种方式 -/
def identificationRequirementMet (coveredDisclosure marked written : Bool) : Bool :=
  !coveredDisclosure || marked || written

theorem identificationAllowsEitherMethod (marked written : Bool) :
    identificationRequirementMet true marked written = true ↔
    marked = true ∨ written = true := by
  cases marked <;> cases written <;> decide

example : identificationRequirementMet true false true = true := by decide
example : identificationRequirementMet true false false = false := by decide

end LocalLaw.«浙江省».«温州市».«温州市企业商业秘密保护规定»
