import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第三十六条（节选）　农村牧区主要道路两侧餐饮住宿、汽车修理等场所室外物品摆放应当整齐有序，不得影响村庄整洁和道路畅通。
同案履行及禁止核对
-/
def check_8447f03c27c9_36 : Rule :=
  ⟨"农村牧区主要道路两侧餐饮住宿、汽车修理等场所室外物品摆放应当", "整齐有序", "不得", "影响村庄整洁和道路畅通", .mustNot⟩
theorem rule_8447f03c27c9_36 (e : Evidence) :
    review check_8447f03c27c9_36 e = .met ↔ complete check_8447f03c27c9_36 e :=
  met_iff check_8447f03c27c9_36 e
example : tests check_8447f03c27c9_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十六条（节选）　城区和旗县人民政府所在地城镇以外，未能采用密闭化车辆运输的，装载物料应当低于车厢挡板高度，并严密遮盖。
同案两步履行核对
-/
def check_ae57c8ed8677_16 : Rule :=
  ⟨"城区和旗县人民政府所在地城镇以外，未能采用密闭化车辆运输的，装载物料应当", "低于车厢挡板高度", "并", "严密遮盖", .must⟩
theorem rule_ae57c8ed8677_16 (e : Evidence) :
    review check_ae57c8ed8677_16 e = .met ↔ complete check_ae57c8ed8677_16 e :=
  met_iff check_ae57c8ed8677_16 e
example : tests check_ae57c8ed8677_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
