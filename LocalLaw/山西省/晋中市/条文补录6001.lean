import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十二条（节选）　在公共场所、商业楼宇、住宅小区组织娱乐、广场舞、商业展销等活动，应当合理选择时间、控制音量，不得干扰他人正常工作、生活和学习。
同案履行及禁止核对
-/
def check_57b87593fd10_22 : Rule :=
  ⟨"在公共场所、商业楼宇、住宅小区组织娱乐、广场舞、商业展销等活动，应当", "合理选择时间、控制音量", "不得", "干扰他人正常工作、生活和学习", .mustNot⟩
theorem rule_57b87593fd10_22 (e : Evidence) :
    review check_57b87593fd10_22 e = .met ↔ complete check_57b87593fd10_22 e :=
  met_iff check_57b87593fd10_22 e
example : tests check_57b87593fd10_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第三条（节选）　生活垃圾分类管理应当遵循政府推动、城乡统筹、社会参与、因地制宜的原则，推动实现生活垃圾减量化、资源化、无害化。
并列行动分别核对
-/
def check_9dc24a9dc065_3 : Rule :=
  ⟨"生活垃圾分类管理应当", "遵循政府推动、城乡统筹、社会参与、因地制宜的原则", "", "推动实现生活垃圾减量化、资源化、无害化", .must⟩
theorem rule_9dc24a9dc065_3 (e : Evidence) :
    review check_9dc24a9dc065_3 e = .met ↔ complete check_9dc24a9dc065_3 e :=
  met_iff check_9dc24a9dc065_3 e
example : tests check_9dc24a9dc065_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当开展食品安全、餐厨废弃物管理相关法律法规的宣传教育活动，引导市民节约资源、保护环境。
并列行动分别核对
-/
def check_ec05bfbecb8b_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", "开展食品安全、餐厨废弃物管理相关法律法规的宣传教育活动", "", "引导市民节约资源、保护环境", .must⟩
theorem rule_ec05bfbecb8b_8 (e : Evidence) :
    review check_ec05bfbecb8b_8 e = .met ↔ complete check_ec05bfbecb8b_8 e :=
  met_iff check_ec05bfbecb8b_8 e
example : tests check_ec05bfbecb8b_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
