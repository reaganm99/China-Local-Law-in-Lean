import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十七条（节选）　农牧区主要道路两侧餐饮住宿、汽车修理等场所室外物品摆放应当整齐有序，不得影响村庄整洁和道路畅通。
同案履行及禁止核对
-/
def check_f82f8e034892_17 : Rule :=
  ⟨"农牧区主要道路两侧餐饮住宿、汽车修理等场所室外物品摆放应当", "整齐有序", "不得", "影响村庄整洁和道路畅通", .mustNot⟩
theorem rule_f82f8e034892_17 (e : Evidence) :
    review check_f82f8e034892_17 e = .met ↔ complete check_f82f8e034892_17 e :=
  met_iff check_f82f8e034892_17 e
example : tests check_f82f8e034892_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十七条（节选）　分散式饮用水水源保护范围边界应当设立警示标志，并参照集中式饮用水水源二级保护区的规定进行管理。
同案两步履行核对
-/
def check_aa2f5b14d9e3_17 : Rule :=
  ⟨"分散式饮用水水源保护范围边界应当", "设立警示标志", "并", "参照集中式饮用水水源二级保护区的规定进行管理", .must⟩
theorem rule_aa2f5b14d9e3_17 (e : Evidence) :
    review check_aa2f5b14d9e3_17 e = .met ↔ complete check_aa2f5b14d9e3_17 e :=
  met_iff check_aa2f5b14d9e3_17 e
example : tests check_aa2f5b14d9e3_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
