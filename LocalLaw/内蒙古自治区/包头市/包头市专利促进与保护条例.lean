import Std

/- 《包头市专利促进与保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2009-05-22，施行日 2009-08-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市专利促进与保护条例»

/- 原文
第二十三条　下列专利纠纷，当事人可以请求市管理专利工作的部门调解，也可以直接向人民法院起诉：
（一） 侵犯专利权的纠纷；
（二） 专利申请权和专利权归属纠纷；
（三） 发明人、设计人资格纠纷；
（四） 职务发明创造的发明人、设计人的奖励和报酬纠纷；
（五） 发明专利申请公布后，专利权授予前使用发明专利而未支付费用的纠纷。
对前款第(五)项所列的纠纷，专利权人应当在专利权授予之后提出。
-/

/- 第五项纠纷的提出时点。对公布后、授权前使用且未付费的纠纷，专利权人在授权后提出 -/
def feeDisputeMayBeRaised (usedAfterPublication usedBeforeGrant unpaid grantBeforeFiling : Bool) : Bool :=
  usedAfterPublication && usedBeforeGrant && unpaid && grantBeforeFiling

theorem feeDisputeRequiresGrant (published beforeGrant unpaid : Bool) :
    feeDisputeMayBeRaised published beforeGrant unpaid false = false := by
  simp [feeDisputeMayBeRaised]

example : feeDisputeMayBeRaised true true true true = true := by decide
example : feeDisputeMayBeRaised true true false true = false := by decide
example : feeDisputeMayBeRaised true true true false = false := by decide

/- 原文
第三十条　市管理专利工作的部门处理专利纠纷、查处专利违法行为，可以根据需要依法行使下列职权：
（一） 询问有关当事人，调查与涉嫌违法行为有关的情况；
（二） 对当事人涉嫌违法行为的场所实施现场检查；
（三） 查阅、复制与涉嫌违法行为有关的合同、发票、账簿以及其他相关资料；
（四） 检查与涉嫌违法行为有关的产品，对有证据证明是假冒专利的产品，予以查封或者扣押；
（五） 法律法规规定的其他职权。
-/

/- 第四项检查与查封扣押。依法履职且有需要时可检查相关产品，查封或者扣押还须有假冒专利的证据 -/
def mayInspectPatentProduct (actingLawfully actionNeeded relatedProduct : Bool) : Bool :=
  actingLawfully && actionNeeded && relatedProduct

def maySealOrDetainPatentProduct
    (actingLawfully actionNeeded relatedProduct evidenceOfCounterfeiting : Bool) : Bool :=
  mayInspectPatentProduct actingLawfully actionNeeded relatedProduct && evidenceOfCounterfeiting

theorem inspectionWithoutCounterfeitEvidence (lawful needed related : Bool) :
    maySealOrDetainPatentProduct lawful needed related false = false := by
  simp [maySealOrDetainPatentProduct]

example : mayInspectPatentProduct true true true = true := by decide
example : maySealOrDetainPatentProduct true true true false = false := by decide
example : maySealOrDetainPatentProduct true true true true = true := by decide
example : maySealOrDetainPatentProduct true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市专利促进与保护条例»
