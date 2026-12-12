import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第三条（节选）　发展全域旅游应当贯彻新发展理念，发挥资源优势，坚持统筹协调、融合发展、因地制宜、共建共享的原则，
多项原则分项复核
-/
def check_6d8022041311_3 : Rule :=
  ⟨"发展全域旅游应当贯彻新发展理念，发挥资源优势，", "坚持", "统筹协调", "融合发展", ["因地制宜", "共建共享"]⟩
theorem rule_6d8022041311_3 (e : Evidence) :
    review check_6d8022041311_3 e = .met ↔ confirmed check_6d8022041311_3 e :=
  met_iff check_6d8022041311_3 e
example : tests check_6d8022041311_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本，法治和德治相结合，发挥群众主体作用，遵循统筹推进、社会共促、重在养成、奖惩并举的原则。
多项原则分项复核
-/
def check_bae0ef3174bd_3 : Rule :=
  ⟨"文明行为促进工作应当坚持以人为本，法治和德治相结合，发挥群众主体作用，", "遵循", "统筹推进", "社会共促", ["重在养成", "奖惩并举"]⟩
theorem rule_bae0ef3174bd_3 (e : Evidence) :
    review check_bae0ef3174bd_3 e = .met ↔ confirmed check_bae0ef3174bd_3 e :=
  met_iff check_bae0ef3174bd_3 e
example : tests check_bae0ef3174bd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第四条（节选）　文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，遵循属地管理、分级负责的原则。
并列原则分项复核
-/
def check_02008b6a3c1d_4 : Rule :=
  ⟨"文物工作贯彻保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "属地管理", "分级负责", []⟩
theorem rule_02008b6a3c1d_4 (e : Evidence) :
    review check_02008b6a3c1d_4 e = .met ↔ confirmed check_02008b6a3c1d_4 e :=
  met_iff check_02008b6a3c1d_4 e
example : tests check_02008b6a3c1d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四条（节选）　本市机动车停车工作坚持政府主导、统筹规划、共治共享、高效利用的原则。
多项原则分项复核
-/
def check_59751a7ced43_4 : Rule :=
  ⟨"本市机动车停车工作", "坚持", "政府主导", "统筹规划", ["共治共享", "高效利用"]⟩
theorem rule_59751a7ced43_4 (e : Evidence) :
    review check_59751a7ced43_4 e = .met ↔ confirmed check_59751a7ced43_4 e :=
  met_iff check_59751a7ced43_4 e
example : tests check_59751a7ced43_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三条（节选）　海上交通安全工作坚持以人为本、安全第一、预防为主、便利通行、综合治理的原则，
多项原则分项复核
-/
def check_7d936bc43c44_3 : Rule :=
  ⟨"海上交通安全工作", "坚持", "以人为本", "安全第一", ["预防为主", "便利通行", "综合治理"]⟩
theorem rule_7d936bc43c44_3 (e : Evidence) :
    review check_7d936bc43c44_3 e = .met ↔ confirmed check_7d936bc43c44_3 e :=
  met_iff check_7d936bc43c44_3 e
example : tests check_7d936bc43c44_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第四十二条（节选）　港口建设坚持深水深用、节约高效、合理利用、有序开发的原则，
多项原则分项复核
-/
def check_12cac828da32_42 : Rule :=
  ⟨"港口建设", "坚持", "深水深用", "节约高效", ["合理利用", "有序开发"]⟩
theorem rule_12cac828da32_42 (e : Evidence) :
    review check_12cac828da32_42 e = .met ↔ confirmed check_12cac828da32_42 e :=
  met_iff check_12cac828da32_42 e
example : tests check_12cac828da32_42 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十五条（节选）　业主、物业使用人使用物业，应当按照有利于物业安全使用、外观整洁以及公平合理、不损害公共利益和他人利益的原则，
多项原则分项复核
-/
def check_72c390d7a7aa_55 : Rule :=
  ⟨"业主、物业使用人使用物业，应当", "按照", "有利于物业安全使用", "外观整洁以及公平合理", ["不损害公共利益和他人利益"]⟩
theorem rule_72c390d7a7aa_55 (e : Evidence) :
    review check_72c390d7a7aa_55 e = .met ↔ confirmed check_72c390d7a7aa_55 e :=
  met_iff check_72c390d7a7aa_55 e
example : tests check_72c390d7a7aa_55 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第三条（节选）　阳光海岸生态保护应当尊重自然、顺应自然、保护自然，遵循科学规划、海陆统筹、保护优先、损害担责的原则。
多项原则分项复核
-/
def check_1fb9812f3fb9_3 : Rule :=
  ⟨"阳光海岸生态保护应当尊重自然、顺应自然、保护自然，", "遵循", "科学规划", "海陆统筹", ["保护优先", "损害担责"]⟩
theorem rule_1fb9812f3fb9_3 (e : Evidence) :
    review check_1fb9812f3fb9_3 e = .met ↔ confirmed check_1fb9812f3fb9_3 e :=
  met_iff check_1fb9812f3fb9_3 e
example : tests check_1fb9812f3fb9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
