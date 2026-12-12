import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第四条（节选）　农贸市场建设和管理遵循统一规划、规范管理、市场运作、政府扶持的原则，
多项原则分项复核
-/
def check_e89975e9bbcb_4 : Rule :=
  ⟨"农贸市场建设和管理", "遵循", "统一规划", "规范管理", ["市场运作", "政府扶持"]⟩
theorem rule_e89975e9bbcb_4 (e : Evidence) :
    review check_e89975e9bbcb_4 e = .met ↔ confirmed check_e89975e9bbcb_4 e :=
  met_iff check_e89975e9bbcb_4 e
example : tests check_e89975e9bbcb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第四条（节选）　机动车公共停车场规划、建设、使用、管理应当遵循市场化、法治化、便民化原则，
多项原则分项复核
-/
def check_fe72df39421f_4 : Rule :=
  ⟨"机动车公共停车场规划、建设、使用、管理应当", "遵循", "市场化", "法治化", ["便民化"]⟩
theorem rule_fe72df39421f_4 (e : Evidence) :
    review check_fe72df39421f_4 e = .met ↔ confirmed check_fe72df39421f_4 e :=
  met_iff check_fe72df39421f_4 e
example : tests check_fe72df39421f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三条（节选）　城市管理应当坚持以人为本、依法治理、源头治理、权责一致、协调创新的原则，
多项原则分项复核
-/
def check_7a4e2b8569ae_3 : Rule :=
  ⟨"城市管理应当", "坚持", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_7a4e2b8569ae_3 (e : Evidence) :
    review check_7a4e2b8569ae_3 e = .met ↔ confirmed check_7a4e2b8569ae_3 e :=
  met_iff check_7a4e2b8569ae_3 e
example : tests check_7a4e2b8569ae_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
