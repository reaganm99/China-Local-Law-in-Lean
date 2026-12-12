import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三十条（节选）　农村公路运营应当遵循城乡统筹、客货并举、运邮结合、网络服务、融合发展的原则，
多项原则分项复核
-/
def check_561d2a8daa56_30 : Rule :=
  ⟨"农村公路运营应当", "遵循", "城乡统筹", "客货并举", ["运邮结合", "网络服务", "融合发展"]⟩
theorem rule_561d2a8daa56_30 (e : Evidence) :
    review check_561d2a8daa56_30 e = .met ↔ confirmed check_561d2a8daa56_30 e :=
  met_iff check_561d2a8daa56_30 e
example : tests check_561d2a8daa56_30 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第三条（节选）　黄果树旅游景区建设应当铸牢中华民族共同体意识，遵循国际视野、生态优先、科学规划、产业融合、智慧管理的原则，
多项原则分项复核
-/
def check_e8b59fe22a8a_3 : Rule :=
  ⟨"黄果树旅游景区建设应当铸牢中华民族共同体意识，", "遵循", "国际视野", "生态优先", ["科学规划", "产业融合", "智慧管理"]⟩
theorem rule_e8b59fe22a8a_3 (e : Evidence) :
    review check_e8b59fe22a8a_3 e = .met ↔ confirmed check_e8b59fe22a8a_3 e :=
  met_iff check_e8b59fe22a8a_3 e
example : tests check_e8b59fe22a8a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
