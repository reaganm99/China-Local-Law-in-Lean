import Std

/- 《山西省安全生产条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
-/

namespace LocalLaw.«山西省».«本级».«山西省安全生产条例»

/- 原文
第十五条　矿山、金属冶炼、道路运输和危险物品的生产、储存、装卸单位应当有注册安全工程师从事安全生产管理工作。
鼓励其他生产经营单位配备或者聘用注册安全工程师从事安全生产管理工作。
安全生产中介机构应当按照不少于安全生产专业服务人员百分之三十的比例配备注册安全工程师。
-/

/- 第三款。对安全生产专业服务人员总数为正的中介机构，用人数交叉相乘表示注册安全工程师比例不少于百分之三十 -/
def meetsEngineerRatio (engineers personnel : Nat) : Prop :=
  0 < personnel ∧ engineers ≤ personnel ∧ 30 * personnel ≤ 100 * engineers

theorem ratio_preserved_when_engineer_added {engineers personnel : Nat}
    (valid : meetsEngineerRatio engineers personnel) :
    meetsEngineerRatio (engineers + 1) (personnel + 1) := by
  unfold meetsEngineerRatio at *
  omega

example : meetsEngineerRatio 3 10 := by unfold meetsEngineerRatio; decide
example : ¬ meetsEngineerRatio 2 10 := by unfold meetsEngineerRatio; decide

/- 原文
第五十二条　具备安全培训条件的生产经营单位，应当以自主培训为主；不具备安全生产培训条件的生产经营单位，应当委托具备安全培训条件的安全培训机构，对从业人员进行安全培训。
-/

/- 全条。具备条件的生产经营单位以自主培训为主，否则委托具备条件的安全培训机构 -/
inductive TrainingArrangement where
  | mainlyInHouse
  | delegated

def compliantArrangement (employerQualified providerQualified : Bool) :
    TrainingArrangement → Bool
  | .mainlyInHouse => employerQualified
  | .delegated => !employerQualified && providerQualified

theorem neither_arrangement_complies_without_qualified_provider
    (arrangement : TrainingArrangement) :
    compliantArrangement false false arrangement = false := by
  cases arrangement <;> rfl

example : compliantArrangement true false .mainlyInHouse = true := rfl
example : compliantArrangement false true .delegated = true := rfl
example : compliantArrangement false false .delegated = false := rfl

end LocalLaw.«山西省».«本级».«山西省安全生产条例»
