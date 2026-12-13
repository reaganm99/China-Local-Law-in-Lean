import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十九条（节选）　常务委员会工作机构可以对有关地方性法规的具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_7c2358d84109_59 : Rule :=
  ⟨"常务委员会工作机构", true, .regarding, "有关地方性法规的具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_7c2358d84109_59 (e : Evidence) :
    review check_7c2358d84109_59 e = .matched ↔ confirmed check_7c2358d84109_59 e :=
  matched_iff check_7c2358d84109_59 e
example : tests check_7c2358d84109_59 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第十五条（节选）　建设单位与物业买受人订立商品房买卖合同，应当将已备案的前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备清单及其产权归属资料等作为约定的内容。
将字限定与同案行为核对
-/
def check_72c390d7a7aa_15 : Rule :=
  ⟨"建设单位与物业买受人订立商品房买卖合同，", false, .object, "已备案的前期物业服务合同、临时管理规约、住宅小区配套建筑和设施设备清单及其产权归属资料等", "作为", "约定的内容"⟩
theorem rule_72c390d7a7aa_15 (e : Evidence) :
    review check_72c390d7a7aa_15 e = .matched ↔ confirmed check_72c390d7a7aa_15 e :=
  matched_iff check_72c390d7a7aa_15 e
example : tests check_72c390d7a7aa_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
