import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第十条（节选）　畜禽散养户应当对畜禽粪便、污水等进行清扫、处理，不得污染环境。
同案履行及禁止核对
-/
def check_7eb5eaa6fd6e_10 : Rule :=
  ⟨"畜禽散养户应当", "对畜禽粪便、污水等进行清扫、处理", "不得", "污染环境", .mustNot⟩
theorem rule_7eb5eaa6fd6e_10 (e : Evidence) :
    review check_7eb5eaa6fd6e_10 e = .met ↔ complete check_7eb5eaa6fd6e_10 e :=
  met_iff check_7eb5eaa6fd6e_10 e
example : tests check_7eb5eaa6fd6e_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二十一条（节选）　城市综合管理部门对先行登记保存、查封或者扣押的物品，应当妥善保管，不得使用或者损毁。
同案履行及禁止核对
-/
def check_41f9608dc501_21 : Rule :=
  ⟨"城市综合管理部门对先行登记保存、查封或者扣押的物品，应当", "妥善保管", "不得", "使用或者损毁", .mustNot⟩
theorem rule_41f9608dc501_21 (e : Evidence) :
    review check_41f9608dc501_21 e = .met ↔ complete check_41f9608dc501_21 e :=
  met_iff check_41f9608dc501_21 e
example : tests check_41f9608dc501_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
