import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三条（节选）　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_91534527b6ac_3 : Rule :=
  ⟨"市容和环境卫生管理工作", "实行", "统一领导", "分级负责", ["属地管理", "公众参与和社会监督"]⟩
theorem rule_91534527b6ac_3 (e : Evidence) :
    review check_91534527b6ac_3 e = .met ↔ confirmed check_91534527b6ac_3 e :=
  met_iff check_91534527b6ac_3 e
example : tests check_91534527b6ac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
