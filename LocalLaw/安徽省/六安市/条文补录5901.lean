import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第三条（节选）　城市管理行政执法工作遵循合法、公正、公开的原则，
多项原则分项复核
-/
def check_dd412df72c76_3 : Rule :=
  ⟨"城市管理行政执法工作", "遵循", "合法", "公正", ["公开"]⟩
theorem rule_dd412df72c76_3 (e : Evidence) :
    review check_dd412df72c76_3 e = .met ↔ confirmed check_dd412df72c76_3 e :=
  met_iff check_dd412df72c76_3 e
example : tests check_dd412df72c76_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第三条（节选）　革命遗址遗迹保护应当坚持保护为主、抢救第一、合理利用、分级负责、属地管理的原则，
多项原则分项复核
-/
def check_11cf1ac2f1c6_3 : Rule :=
  ⟨"革命遗址遗迹保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "分级负责", "属地管理"]⟩
theorem rule_11cf1ac2f1c6_3 (e : Evidence) :
    review check_11cf1ac2f1c6_3 e = .met ↔ confirmed check_11cf1ac2f1c6_3 e :=
  met_iff check_11cf1ac2f1c6_3 e
example : tests check_11cf1ac2f1c6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
