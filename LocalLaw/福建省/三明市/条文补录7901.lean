import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第五十条（节选）　法规有以下情形之一的，由常务委员会负责解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_098a6b3f1848_50 : Rule :=
  ⟨"法规有以下情形之一的，由常务委员会负责解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_098a6b3f1848_50 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_098a6b3f1848_50 s xs = hit check_098a6b3f1848_50.mode ↔
      s = .yes ∧ xs.length = count check_098a6b3f1848_50 ∧ witness check_098a6b3f1848_50.mode ∈ xs :=
  hit_iff check_098a6b3f1848_50 s xs
example : tests check_098a6b3f1848_50 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第十九条（节选）　城市道路保洁作业应当符合城市环境卫生质量标准，并遵守下列扬尘污染防治规定：（一）推行清洁动力机械化清扫等低尘作业方式；（二）采取人工方式清扫的，合理安排作业时间，并采取有效抑尘措施；（三）在高温、干燥等易产生扬尘的气象条件下，增加城市道路洒水、冲洗、喷雾频次。
逐项履行和适用性核对
-/
def check_51ba0741494a_19 : Rule :=
  ⟨"城市道路保洁作业应当符合城市环境卫生质量标准，并遵守下列扬尘污染防治规定：", .joint, "推行清洁动力机械化清扫等低尘作业方式", "采取人工方式清扫的，合理安排作业时间，并采取有效抑尘措施", ["在高温、干燥等易产生扬尘的气象条件下，增加城市道路洒水、冲洗、喷雾频次"]⟩
theorem rule_51ba0741494a_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_51ba0741494a_19 s xs = hit check_51ba0741494a_19.mode ↔
      s = .yes ∧ xs.length = count check_51ba0741494a_19 ∧ witness check_51ba0741494a_19.mode ∈ xs :=
  hit_iff check_51ba0741494a_19 s xs
example : tests check_51ba0741494a_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
