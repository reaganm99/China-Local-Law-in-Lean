import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第三条（节选）　扬尘污染防治坚持预防为主、防治结合、综合治理的原则。
多项原则分项复核
-/
def check_c17c298c4dee_3 : Rule :=
  ⟨"扬尘污染防治", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_c17c298c4dee_3 (e : Evidence) :
    review check_c17c298c4dee_3 e = .met ↔ confirmed check_c17c298c4dee_3 e :=
  met_iff check_c17c298c4dee_3 e
example : tests check_c17c298c4dee_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第四条（节选）　本市机动车停车管理坚持科学规划、合理供给、规范管理、协作共治的原则，
多项原则分项复核
-/
def check_1e93dbdc540a_4 : Rule :=
  ⟨"本市机动车停车管理", "坚持", "科学规划", "合理供给", ["规范管理", "协作共治"]⟩
theorem rule_1e93dbdc540a_4 (e : Evidence) :
    review check_1e93dbdc540a_4 e = .met ↔ confirmed check_1e93dbdc540a_4 e :=
  met_iff check_1e93dbdc540a_4 e
example : tests check_1e93dbdc540a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
