import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十条（节选）　餐厅建筑面积大于一千平方米的餐饮服务场所，应当在其烹饪操作间的排油烟罩以及烹饪部位设置自动灭火装置，并在燃气或者燃油管道上设置与自动灭火装置联动的自动切断装置。
同案两步履行核对
-/
def check_31bbeea1599a_20 : Rule :=
  ⟨"餐厅建筑面积大于一千平方米的餐饮服务场所，应当", "在其烹饪操作间的排油烟罩以及烹饪部位设置自动灭火装置", "并", "在燃气或者燃油管道上设置与自动灭火装置联动的自动切断装置", .must⟩
theorem rule_31bbeea1599a_20 (e : Evidence) :
    review check_31bbeea1599a_20 e = .met ↔ complete check_31bbeea1599a_20 e :=
  met_iff check_31bbeea1599a_20 e
example : tests check_31bbeea1599a_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
