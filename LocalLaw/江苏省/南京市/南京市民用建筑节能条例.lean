import Std

/- 《南京市民用建筑节能条例》
南京市人民代表大会常务委员会 · 索引公布日 2019-10-10，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市民用建筑节能条例»

/- 原文
第二十八条　房地产开发企业销售商品房，应当在销售现场公示所售商品房使用的节能材料、采取的节能措施、能源消耗指标，以及保护要求、保温工程保修期等信息，并在商品房买卖合同、质量保证书和使用说明书中载明。
-/

/- 商品房销售节能信息披露地点和文书。房地产开发企业销售商品房时，应现场公示节能信息，并在买卖合同、质量保证书、使用说明书中载明。 -/
def energyDisclosureComplete (atSalesSite inContract inWarranty inManual : Bool) : Prop :=
  atSalesSite = true ∧ inContract = true ∧ inWarranty = true ∧ inManual = true

theorem disclosure_includes_user_manual {site contract warranty manual}
    (h : energyDisclosureComplete site contract warranty manual) : manual = true :=
  h.2.2.2

example : energyDisclosureComplete true true true true := by
  unfold energyDisclosureComplete
  decide
example : ¬ energyDisclosureComplete true true true false := by
  unfold energyDisclosureComplete
  decide

/- 原文
第五十条　本条例所称的大型公共建筑，是指单体建筑面积二万平方米以上的商业、旅游、教育、卫生、文化、体育、通信和交通运输等建筑。
-/

/- 大型公共建筑的单体建筑面积。商业、旅游、教育、卫生、文化、体育、通信、交通运输等类别建筑按单体面积二万平方米以上划分。 -/
def largePublicBuilding (qualifyingCategory : Bool) (individualAreaSqM : Nat) : Prop :=
  qualifyingCategory = true ∧ 20000 ≤ individualAreaSqM

theorem large_public_building_at_threshold :
    largePublicBuilding true 20000 := by
  unfold largePublicBuilding
  decide

example : largePublicBuilding true 20001 := by
  unfold largePublicBuilding
  decide
example : ¬ largePublicBuilding true 19999 := by
  unfold largePublicBuilding
  decide
example : ¬ largePublicBuilding false 20001 := by
  unfold largePublicBuilding
  decide

end LocalLaw.«江苏省».«南京市».«南京市民用建筑节能条例»
