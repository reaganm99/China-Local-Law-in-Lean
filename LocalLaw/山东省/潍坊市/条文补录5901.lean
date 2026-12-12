import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第四条（节选）　会展业发展遵循政府引导、市场运作、公平竞争、行业自律的原则。
多项原则分项复核
-/
def check_f2fc287c1390_4 : Rule :=
  ⟨"会展业发展", "遵循", "政府引导", "市场运作", ["公平竞争", "行业自律"]⟩
theorem rule_f2fc287c1390_4 (e : Evidence) :
    review check_f2fc287c1390_4 e = .met ↔ confirmed check_f2fc287c1390_4 e :=
  met_iff check_f2fc287c1390_4 e
example : tests check_f2fc287c1390_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第三条（节选）　红色文化资源保护，应当坚持保护为主、抢救第一、传承发展、合理利用的原则，
多项原则分项复核
-/
def check_0aed0c475d80_3 : Rule :=
  ⟨"红色文化资源保护，应当", "坚持", "保护为主", "抢救第一", ["传承发展", "合理利用"]⟩
theorem rule_0aed0c475d80_3 (e : Evidence) :
    review check_0aed0c475d80_3 e = .met ↔ confirmed check_0aed0c475d80_3 e :=
  met_iff check_0aed0c475d80_3 e
example : tests check_0aed0c475d80_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
