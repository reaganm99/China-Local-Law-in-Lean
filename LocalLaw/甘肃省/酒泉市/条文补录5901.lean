import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三条（节选）　住宅物业管理活动应当坚持党建引领，按照政府监管、属地管理、协商共建、科技支撑的工作原则，
多项原则分项复核
-/
def check_a0ee6a018fa7_3 : Rule :=
  ⟨"住宅物业管理活动应当坚持党建引领，", "按照", "政府监管", "属地管理", ["协商共建", "科技支撑的工作"]⟩
theorem rule_a0ee6a018fa7_3 (e : Evidence) :
    review check_a0ee6a018fa7_3 e = .met ↔ confirmed check_a0ee6a018fa7_3 e :=
  met_iff check_a0ee6a018fa7_3 e
example : tests check_a0ee6a018fa7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第五条（节选）　锁阳城遗址保护管理工作，应当遵循保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_a9636c9b0856_5 : Rule :=
  ⟨"锁阳城遗址保护管理工作，应当", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_a9636c9b0856_5 (e : Evidence) :
    review check_a9636c9b0856_5 e = .met ↔ confirmed check_a9636c9b0856_5 e :=
  met_iff check_a9636c9b0856_5 e
example : tests check_a9636c9b0856_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
