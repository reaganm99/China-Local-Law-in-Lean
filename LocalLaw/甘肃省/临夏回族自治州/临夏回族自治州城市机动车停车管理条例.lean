import Std

/- 《临夏回族自治州城市机动车停车管理条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-08-06
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州城市机动车停车管理条例»

/- 原文
第十四条　新建、改建、扩建的公共建筑、商业街区、住宅小区、大中型建筑等项目，应当按照标准配套建设停车场（库）。配套建设的停车场（库）应当与主体工程同步设计、同步施工、同时验收、同时交付使用。建筑物改变功能的，应当按照改变功能后的标准配建停车场（库）。
县（市）人民政府应当组织自然资源、住房和城乡建设、城市管理等主管部门对擅自改变用途的停车场（库）进行清理整顿，恢复停车功能。
-/

/- 依法应按标准配套建设停车场库的新建、改建、扩建项目。按标准配建，并与主体工程同步设计、同步施工、同时验收及同时交付使用 -/
def parkingConstructionConditionsMet
    (meetsStandard designTogether constructionTogether acceptanceTogether deliveryTogether : Bool) : Bool :=
  meetsStandard && designTogether && constructionTogether && acceptanceTogether && deliveryTogether

theorem synchronizedAcceptanceRequired (acceptanceTogether : Bool) :
    parkingConstructionConditionsMet true true true acceptanceTogether true = acceptanceTogether := by
  cases acceptanceTogether <;> rfl

example : parkingConstructionConditionsMet true true true true true = true := rfl
example : parkingConstructionConditionsMet true true true true false = false := rfl
example : parkingConstructionConditionsMet true true true false true = false := rfl

/- 原文
第三十七条　违反本条例第二十六条规定，将投入使用的停车设施擅自停止使用或者改作他用的，由县（市）人民政府住房和城乡建设主管部门责令限期改正，并处五千元以上一万元以下罚款。
-/

/- 已投入使用停车设施被擅自停用或者改作他用。县市住房城乡建设主管部门责令限期改正，并处五千元以上一万元以下罚款 -/
def parkingMisuseFineApplies
    (inUse unauthorized stopped repurposed : Bool) (amount : Nat) : Prop :=
  (inUse && unauthorized && (stopped || repurposed)) = true ∧ 5000 ≤ amount ∧ amount ≤ 10000

theorem fineHasStatutoryBounds {inUse unauthorized stopped repurposed : Bool} {amount : Nat}
    (h : parkingMisuseFineApplies inUse unauthorized stopped repurposed amount) :
    5000 ≤ amount ∧ amount ≤ 10000 := h.2

example : parkingMisuseFineApplies true true true false 5000 := by
  unfold parkingMisuseFineApplies
  decide
example : parkingMisuseFineApplies true true false true 10000 := by
  unfold parkingMisuseFineApplies
  decide
example : ¬ parkingMisuseFineApplies true true true false 10001 := by
  unfold parkingMisuseFineApplies
  decide
example : ¬ parkingMisuseFineApplies true false true false 5000 := by
  unfold parkingMisuseFineApplies
  decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州城市机动车停车管理条例»
