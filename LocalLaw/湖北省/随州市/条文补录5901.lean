import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第三条（节选）　历史文化街区和历史建筑的保护管理，应当遵循科学规划、保护为主、抢救优先、合理利用的原则。
多项原则分项复核
-/
def check_9c8f83b0b965_3 : Rule :=
  ⟨"历史文化街区和历史建筑的保护管理，应当", "遵循", "科学规划", "保护为主", ["抢救优先", "合理利用"]⟩
theorem rule_9c8f83b0b965_3 (e : Evidence) :
    review check_9c8f83b0b965_3 e = .met ↔ confirmed check_9c8f83b0b965_3 e :=
  met_iff check_9c8f83b0b965_3 e
example : tests check_9c8f83b0b965_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第三条（节选）　曾随文化遗址保护应当坚持保护为主、抢救第一、合理利用、加强管理的原则。
多项原则分项复核
-/
def check_8fa10b9555eb_3 : Rule :=
  ⟨"曾随文化遗址保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_8fa10b9555eb_3 (e : Evidence) :
    review check_8fa10b9555eb_3 e = .met ↔ confirmed check_8fa10b9555eb_3 e :=
  met_iff check_8fa10b9555eb_3 e
example : tests check_8fa10b9555eb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
