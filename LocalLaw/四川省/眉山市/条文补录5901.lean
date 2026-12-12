import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_3d593e3ad18e_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_3d593e3ad18e_3 (e : Evidence) :
    review check_3d593e3ad18e_3 e = .met ↔ confirmed check_3d593e3ad18e_3 e :=
  met_iff check_3d593e3ad18e_3 e
example : tests check_3d593e3ad18e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第四条（节选）　制定、实施和修改城乡规划应当融入区域经济发展，遵循产城一体、文城一体、景城一体、城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_adfa622165bf_4 : Rule :=
  ⟨"制定、实施和修改城乡规划应当融入区域经济发展，", "遵循", "产城一体", "文城一体", ["景城一体", "城乡统筹", "合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_adfa622165bf_4 (e : Evidence) :
    review check_adfa622165bf_4 e = .met ↔ confirmed check_adfa622165bf_4 e :=
  met_iff check_adfa622165bf_4 e
example : tests check_adfa622165bf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三条（节选）　本市应当以改善大气环境质量为目标，坚持规划先行、源头治理、防治结合、损害担责原则，
多项原则分项复核
-/
def check_5ab7482024a3_3 : Rule :=
  ⟨"本市应当以改善大气环境质量为目标，", "坚持", "规划先行", "源头治理", ["防治结合", "损害担责"]⟩
theorem rule_5ab7482024a3_3 (e : Evidence) :
    review check_5ab7482024a3_3 e = .met ↔ confirmed check_5ab7482024a3_3 e :=
  met_iff check_5ab7482024a3_3 e
example : tests check_5ab7482024a3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第三条（节选）　黑龙滩水库生态环境保护坚持生态优先、系统保护、科学规划、依法管理的原则。
多项原则分项复核
-/
def check_1b8df62c3d2f_3 : Rule :=
  ⟨"黑龙滩水库生态环境保护", "坚持", "生态优先", "系统保护", ["科学规划", "依法管理"]⟩
theorem rule_1b8df62c3d2f_3 (e : Evidence) :
    review check_1b8df62c3d2f_3 e = .met ↔ confirmed check_1b8df62c3d2f_3 e :=
  met_iff check_1b8df62c3d2f_3 e
example : tests check_1b8df62c3d2f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
