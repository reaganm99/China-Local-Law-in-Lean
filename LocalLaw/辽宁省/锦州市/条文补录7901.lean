import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五十九条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_66e50e816a9c_59 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况需要明确适用法规依据的", []⟩
theorem rule_66e50e816a9c_59 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_66e50e816a9c_59 s xs = hit check_66e50e816a9c_59.mode ↔
      s = .yes ∧ xs.length = count check_66e50e816a9c_59 ∧ witness check_66e50e816a9c_59.mode ∈ xs :=
  hit_iff check_66e50e816a9c_59 s xs
example : tests check_66e50e816a9c_59 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第六条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所着装整洁得体，言行举止文明，服从现场管理；（二）不在禁止吸烟的场所吸烟；（三）等候服务自觉排队，搭乘电梯先出后进，上下楼梯靠右侧通行；（四）开展娱乐、健身、营销等活动，合理使用场地、设施和音响器材，不干扰他人正常生活；（五）不利用网络发布、传播虚假信息、低俗淫秽信息和损害他人合法权益的信息；（六）不违反规定占道经营；（七）法律、法规规定的其他公共秩序文明行为规范。
逐项履行和适用性核对
-/
def check_83f7e081f7a3_6 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .joint, "在公共场所着装整洁得体，言行举止文明，服从现场管理", "不在禁止吸烟的场所吸烟", ["等候服务自觉排队，搭乘电梯先出后进，上下楼梯靠右侧通行",
   "开展娱乐、健身、营销等活动，合理使用场地、设施和音响器材，不干扰他人正常生活",
   "不利用网络发布、传播虚假信息、低俗淫秽信息和损害他人合法权益的信息",
   "不违反规定占道经营",
   "法律、法规规定的其他公共秩序文明行为规范"]⟩
theorem rule_83f7e081f7a3_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_83f7e081f7a3_6 s xs = hit check_83f7e081f7a3_6.mode ↔
      s = .yes ∧ xs.length = count check_83f7e081f7a3_6 ∧ witness check_83f7e081f7a3_6.mode ∈ xs :=
  hit_iff check_83f7e081f7a3_6 s xs
example : tests check_83f7e081f7a3_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第九条（节选）　公民应当文明出行，自觉遵守下列规定：（一）乘坐公共交通工具不影响安全驾驶，主动为老、弱、病、残、孕、幼等乘客让座；（二）按照道路交通安全管理规定驾驶车辆，停放车辆规范有序，服从管理；（三）行人应当在人行道内行走，没有人行道的靠道路右侧行走，不随意横穿道路、跨越道路隔离设施；（四）法律、法规规定的其他文明出行行为规范。
逐项履行和适用性核对
-/
def check_83f7e081f7a3_9 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "乘坐公共交通工具不影响安全驾驶，主动为老、弱、病、残、孕、幼等乘客让座", "按照道路交通安全管理规定驾驶车辆，停放车辆规范有序，服从管理", ["行人应当在人行道内行走，没有人行道的靠道路右侧行走，不随意横穿道路、跨越道路隔离设施",
   "法律、法规规定的其他文明出行行为规范"]⟩
theorem rule_83f7e081f7a3_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_83f7e081f7a3_9 s xs = hit check_83f7e081f7a3_9.mode ↔
      s = .yes ∧ xs.length = count check_83f7e081f7a3_9 ∧ witness check_83f7e081f7a3_9.mode ∈ xs :=
  hit_iff check_83f7e081f7a3_9 s xs
example : tests check_83f7e081f7a3_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
