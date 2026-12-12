import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第三条（节选）　机动车停车设施规划建设坚持政府主导、统一规划、增量挖潜、方便群众的基本原则。
多项原则分项复核
-/
def check_75c11ec3df8f_3 : Rule :=
  ⟨"机动车停车设施规划建设", "坚持", "政府主导", "统一规划", ["增量挖潜", "方便群众的基本"]⟩
theorem rule_75c11ec3df8f_3 (e : Evidence) :
    review check_75c11ec3df8f_3 e = .met ↔ confirmed check_75c11ec3df8f_3 e :=
  met_iff check_75c11ec3df8f_3 e
example : tests check_75c11ec3df8f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第四条（节选）　禁牧工作遵循统筹规划、保护优先、封育结合、严格管理和绿色发展的原则。
多项原则分项复核
-/
def check_bfba18517205_4 : Rule :=
  ⟨"禁牧工作", "遵循", "统筹规划", "保护优先", ["封育结合", "严格管理和绿色发展"]⟩
theorem rule_bfba18517205_4 (e : Evidence) :
    review check_bfba18517205_4 e = .met ↔ confirmed check_bfba18517205_4 e :=
  met_iff check_bfba18517205_4 e
example : tests check_bfba18517205_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
