import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化的要求，坚持公开透明、公平公正、诚实守信、优化服务、廉洁高效和权责一致的原则，
多项原则分项复核
-/
def check_0935029951d5_3 : Rule :=
  ⟨"优化营商环境应当遵循市场化、法治化、国际化的要求，", "坚持", "公开透明", "公平公正", ["诚实守信", "优化服务", "廉洁高效和权责一致"]⟩
theorem rule_0935029951d5_3 (e : Evidence) :
    review check_0935029951d5_3 e = .met ↔ confirmed check_0935029951d5_3 e :=
  met_iff check_0935029951d5_3 e
example : tests check_0935029951d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三条（节选）　制定和实施城乡规划，应当以科学发展观为指导，遵循城乡一体、合理布局、节约土地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_57c46b0142f8_3 : Rule :=
  ⟨"制定和实施城乡规划，应当以科学发展观为指导，", "遵循", "城乡一体", "合理布局", ["节约土地", "集约发展和先规划后建设"]⟩
theorem rule_57c46b0142f8_3 (e : Evidence) :
    review check_57c46b0142f8_3 e = .met ↔ confirmed check_57c46b0142f8_3 e :=
  met_iff check_57c46b0142f8_3 e
example : tests check_57c46b0142f8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四条（节选）　文明行为促进工作应当坚持以人民为中心、共建共享、统筹推进、奖惩结合的原则，
多项原则分项复核
-/
def check_b1296230f444_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人民为中心", "共建共享", ["统筹推进", "奖惩结合"]⟩
theorem rule_b1296230f444_4 (e : Evidence) :
    review check_b1296230f444_4 e = .met ↔ confirmed check_b1296230f444_4 e :=
  met_iff check_b1296230f444_4 e
example : tests check_b1296230f444_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第三条（节选）　气象灾害防御应当遵循以人民为中心、科学防御、统筹规划、分级负责的原则，
多项原则分项复核
-/
def check_7edc535ebdf6_3 : Rule :=
  ⟨"气象灾害防御应当", "遵循", "以人民为中心", "科学防御", ["统筹规划", "分级负责"]⟩
theorem rule_7edc535ebdf6_3 (e : Evidence) :
    review check_7edc535ebdf6_3 e = .met ↔ confirmed check_7edc535ebdf6_3 e :=
  met_iff check_7edc535ebdf6_3 e
example : tests check_7edc535ebdf6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第三条（节选）　水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，坚持谁开发谁保护、谁造成水土流失谁治理和补偿的原则。
并列原则分项复核
-/
def check_bb56fd22be1f_3 : Rule :=
  ⟨"水土保持工作应当遵循预防为主、保护优先、全面规划、综合治理、因地制宜、注重效益的方针，", "坚持", "谁开发谁保护", "谁造成水土流失谁治理和补偿", []⟩
theorem rule_bb56fd22be1f_3 (e : Evidence) :
    review check_bb56fd22be1f_3 e = .met ↔ confirmed check_bb56fd22be1f_3 e :=
  met_iff check_bb56fd22be1f_3 e
example : tests check_bb56fd22be1f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第三条（节选）　节约用水遵循统一规划、总量控制、计划用水、定额管理、综合利用、讲究效益的原则。
多项原则分项复核
-/
def check_28f13bc2917b_3 : Rule :=
  ⟨"节约用水", "遵循", "统一规划", "总量控制", ["计划用水", "定额管理", "综合利用", "讲究效益"]⟩
theorem rule_28f13bc2917b_3 (e : Evidence) :
    review check_28f13bc2917b_3 e = .met ↔ confirmed check_28f13bc2917b_3 e :=
  met_iff check_28f13bc2917b_3 e
example : tests check_28f13bc2917b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
