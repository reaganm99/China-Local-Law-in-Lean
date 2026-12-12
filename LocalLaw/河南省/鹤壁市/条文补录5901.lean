import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第十一条（节选）　大气污染防治按照属地管理、分级负责的原则，
并列原则分项复核
-/
def check_1b642e31db52_11 : Rule :=
  ⟨"大气污染防治", "按照", "属地管理", "分级负责", []⟩
theorem rule_1b642e31db52_11 (e : Evidence) :
    review check_1b642e31db52_11 e = .met ↔ confirmed check_1b642e31db52_11 e :=
  met_iff check_1b642e31db52_11 e
example : tests check_1b642e31db52_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
