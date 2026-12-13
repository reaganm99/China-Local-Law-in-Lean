import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第五十二条（节选）　本市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_9a18f0e06cd7_52 : Rule :=
  ⟨"本市地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_9a18f0e06cd7_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9a18f0e06cd7_52 s xs = hit check_9a18f0e06cd7_52.mode ↔
      s = .yes ∧ xs.length = count check_9a18f0e06cd7_52 ∧ witness check_9a18f0e06cd7_52.mode ∈ xs :=
  hit_iff check_9a18f0e06cd7_52 s xs
example : tests check_9a18f0e06cd7_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十二条（节选）　符合下列条件之一的树木可以认定为名木：（一）国家领袖人物、外国元首或者著名政治人物所植的树木；（二）国内外著名历史文化名人、知名科学家所植或者咏题的树木；（三）分布在名胜古迹、历史园林、宗教活动场所、名人故居等，且与著名历史文化名人或者重大历史事件有关的树木；（四）列入世界自然遗产或者世界文化遗产保护内涵的标志性树木；（五）树木分类中作为模式标本来源的具有重要科学价值的树木；（六）其他具有重要历史、文化、观赏、科学价值和重要纪念意义的树木。
择一事由和适用性核对
-/
def check_b3096f3b2d62_12 : Rule :=
  ⟨"符合下列条件之一的树木可以认定为名木：", .trigger, "国家领袖人物、外国元首或者著名政治人物所植的树木", "国内外著名历史文化名人、知名科学家所植或者咏题的树木", ["分布在名胜古迹、历史园林、宗教活动场所、名人故居等，且与著名历史文化名人或者重大历史事件有关的树木",
   "列入世界自然遗产或者世界文化遗产保护内涵的标志性树木",
   "树木分类中作为模式标本来源的具有重要科学价值的树木",
   "其他具有重要历史、文化、观赏、科学价值和重要纪念意义的树木"]⟩
theorem rule_b3096f3b2d62_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b3096f3b2d62_12 s xs = hit check_b3096f3b2d62_12.mode ↔
      s = .yes ∧ xs.length = count check_b3096f3b2d62_12 ∧ witness check_b3096f3b2d62_12.mode ∈ xs :=
  hit_iff check_b3096f3b2d62_12 s xs
example : tests check_b3096f3b2d62_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十八条（节选）　城乡规划主管部门对城乡规划实施情况进行监督检查，有权采取以下措施：（一）要求有关单位和人员提供与规划监督检查事项有关的文件、资料，并进行复制；（二）要求有关单位和人员就规划监督检查事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测和调查取证；（三）责令有关单位和人员停止违反有关城乡规划法律法规的行为。
逐项可选行为核对
-/
def check_563a7d952d40_48 : Rule :=
  ⟨"城乡规划主管部门对城乡规划实施情况进行监督检查，有权采取以下措施：", .option, "要求有关单位和人员提供与规划监督检查事项有关的文件、资料，并进行复制", "要求有关单位和人员就规划监督检查事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测和调查取证", ["责令有关单位和人员停止违反有关城乡规划法律法规的行为"]⟩
theorem rule_563a7d952d40_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_563a7d952d40_48 s xs = hit check_563a7d952d40_48.mode ↔
      s = .yes ∧ xs.length = count check_563a7d952d40_48 ∧ witness check_563a7d952d40_48.mode ∈ xs :=
  hit_iff check_563a7d952d40_48 s xs
example : tests check_563a7d952d40_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
