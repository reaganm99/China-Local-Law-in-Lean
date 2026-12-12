import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十二条（节选）　农村公路的运营应当坚持城乡统筹、以城带乡、城乡一体、客货并举、运邮结合的原则，
多项原则分项复核
-/
def check_3fee6be7c462_32 : Rule :=
  ⟨"农村公路的运营应当", "坚持", "城乡统筹", "以城带乡", ["城乡一体", "客货并举", "运邮结合"]⟩
theorem rule_3fee6be7c462_32 (e : Evidence) :
    review check_3fee6be7c462_32 e = .met ↔ confirmed check_3fee6be7c462_32 e :=
  met_iff check_3fee6be7c462_32 e
example : tests check_3fee6be7c462_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十三条（节选）　经营快递业务的企业应当坚持公平、公正、开放的原则，
多项原则分项复核
-/
def check_f974640b952f_23 : Rule :=
  ⟨"经营快递业务的企业应当", "坚持", "公平", "公正", ["开放"]⟩
theorem rule_f974640b952f_23 (e : Evidence) :
    review check_f974640b952f_23 e = .met ↔ confirmed check_f974640b952f_23 e :=
  met_iff check_f974640b952f_23 e
example : tests check_f974640b952f_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文节选
第四条（节选）　餐厨废弃物的管理，遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_c3fdeebea18a_4 : Rule :=
  ⟨"餐厨废弃物的管理，", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_c3fdeebea18a_4 (e : Evidence) :
    review check_c3fdeebea18a_4 e = .met ↔ confirmed check_c3fdeebea18a_4 e :=
  met_iff check_c3fdeebea18a_4 e
example : tests check_c3fdeebea18a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
