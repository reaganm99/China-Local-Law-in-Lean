import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第三条（节选）　本市富硒农业发展工作应当遵循新发展理念，坚持政府引导、市场主导、科技引领、绿色高效、融合发展的原则。
多项原则分项复核
-/
def check_ae9c86965c4f_3 : Rule :=
  ⟨"本市富硒农业发展工作应当遵循新发展理念，", "坚持", "政府引导", "市场主导", ["科技引领", "绿色高效", "融合发展"]⟩
theorem rule_ae9c86965c4f_3 (e : Evidence) :
    review check_ae9c86965c4f_3 e = .met ↔ confirmed check_ae9c86965c4f_3 e :=
  met_iff check_ae9c86965c4f_3 e
example : tests check_ae9c86965c4f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三条（节选）　智能网联汽车管理应当遵循智能网联汽车技术发展规律，坚持依法有序、审慎监管、安全可控、鼓励创新的原则。
多项原则分项复核
-/
def check_682d85304e29_3 : Rule :=
  ⟨"智能网联汽车管理应当遵循智能网联汽车技术发展规律，", "坚持", "依法有序", "审慎监管", ["安全可控", "鼓励创新"]⟩
theorem rule_682d85304e29_3 (e : Evidence) :
    review check_682d85304e29_3 e = .met ↔ confirmed check_682d85304e29_3 e :=
  met_iff check_682d85304e29_3 e
example : tests check_682d85304e29_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第三条（节选）　机动车和非道路移动机械排放污染防治遵循源头治理、防治结合、协同监管、排污担责的原则。
多项原则分项复核
-/
def check_206f65518703_3 : Rule :=
  ⟨"机动车和非道路移动机械排放污染防治", "遵循", "源头治理", "防治结合", ["协同监管", "排污担责"]⟩
theorem rule_206f65518703_3 (e : Evidence) :
    review check_206f65518703_3 e = .met ↔ confirmed check_206f65518703_3 e :=
  met_iff check_206f65518703_3 e
example : tests check_206f65518703_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
