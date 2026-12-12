import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第四条（节选）　停车管理遵循科学规划、多元共建、合理供给、方便公众的原则。
多项原则分项复核
-/
def check_cf3157517ad5_4 : Rule :=
  ⟨"停车管理", "遵循", "科学规划", "多元共建", ["合理供给", "方便公众"]⟩
theorem rule_cf3157517ad5_4 (e : Evidence) :
    review check_cf3157517ad5_4 e = .met ↔ confirmed check_cf3157517ad5_4 e :=
  met_iff check_cf3157517ad5_4 e
example : tests check_cf3157517ad5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三条（节选）　市容和环境卫生工作，坚持统一领导、分级负责、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_76429ab315e3_3 : Rule :=
  ⟨"市容和环境卫生工作，", "坚持", "统一领导", "分级负责", ["公众参与和社会监督"]⟩
theorem rule_76429ab315e3_3 (e : Evidence) :
    review check_76429ab315e3_3 e = .met ↔ confirmed check_76429ab315e3_3 e :=
  met_iff check_76429ab315e3_3 e
example : tests check_76429ab315e3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第三条（节选）　社区治理应当坚持党的领导、以人为本、法治保障、协商共治的基本原则，
多项原则分项复核
-/
def check_e431ec3760cc_3 : Rule :=
  ⟨"社区治理应当", "坚持", "党的领导", "以人为本", ["法治保障", "协商共治的基本"]⟩
theorem rule_e431ec3760cc_3 (e : Evidence) :
    review check_e431ec3760cc_3 e = .met ↔ confirmed check_e431ec3760cc_3 e :=
  met_iff check_e431ec3760cc_3 e
example : tests check_e431ec3760cc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
