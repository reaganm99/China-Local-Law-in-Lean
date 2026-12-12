import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第三条（节选）　专利保护和促进工作遵循依法保护、鼓励创新、有效应用、完善服务的原则。
多项原则分项复核
-/
def check_6ee21cddb671_3 : Rule :=
  ⟨"专利保护和促进工作", "遵循", "依法保护", "鼓励创新", ["有效应用", "完善服务"]⟩
theorem rule_6ee21cddb671_3 (e : Evidence) :
    review check_6ee21cddb671_3 e = .met ↔ confirmed check_6ee21cddb671_3 e :=
  met_iff check_6ee21cddb671_3 e
example : tests check_6ee21cddb671_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第三条（节选）　旅游资源的保护和开发，遵循保护优先、合理开发、永续利用的原则。
多项原则分项复核
-/
def check_80080adb45c9_3 : Rule :=
  ⟨"旅游资源的保护和开发，", "遵循", "保护优先", "合理开发", ["永续利用"]⟩
theorem rule_80080adb45c9_3 (e : Evidence) :
    review check_80080adb45c9_3 e = .met ↔ confirmed check_80080adb45c9_3 e :=
  met_iff check_80080adb45c9_3 e
example : tests check_80080adb45c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五条（节选）　电力设施的规划、建设应当适应国民经济和社会发展的需要，遵循保护耕地、合理利用土地、有利于促进经济发展和社会进步的原则，
多项原则分项复核
-/
def check_efe8b96558f0_5 : Rule :=
  ⟨"电力设施的规划、建设应当适应国民经济和社会发展的需要，", "遵循", "保护耕地", "合理利用土地", ["有利于促进经济发展和社会进步"]⟩
theorem rule_efe8b96558f0_5 (e : Evidence) :
    review check_efe8b96558f0_5 e = .met ↔ confirmed check_efe8b96558f0_5 e :=
  met_iff check_efe8b96558f0_5 e
example : tests check_efe8b96558f0_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第三条（节选）　练江流域水污染防治应当贯彻习近平生态文明思想，统筹水资源、水环境、水生态等要素，遵循统筹规划、防治结合、综合治理、多元共治的原则。
多项原则分项复核
-/
def check_1a86ba00de2b_3 : Rule :=
  ⟨"练江流域水污染防治应当贯彻习近平生态文明思想，统筹水资源、水环境、水生态等要素，", "遵循", "统筹规划", "防治结合", ["综合治理", "多元共治"]⟩
theorem rule_1a86ba00de2b_3 (e : Evidence) :
    review check_1a86ba00de2b_3 e = .met ↔ confirmed check_1a86ba00de2b_3 e :=
  met_iff check_1a86ba00de2b_3 e
example : tests check_1a86ba00de2b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
