import Std

/-
《宜春市城区农贸市场管理条例》
制定机关：宜春市人民代表大会常务委员会
版本：2022年10月28日通过，2022年11月25日江西省人大常委会批准，2022年12月7日公布，2023年1月1日施行
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
-/

namespace LocalLaw.«江西省».«宜春市».«农贸市场管理»

/- 原文 · 第九条 · 第（三）项（节录）
第九条（节录）
（三）按照步行十五分钟便民生活圈、服务半径一千至一千五百米的标准规划建设，新建农贸市场经营面积不少于一千平方米。
-/

/- 只核对本项中的经营面积门槛。用有理数记录平方米，可表示不足整平方米的面积。
步行生活圈、服务半径及其他选址条件另行核对。 -/
def MeetsOperatingAreaRequirement (isNew : Bool) (squareMetres : Rat) : Prop :=
  isNew = true → 1000 ≤ squareMetres

theorem new_market_meets_area_requirement (squareMetres : Rat) :
    MeetsOperatingAreaRequirement true squareMetres ↔ 1000 ≤ squareMetres := by
  simp [MeetsOperatingAreaRequirement]

example : MeetsOperatingAreaRequirement true 1000 := by
  rw [new_market_meets_area_requirement]
  decide
example : ¬ MeetsOperatingAreaRequirement true (1999 / 2) := by
  rw [new_market_meets_area_requirement]
  decide +kernel
example : MeetsOperatingAreaRequirement false (1999 / 2) := by
  simp [MeetsOperatingAreaRequirement]

end LocalLaw.«江西省».«宜春市».«农贸市场管理»
