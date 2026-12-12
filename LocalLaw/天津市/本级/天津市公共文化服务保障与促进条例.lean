import Std

/- 《天津市公共文化服务保障与促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-09-29，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
-/

namespace LocalLaw.«天津市».«天津市公共文化服务保障与促进条例»

/- 原文
第五十二条　本市鼓励通过捐赠等方式设立公共文化服务基金，专门用于公共文化服务。自然人、法人和非法人组织按照国家和本市有关规定捐赠财产用于公共文化服务的，依法享受税收优惠。
捐赠人对于捐赠的公共文化设施可以留名纪念。捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，可以由捐赠人提出名称建议，文化等主管部门按照本市有关规定办理。
-/

/- 第二款名称建议。捐赠人可以就其单独捐赠或主要由其出资建设的公共文化设施提出名称建议 -/
def article52MayProposeName (publicCulturalFacility soleDonation mainConstructionFunder : Bool) : Prop :=
  publicCulturalFacility = true ∧ (soleDonation = true ∨ mainConstructionFunder = true)

theorem namingProposalAllowedByEitherFundingRoute :
    article52MayProposeName true true false ∧ article52MayProposeName true false true :=
  ⟨⟨rfl, Or.inl rfl⟩, ⟨rfl, Or.inr rfl⟩⟩

example : article52MayProposeName true true false := by
  unfold article52MayProposeName
  decide

example : ¬ article52MayProposeName true false false := by
  unfold article52MayProposeName
  decide

example : ¬ article52MayProposeName false true true := by
  unfold article52MayProposeName
  decide

end LocalLaw.«天津市».«天津市公共文化服务保障与促进条例»
