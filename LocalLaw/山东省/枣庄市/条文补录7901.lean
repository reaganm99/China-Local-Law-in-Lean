import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十八条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_1a1ff0c24bb8_48 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_1a1ff0c24bb8_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1a1ff0c24bb8_48 s xs = hit check_1a1ff0c24bb8_48.mode ↔
      s = .yes ∧ xs.length = count check_1a1ff0c24bb8_48 ∧ witness check_1a1ff0c24bb8_48.mode ∈ xs :=
  hit_iff check_1a1ff0c24bb8_48 s xs
example : tests check_1a1ff0c24bb8_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第十条（节选）　符合下列条件之一的树木，认定为名木：（一）国家领袖人物、外国元首或者著名政治人物所植树木；（二）国内外著名历史文化名人、知名科学家所植或者咏题的树木；（三）分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木；（四）列入世界自然遗产或者世界文化遗产保护内涵的标志性树木；（五）树木分类中作为模式标本来源的具有重要科学价值的树木；（六）珍贵、稀有的树木；（七）其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木。
择一事由和适用性核对
-/
def check_2063620f0223_10 : Rule :=
  ⟨"符合下列条件之一的树木，认定为名木：", .trigger, "国家领袖人物、外国元首或者著名政治人物所植树木", "国内外著名历史文化名人、知名科学家所植或者咏题的树木", ["分布在名胜古迹、历史园林、宗教场所、名人故居等，与著名历史文化名人或者重大历史事件有关的树木",
   "列入世界自然遗产或者世界文化遗产保护内涵的标志性树木",
   "树木分类中作为模式标本来源的具有重要科学价值的树木",
   "珍贵、稀有的树木",
   "其他具有重要历史、文化、观赏和科学价值或者具有重要纪念意义的树木"]⟩
theorem rule_2063620f0223_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2063620f0223_10 s xs = hit check_2063620f0223_10.mode ↔
      s = .yes ∧ xs.length = count check_2063620f0223_10 ∧ witness check_2063620f0223_10.mode ∈ xs :=
  hit_iff check_2063620f0223_10 s xs
example : tests check_2063620f0223_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十七条（节选）　有下列情形之一的，不得移装电梯:（一）未办理使用登记的；（二）超期未检或者经检验不合格的；（三）出厂随机文件以及相关技术资料不齐全的。
择一事由和适用性核对
-/
def check_89b9dfa76827_17 : Rule :=
  ⟨"有下列情形之一的，不得移装电梯:", .trigger, "未办理使用登记的", "超期未检或者经检验不合格的", ["出厂随机文件以及相关技术资料不齐全的"]⟩
theorem rule_89b9dfa76827_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_89b9dfa76827_17 s xs = hit check_89b9dfa76827_17.mode ↔
      s = .yes ∧ xs.length = count check_89b9dfa76827_17 ∧ witness check_89b9dfa76827_17.mode ∈ xs :=
  hit_iff check_89b9dfa76827_17 s xs
example : tests check_89b9dfa76827_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
