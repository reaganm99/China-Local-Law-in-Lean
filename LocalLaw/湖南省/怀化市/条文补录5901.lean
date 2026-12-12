import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第三条（节选）　机动车停车坚持科学规划、统筹建设、规范管理、共享利用、安全便民的原则，
多项原则分项复核
-/
def check_30470bf9a6cb_3 : Rule :=
  ⟨"机动车停车", "坚持", "科学规划", "统筹建设", ["规范管理", "共享利用", "安全便民"]⟩
theorem rule_30470bf9a6cb_3 (e : Evidence) :
    review check_30470bf9a6cb_3 e = .met ↔ confirmed check_30470bf9a6cb_3 e :=
  met_iff check_30470bf9a6cb_3 e
example : tests check_30470bf9a6cb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
