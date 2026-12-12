import Std

/- 《宁波市专利管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2012-04-09
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市专利管理条例»

/- 原文
第十三条　职务发明创造被授予专利权后二年内未实施的，发明人或者设计人在不改变专利权属的前提下，可以与单位约定自行实施。单位转让专利权的，发明人或者设计人在同等条件下有优先获得受让的权利。
-/

/- 职务发明自行实施与优先受让。获授专利权后二年内未实施且不改变权属时，发明人或设计人可与单位约定自行实施；单位转让时同等条件下享有优先受让权 -/
def mayAgreeOwnPractice (inventorOrDesigner : Bool) (elapsedYears : Nat)
    (unusedFirstTwoYears ownershipUnchanged : Bool) : Bool :=
  inventorOrDesigner && decide (2 ≤ elapsedYears) && unusedFirstTwoYears && ownershipUnchanged

def hasTransferPriority (inventorOrDesigner unitTransfers equalTerms : Bool) : Bool :=
  inventorOrDesigner && unitTransfers && equalTerms

theorem ownershipChangeBlocksAgreedPractice (eligible unused : Bool) (years : Nat) :
    mayAgreeOwnPractice eligible years unused false = false := by
  simp [mayAgreeOwnPractice]

example : mayAgreeOwnPractice true 2 true true = true := rfl
example : mayAgreeOwnPractice true 1 true true = false := rfl
example : hasTransferPriority true true true = true := rfl
example : hasTransferPriority true true false = false := rfl

/- 原文
第十四条　发明人或者设计人需要专利申请、咨询服务，但无能力支付专利服务费用的，可以向管理专利工作的部门申请服务援助。经审查，符合规定条件的，由管理专利工作的部门指定的专利服务机构提供服务援助。
-/

/- 专利服务援助的申请和提供。需要专利申请或咨询服务且无力支付费用的发明人或设计人，可以申请援助；经审查符合条件，由指定机构提供 -/
def mayRequestPatentAid (inventorOrDesigner needsApplicationService
    needsConsultation unableToPay : Bool) : Bool :=
  inventorOrDesigner && (needsApplicationService || needsConsultation) && unableToPay

def designatedProviderMustAssist (requestMade reviewConfirmsEligibility : Bool) : Bool :=
  requestMade && reviewConfirmsEligibility

theorem aidRequiresQualifiedReview (requestMade : Bool) :
    designatedProviderMustAssist requestMade false = false := by
  simp [designatedProviderMustAssist]

example : mayRequestPatentAid true false true true = true := rfl
example : mayRequestPatentAid true true false false = false := rfl
example : designatedProviderMustAssist true true = true := rfl
example : designatedProviderMustAssist true false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市专利管理条例»
