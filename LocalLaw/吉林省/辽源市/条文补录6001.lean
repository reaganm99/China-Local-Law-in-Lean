import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十三条（节选）　市、县（区）、乡镇畜牧兽医技术推广机构，应当提供梅花鹿养殖、粪污资源化利用技术培训，并提供良种推广、疫病防治以及净化等服务。
同案两步履行核对
-/
def check_4376fc22870e_13 : Rule :=
  ⟨"市、县（区）、乡镇畜牧兽医技术推广机构，应当", "提供梅花鹿养殖、粪污资源化利用技术培训", "并", "提供良种推广、疫病防治以及净化等服务", .must⟩
theorem rule_4376fc22870e_13 (e : Evidence) :
    review check_4376fc22870e_13 e = .met ↔ complete check_4376fc22870e_13 e :=
  met_iff check_4376fc22870e_13 e
example : tests check_4376fc22870e_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
