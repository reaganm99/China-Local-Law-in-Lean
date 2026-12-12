import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第四条（节选）　山体保护坚持生态优先、绿色发展、科学规划、严格保护、损害担责的原则，
多项原则分项复核
-/
def check_a8a6ce332521_4 : Rule :=
  ⟨"山体保护", "坚持", "生态优先", "绿色发展", ["科学规划", "严格保护", "损害担责"]⟩
theorem rule_a8a6ce332521_4 (e : Evidence) :
    review check_a8a6ce332521_4 e = .met ↔ confirmed check_a8a6ce332521_4 e :=
  met_iff check_a8a6ce332521_4 e
example : tests check_a8a6ce332521_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第三条（节选）　城市管理应当遵循以人为本、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_750efd66a66d_3 : Rule :=
  ⟨"城市管理应当", "遵循", "以人为本", "源头治理", ["权责一致", "协调创新"]⟩
theorem rule_750efd66a66d_3 (e : Evidence) :
    review check_750efd66a66d_3 e = .met ↔ confirmed check_750efd66a66d_3 e :=
  met_iff check_750efd66a66d_3 e
example : tests check_750efd66a66d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第三条（节选）　淦河保护坚持生态优先、绿色发展、统筹规划、系统治理、分类施策、协同推进的原则。
多项原则分项复核
-/
def check_a89886fb643f_3 : Rule :=
  ⟨"淦河保护", "坚持", "生态优先", "绿色发展", ["统筹规划", "系统治理", "分类施策", "协同推进"]⟩
theorem rule_a89886fb643f_3 (e : Evidence) :
    review check_a89886fb643f_3 e = .met ↔ confirmed check_a89886fb643f_3 e :=
  met_iff check_a89886fb643f_3 e
example : tests check_a89886fb643f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十二条（节选）　陆水流域保护遵循属地管理、分段负责的原则，
并列原则分项复核
-/
def check_4f9ed77475b2_42 : Rule :=
  ⟨"陆水流域保护", "遵循", "属地管理", "分段负责", []⟩
theorem rule_4f9ed77475b2_42 (e : Evidence) :
    review check_4f9ed77475b2_42 e = .met ↔ confirmed check_4f9ed77475b2_42 e :=
  met_iff check_4f9ed77475b2_42 e
example : tests check_4f9ed77475b2_42 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
