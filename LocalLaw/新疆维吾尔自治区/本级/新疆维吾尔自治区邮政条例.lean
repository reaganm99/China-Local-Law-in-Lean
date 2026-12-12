import Std

/- 《新疆维吾尔自治区邮政条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区邮政条例»

/- 原文
第十四条　因实施城乡建设规划需要征收邮政营业场所、邮件处理场所的，城乡规划主管部门应当按照保障邮政普遍服务、方便用邮、就近设置和不少于原有面积的原则，重新设置邮政营业场所、邮件处理场所。
不符合前款规定的，不得批准征收。
-/

/- 因城乡建设规划需要征收邮政营业场所或邮件处理场所。重设须保障普遍服务、方便用邮、就近且面积不小于原面积；不合规不得批准。 -/
def postalReplacementCompliant (universalService convenient nearby : Bool)
    (oldArea newArea : Nat) : Prop :=
  universalService = true ∧ convenient = true ∧ nearby = true ∧ oldArea ≤ newArea

theorem smallerReplacementFails (oldArea newArea : Nat) (h : newArea < oldArea) :
    ¬ postalReplacementCompliant true true true oldArea newArea := by
  intro compliant
  exact (Nat.not_le_of_lt h) compliant.2.2.2

example : postalReplacementCompliant true true true 100 100 := by unfold postalReplacementCompliant <;> decide
example : ¬ postalReplacementCompliant true true false 100 120 := by unfold postalReplacementCompliant <;> decide

/- 原文
第五十条　邮政企业、快递企业应当向社会公布监督电话，设置监督信箱，受理用户举报或者投诉，并自接到用户举报或者投诉之日起十日内予以答复。
用户对处理结果有异议的，可以向邮政管理机构申诉，邮政管理机构应当自接到申诉之日起三十日内作出答复。
-/

/- 邮政企业、快递企业收到用户举报或投诉，以及邮政管理机构接到用户申诉。企业收到举报或投诉后十日内答复。用户对处理结果有异议时可申诉，机构自接到申诉起三十日内答复。 -/
inductive PostalReplyStage where
  | enterpriseComplaint
  | regulatorAppeal

def postalReplyTimely (stage : PostalReplyStage) (daysSinceReceipt : Nat) : Prop :=
  match stage with
  | .enterpriseComplaint => daysSinceReceipt ≤ 10
  | .regulatorAppeal => daysSinceReceipt ≤ 30

theorem dayElevenDistinguishesReplyStages :
    postalReplyTimely .regulatorAppeal 11 ∧ ¬ postalReplyTimely .enterpriseComplaint 11 :=
  ⟨by unfold postalReplyTimely; decide, by unfold postalReplyTimely; decide⟩

example : postalReplyTimely .enterpriseComplaint 10 := by unfold postalReplyTimely <;> decide
example : ¬ postalReplyTimely .regulatorAppeal 31 := by unfold postalReplyTimely <;> decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区邮政条例»
