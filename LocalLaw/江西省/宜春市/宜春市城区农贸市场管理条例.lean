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


/- 《宜春市城区农贸市场管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市城区农贸市场管理条例».Extra22

/- 原文
第二十二条　农贸市场所在地发生传染病疫情的，农贸市场开办者应当按照传染病防治的有关要求及时关闭市场、封存被污染的食用农产品以及相关设施等措施，配合卫生健康等部门做好密切接触者追踪、流行病学调查和环境卫生消杀等工作。
-/

/- 第22条节选，及时关闭市场。农贸市场所在地发生传染病疫情时，市场开办者应按传染病防治有关要求及时关闭市场 -/
def mustCloseMarket (localOutbreak marketOperator : Bool) : Bool :=
  localOutbreak && marketOperator

theorem mustCloseMarket_iff (localOutbreak marketOperator : Bool) :
    mustCloseMarket localOutbreak marketOperator = true ↔
      localOutbreak = true ∧ marketOperator = true := by
  cases localOutbreak <;> cases marketOperator <;> decide

example : mustCloseMarket true true = true := by decide
example : mustCloseMarket false true = false := by decide
example : mustCloseMarket true false = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市城区农贸市场管理条例».Extra22
