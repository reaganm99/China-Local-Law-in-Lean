import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第十一条（节选）　饲养护卫犬的单位，饲养区与办公区应当分离，并设置犬笼、犬舍或者围墙等圈养措施以及养犬标识。
同案两步履行核对
-/
def check_12861f829f4b_11 : Rule :=
  ⟨"饲养护卫犬的单位，饲养区与办公区应当", "分离", "并", "设置犬笼、犬舍或者围墙等圈养措施以及养犬标识", .must⟩
theorem rule_12861f829f4b_11 (e : Evidence) :
    review check_12861f829f4b_11 e = .met ↔ complete check_12861f829f4b_11 e :=
  met_iff check_12861f829f4b_11 e
example : tests check_12861f829f4b_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十五条（节选）　任何单位和个人开发利用非物质文化遗产代表性项目，应当尊重其传统形式和文化内涵，不得歪曲、贬损、滥用和过度开发。
同案履行及禁止核对
-/
def check_21ca395ce06e_25 : Rule :=
  ⟨"任何单位和个人开发利用非物质文化遗产代表性项目，应当", "尊重其传统形式和文化内涵", "不得", "歪曲、贬损、滥用和过度开发", .mustNot⟩
theorem rule_21ca395ce06e_25 (e : Evidence) :
    review check_21ca395ce06e_25 e = .met ↔ complete check_21ca395ce06e_25 e :=
  met_iff check_21ca395ce06e_25 e
example : tests check_21ca395ce06e_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
