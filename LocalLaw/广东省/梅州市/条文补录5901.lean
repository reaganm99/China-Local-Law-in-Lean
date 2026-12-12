import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三条（节选）　客家围龙屋保护遵循保护为主、科学规划、分类管理、合理利用的原则，
多项原则分项复核
-/
def check_45641bf89798_3 : Rule :=
  ⟨"客家围龙屋保护", "遵循", "保护为主", "科学规划", ["分类管理", "合理利用"]⟩
theorem rule_45641bf89798_3 (e : Evidence) :
    review check_45641bf89798_3 e = .met ↔ confirmed check_45641bf89798_3 e :=
  met_iff check_45641bf89798_3 e
example : tests check_45641bf89798_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第三条（节选）　森林火源管理坚持分级负责、属地管理、预防为主、综合治理的原则。
多项原则分项复核
-/
def check_5a80f99b64eb_3 : Rule :=
  ⟨"森林火源管理", "坚持", "分级负责", "属地管理", ["预防为主", "综合治理"]⟩
theorem rule_5a80f99b64eb_3 (e : Evidence) :
    review check_5a80f99b64eb_3 e = .met ↔ confirmed check_5a80f99b64eb_3 e :=
  met_iff check_5a80f99b64eb_3 e
example : tests check_5a80f99b64eb_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
