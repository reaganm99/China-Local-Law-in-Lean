import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六十二条（节选）　地方性法规有以下情形之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_0bcc604ae9f4_62 : Rule :=
  ⟨"地方性法规有以下情形之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_0bcc604ae9f4_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0bcc604ae9f4_62 s xs = hit check_0bcc604ae9f4_62.mode ↔
      s = .yes ∧ xs.length = count check_0bcc604ae9f4_62 ∧ witness check_0bcc604ae9f4_62.mode ∈ xs :=
  hit_iff check_0bcc604ae9f4_62 s xs
example : tests check_0bcc604ae9f4_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十条（节选）　公民应当树立文明、健康、理性、绿色的消费理念，反对餐饮浪费，遵守下列规定：（一）合理点餐，适量取餐，剩余食物打包；（二）办理婚丧嫁娶和其他礼仪活动从简用餐；（三）传播健康文明餐饮文化，不制作、发布、传播宣扬暴饮暴食等浪费行为的节目或者音视频信息。
逐项履行和适用性核对
-/
def check_1af973c245bb_20 : Rule :=
  ⟨"公民应当树立文明、健康、理性、绿色的消费理念，反对餐饮浪费，遵守下列规定：", .joint, "合理点餐，适量取餐，剩余食物打包", "办理婚丧嫁娶和其他礼仪活动从简用餐", ["传播健康文明餐饮文化，不制作、发布、传播宣扬暴饮暴食等浪费行为的节目或者音视频信息"]⟩
theorem rule_1af973c245bb_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1af973c245bb_20 s xs = hit check_1af973c245bb_20.mode ↔
      s = .yes ∧ xs.length = count check_1af973c245bb_20 ∧ witness check_1af973c245bb_20.mode ∈ xs :=
  hit_iff check_1af973c245bb_20 s xs
example : tests check_1af973c245bb_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
