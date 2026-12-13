import Std

/- 《阳泉市大气污染防治条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市大气污染防治条例»

/- 原文
第十二条　市、县（区）人民政府应当实施煤炭消费总量控制，逐步削减煤炭消费总量，按照本行政区域煤炭消费总量控制年度目标，制定燃煤削减和清洁能源改造计划并组织实施。
市、县（区）人民政府应当按照国家、省的有关规定，依法划定并逐步扩大禁煤区的范围。
禁煤区范围内，除煤电、集中供热和原料用煤企业外，禁止储存、销售、燃用煤炭。
-/

/- 禁煤区第三款。禁煤区内储存、销售、燃用煤炭受禁令约束，但排除煤电、集中供热和原料用煤企业 -/
inductive CoalEnterprise where
  | power | districtHeating | feedstock | other
  deriving DecidableEq

inductive CoalActivity where
  | store | sell | burn | other
  deriving DecidableEq

def coalProhibited (inZone : Bool) (enterprise : CoalEnterprise) (activity : CoalActivity) : Prop :=
  inZone = true ∧ enterprise = .other ∧ (activity = .store ∨ activity = .sell ∨ activity = .burn)

theorem coalEnterpriseExceptions (e : CoalEnterprise) (a : CoalActivity)
    (exception : e = .power ∨ e = .districtHeating ∨ e = .feedstock) :
    ¬ coalProhibited true e a := by
  rintro ⟨_, ordinary, _⟩
  rw [ordinary] at exception
  simp at exception

example : coalProhibited true .other .burn := by unfold coalProhibited; decide
example : ¬ coalProhibited true .feedstock .store := by unfold coalProhibited; decide
example : ¬ coalProhibited false .other .sell := by unfold coalProhibited; decide

/- 原文
第二十七条　排放污染物超过标准的机动车和非道路移动机械，由市机动车排放检验机构和县（区）人民政府生态环境主管部门责令机动车所有者停止使用，限期维修。经检验合格的，方可上路行驶或者使用。
-/

/- 超标后的恢复使用。超标车辆或非道路移动机械被责令停用，只有经检验合格才能恢复相应行驶或使用 -/
def emissionUseBlocked (previouslyOverLimit inspectionPassed : Bool) : Prop :=
  previouslyOverLimit = true ∧ inspectionPassed = false

theorem repairAloneInsufficient (passed : Bool) (h : passed = false) :
    emissionUseBlocked true passed :=
  ⟨rfl, h⟩

example : emissionUseBlocked true false := by unfold emissionUseBlocked; decide
example : ¬ emissionUseBlocked true true := by unfold emissionUseBlocked; decide

end LocalLaw.«山西省».«阳泉市».«阳泉市大气污染防治条例»
