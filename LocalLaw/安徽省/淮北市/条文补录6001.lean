import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十一条（节选）　经依法批准的城乡规划的修改，应当符合《中华人民共和国城乡规划法》《安徽省城乡规划条例》和本条例的规定，并按照原程序报批、备案。
同案两步履行核对
-/
def check_8f1c9dab5d9a_21 : Rule :=
  ⟨"经依法批准的城乡规划的修改，应当", "符合《中华人民共和国城乡规划法》《安徽省城乡规划条例》和本条例的规定", "并", "按照原程序报批、备案", .must⟩
theorem rule_8f1c9dab5d9a_21 (e : Evidence) :
    review check_8f1c9dab5d9a_21 e = .met ↔ complete check_8f1c9dab5d9a_21 e :=
  met_iff check_8f1c9dab5d9a_21 e
example : tests check_8f1c9dab5d9a_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二十四条（节选）　业主使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品，应当遵守电梯使用规范，不得损坏电梯或者影响电梯安全运行。
同案履行及禁止核对
-/
def check_daae9d32e122_24 : Rule :=
  ⟨"业主使用电梯运载装修材料、建筑垃圾以及易造成电梯损坏的家具、家用电器等物品，应当", "遵守电梯使用规范", "不得", "损坏电梯或者影响电梯安全运行", .mustNot⟩
theorem rule_daae9d32e122_24 (e : Evidence) :
    review check_daae9d32e122_24 e = .met ↔ complete check_daae9d32e122_24 e :=
  met_iff check_daae9d32e122_24 e
example : tests check_daae9d32e122_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
