import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三条（节选）　优化营商环境工作应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_3a4a2cfe2c46_3 : Rule :=
  ⟨"优化营商环境工作应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_3a4a2cfe2c46_3 (e : Evidence) :
    review check_3a4a2cfe2c46_3 e = .met ↔ confirmed check_3a4a2cfe2c46_3 e :=
  met_iff check_3a4a2cfe2c46_3 e
example : tests check_3a4a2cfe2c46_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三条（节选）　住宅小区物业管理活动应当坚持党建引领，按照政府监管、业主自治、属地管理、协商共建、科技支撑的工作原则，
多项原则分项复核
-/
def check_a25b383dc692_3 : Rule :=
  ⟨"住宅小区物业管理活动应当坚持党建引领，", "按照", "政府监管", "业主自治", ["属地管理", "协商共建", "科技支撑的工作"]⟩
theorem rule_a25b383dc692_3 (e : Evidence) :
    review check_a25b383dc692_3 e = .met ↔ confirmed check_a25b383dc692_3 e :=
  met_iff check_a25b383dc692_3 e
example : tests check_a25b383dc692_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
