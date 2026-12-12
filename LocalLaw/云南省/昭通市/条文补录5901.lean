import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第四条（节选）　文明行为促进工作遵循法治与德治结合、规范与倡导并举原则，
并列原则分项复核
-/
def check_dadf61f4a22f_4 : Rule :=
  ⟨"文明行为促进工作", "遵循", "法治与德治结合", "规范与倡导并举", []⟩
theorem rule_dadf61f4a22f_4 (e : Evidence) :
    review check_dadf61f4a22f_4 e = .met ↔ confirmed check_dadf61f4a22f_4 e :=
  met_iff check_dadf61f4a22f_4 e
example : tests check_dadf61f4a22f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
