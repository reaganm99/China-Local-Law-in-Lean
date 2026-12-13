import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第二十九条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_443cceb2e3e1_29 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_443cceb2e3e1_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_443cceb2e3e1_29 s xs = hit check_443cceb2e3e1_29.mode ↔
      s = .yes ∧ xs.length = count check_443cceb2e3e1_29 ∧ witness check_443cceb2e3e1_29.mode ∈ xs :=
  hit_iff check_443cceb2e3e1_29 s xs
example : tests check_443cceb2e3e1_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第十九条（节选）　禁止下列养犬行为：（一）干扰他人正常生活；（二）放任犬只恐吓他人;（三）驱使犬只伤害他人;（四）组织犬只互相争斗；（五）在居民住宅的共用区域养犬；（六）遗弃、虐待犬只；（七）法律法规规定的其他行为。
逐项禁止与行为发生核对
-/
def check_95e45d76a4ab_19 : Rule :=
  ⟨"禁止下列养犬行为：", .ban, "干扰他人正常生活", "放任犬只恐吓他人", ["驱使犬只伤害他人",
   "组织犬只互相争斗",
   "在居民住宅的共用区域养犬",
   "遗弃、虐待犬只",
   "法律法规规定的其他行为"]⟩
theorem rule_95e45d76a4ab_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_95e45d76a4ab_19 s xs = hit check_95e45d76a4ab_19.mode ↔
      s = .yes ∧ xs.length = count check_95e45d76a4ab_19 ∧ witness check_95e45d76a4ab_19.mode ∈ xs :=
  hit_iff check_95e45d76a4ab_19 s xs
example : tests check_95e45d76a4ab_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
