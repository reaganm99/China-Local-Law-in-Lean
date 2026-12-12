import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第九条（节选）　犬龄满三个月或者免疫间隔期满的，养犬人应当携带犬只到犬只疫病免疫点进行疫病免疫，并取得犬只免疫证明。
同案两步履行核对
-/
def check_95e45d76a4ab_9 : Rule :=
  ⟨"犬龄满三个月或者免疫间隔期满的，养犬人应当", "携带犬只到犬只疫病免疫点进行疫病免疫", "并", "取得犬只免疫证明", .must⟩
theorem rule_95e45d76a4ab_9 (e : Evidence) :
    review check_95e45d76a4ab_9 e = .met ↔ complete check_95e45d76a4ab_9 e :=
  met_iff check_95e45d76a4ab_9 e
example : tests check_95e45d76a4ab_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第十一条（节选）　工程建设项目附属绿化工程应当与主体工程同步规划和设计，并在主体工程投入使用的一年内完成。
同案两步履行核对
-/
def check_a3f9aa505df8_11 : Rule :=
  ⟨"工程建设项目附属绿化工程应当", "与主体工程同步规划和设计", "并", "在主体工程投入使用的一年内完成", .must⟩
theorem rule_a3f9aa505df8_11 (e : Evidence) :
    review check_a3f9aa505df8_11 e = .met ↔ complete check_a3f9aa505df8_11 e :=
  met_iff check_a3f9aa505df8_11 e
example : tests check_a3f9aa505df8_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
