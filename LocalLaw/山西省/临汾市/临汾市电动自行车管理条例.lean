import Std

/- 《临汾市电动自行车管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市电动自行车管理条例»

/- 原文
第二十六条　电动自行车上装载物的，高度自地面起不得超出1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米，不得遗撒、飘散载运物。
-/

/- 电动自行车载物。以厘米记录高度及左右、前后超出量，同时核对遗撒和飘散。 -/
def cargoComplies (height left right front rear : Nat) (spills scatters : Bool) : Prop :=
  height ≤ 150 ∧ left ≤ 15 ∧ right ≤ 15 ∧ front = 0 ∧ rear ≤ 30 ∧
    spills = false ∧ scatters = false
theorem cargo_height_limit {height left right front rear : Nat} {spills scatters : Bool}
    (h : cargoComplies height left right front rear spills scatters) :
    height ≤ 150 := h.1
example : cargoComplies 150 15 15 0 30 false false := by
  unfold cargoComplies
  decide
example : ¬ cargoComplies 150 15 15 1 30 false false := by
  unfold cargoComplies
  decide
example : ¬ cargoComplies 150 15 15 0 30 false true := by
  unfold cargoComplies
  decide

/- 原文
第三十七条　违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门及其交通警察应当指出其违法行为，给予口头警告后放行。
-/

/- 轻微违规的处理。指出违法行为、口头警告后放行的义务取决于违反本条例、情节轻微且未影响道路通行。 -/
def warningThenReleaseRequired (violated minor affectedTraffic : Bool) : Bool :=
  violated && minor && !affectedTraffic
theorem traffic_impact_excludes_warning_rule :
    warningThenReleaseRequired true true true = false := rfl
example : warningThenReleaseRequired true true false = true := rfl
example : warningThenReleaseRequired true false false = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市电动自行车管理条例»


/- 《临汾市电动自行车管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2021-10-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市电动自行车管理条例».Extra33

/- 原文
第三十三条　鼓励单位和居民小区采取技术防范措施防止电动自行车在楼梯间等公共区域停放、充电。
-/

/- 行政倡导。鼓励单位居民小区防止电动自行车在楼梯间等公共区域停放充电。 -/
def sharedAreaElectricCyclePrevention33 (organization residentialCompound publicArea electricBicycle parking charging : Bool) : Bool := (organization || residentialCompound) && publicArea && electricBicycle && (parking || charging)
theorem sharedAreaElectricCyclePrevention33Positive : sharedAreaElectricCyclePrevention33 false true true true false true = true := rfl
example : sharedAreaElectricCyclePrevention33 false true true true false true = true := rfl
example : sharedAreaElectricCyclePrevention33 false true false true false true = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市电动自行车管理条例».Extra33
