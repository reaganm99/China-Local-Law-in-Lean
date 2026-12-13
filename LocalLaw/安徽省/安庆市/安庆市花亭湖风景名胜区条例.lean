import Std

/- 《安庆市花亭湖风景名胜区条例》
安庆市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市花亭湖风景名胜区条例»

/- 原文
第二十条　在风景区内禁止进行下列活动：
（一）开山、采石、开矿、开荒、烧砖瓦、烧石灰、修坟立碑或者损毁园林建筑、雕塑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）向水体排放、倾倒未经处理或者处理后未达标的污水；排放有毒有害气体或者倾倒其他污染物；
（四）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾以及其他固体废物；
（五）在道路、水上运输易飘洒散装货物不采取密闭或者其他措施防止物料遗撒；
（六）在景物、设施上刻划、涂污；
（七）损毁标界、标牌、座椅、垃圾箱等公共设施；
（八）攀折林木，损坏绿地，擅自采摘采挖野生花果、药材等；
（九）在非指定区域吸烟、烧香燃烛；
（十）捕猎野生动物，破坏水生植物；
（十一）在风景区内的航道、码头附近水域游泳、垂钓；
（十二）法律法规禁止的其他破坏风景名胜资源和公共设施的行为。
-/

/- 风景区内的禁止行为，建模第一项及第三至十二项。根据区内地点和所列活动判断禁止，未形式化第二项 -/
inductive ScenicConduct where
  | landscapeDamage | unlawfulDischarge | unauthorizedSolidWasteDisposal
  | bulkTransport (spillPrevention : Bool)
  | defacement | publicFacilityDamage | vegetationDamageOrUnauthorizedPicking
  | smokingOrFlame (designated : Bool)
  | huntingOrAquaticPlantDamage
  | swimmingOrFishing (nearWaterwayOrWharf : Bool)
  | otherLegallyProhibitedDamage | other
def listedScenicConduct : ScenicConduct → Bool
  | .landscapeDamage | .unlawfulDischarge | .unauthorizedSolidWasteDisposal
  | .defacement | .publicFacilityDamage | .vegetationDamageOrUnauthorizedPicking
  | .huntingOrAquaticPlantDamage | .otherLegallyProhibitedDamage => true
  | .bulkTransport prevention => !prevention
  | .smokingOrFlame designated => !designated
  | .swimmingOrFishing near => near
  | .other => false
def scenicProhibition (inside : Bool) (conduct : ScenicConduct) : Bool :=
  inside && listedScenicConduct conduct
theorem unprotected_bulk_transport_prohibited :
    scenicProhibition true (.bulkTransport false) = true := rfl
example : scenicProhibition true .defacement = true := rfl
example : scenicProhibition true (.bulkTransport true) = false := rfl
example : scenicProhibition false .defacement = false := rfl

/- 原文
第二十二条　在风景区内从事本条例第十三条、第二十条禁止范围以外的建设活动，应当经风景区管理机构审核同意后，依照有关法律、法规的规定办理审批手续。
-/

/- 风景区内未落入第十三条和第二十条禁止范围的建设。先经管理机构审核同意，再依法办理审批 -/
def constructionReviewApplies (inside construction barred13 barred20 : Bool) : Bool :=
  inside && construction && !barred13 && !barred20
def orderedConstructionApproval (consent approval : Option Nat) : Bool :=
  match consent, approval with
  | some consentOrder, some approvalOrder => decide (consentOrder < approvalOrder)
  | _, _ => false
theorem approval_must_follow_consent (consent approval : Nat) :
    orderedConstructionApproval (some consent) (some approval) = true ↔ consent < approval := by
  simp [orderedConstructionApproval]
example : orderedConstructionApproval (some 1) (some 2) = true := rfl
example : orderedConstructionApproval none (some 2) = false := rfl
example : constructionReviewApplies true true false true = false := rfl

end LocalLaw.«安徽省».«安庆市».«安庆市花亭湖风景名胜区条例»
