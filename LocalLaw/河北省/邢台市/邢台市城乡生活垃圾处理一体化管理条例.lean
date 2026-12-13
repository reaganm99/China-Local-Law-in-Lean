import Std

/- 《邢台市城乡生活垃圾处理一体化管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-01-23，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城乡生活垃圾处理一体化管理条例»

/- 原文
第二十四条　市、县级人民政府应当积极探索生活垃圾分类新模式，城镇地区财政部门应当在年度预算中列支专项费用，作为开展生活垃圾分类和低价值回收物回收的激励资金。
-/

/- 城镇地区财政部门的专项费用安排。在年度预算中列支专项费用，用于生活垃圾分类及低价值回收物回收激励 -/
def incentiveBudgetMet (annualSpecialExpense fundsSorting fundsLowValueRecovery : Bool) : Bool :=
  annualSpecialExpense && fundsSorting && fundsLowValueRecovery

theorem omittingRecoveryIncentiveFails (annualSpecialExpense fundsSorting : Bool) :
    incentiveBudgetMet annualSpecialExpense fundsSorting false = false := by
  simp [incentiveBudgetMet]

example : incentiveBudgetMet true true true = true := by decide
example : incentiveBudgetMet false true true = false := by decide

/- 原文
第三十九条　违反本条例第二十三条第二款规定，未按规定缴纳垃圾处理费的，由市、县级人民政府环境卫生行政主管部门责令限期缴纳。逾期不缴纳的，对单位处应当缴纳的垃圾处理费三倍以下且不超过三万元的罚款；对个人处应当缴纳的生活垃圾处理费三倍以下且不超过一千元的罚款。
-/

/- 对责令限期缴费后仍逾期未缴者的罚款上限。逾期未缴才适用此罚款，单位上限为应缴费三倍与三万元的较小值，个人上限为应缴费三倍与一千元的较小值，金额按元建模 -/
def overdueFineCap (orderedToPay overdueUnpaid isUnit : Bool) (fee : Nat) : Option Nat :=
  if orderedToPay && overdueUnpaid then
    some (min (3 * fee) (if isUnit then 30000 else 1000))
  else none

theorem unitFineCapRespectsBothLimits (fee : Nat) :
    ∃ cap, overdueFineCap true true true fee = some cap ∧ cap ≤ 3 * fee ∧ cap ≤ 30000 := by
  exact ⟨min (3 * fee) 30000, rfl, Nat.min_le_left _ _, Nat.min_le_right _ _⟩

example : overdueFineCap true true false 500 = some 1000 := by decide
example : overdueFineCap true true true 8000 = some 24000 := by decide
example : overdueFineCap true false false 500 = none := by decide

end LocalLaw.«河北省».«邢台市».«邢台市城乡生活垃圾处理一体化管理条例»


/- 《邢台市城乡生活垃圾处理一体化管理条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-01-23，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市城乡生活垃圾处理一体化管理条例».Extra8

/- 原文
第八条　城乡生活垃圾分为以下四类：
（一）可回收垃圾，是指适宜回收和资源利用的生活垃圾。主要包括：废纸，废塑料，废金属，废包装物，废旧纺织物，废弃电器电子产品，废玻璃，废纸塑铝复合包装等。
（二）易腐垃圾，是指餐厨废弃物、家庭厨余垃圾和农业生产、集贸市场产生的容易腐烂的有机垃圾。主要包括：相关单位食堂、宾馆、饭店、家庭等产生的餐厨垃圾，农业生产过程中产生的有机废弃物，农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、肉碎骨、蛋壳、畜禽产品内脏等。
（三）有害垃圾，是指对人体健康、自然环境造成直接或者潜在危害的生活垃圾。主要包括：废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等。
（四）其他垃圾，是指前三项以外的生活垃圾。
-/

/- 生活垃圾四类及类别示例。以各分项的代表性废弃物建模；其他垃圾对应前三项以外的生活垃圾。 -/
inductive WasteCategory where
  | recyclable | perishable | hazardous | other
  deriving DecidableEq

inductive HouseholdWasteExample where
  | wastePaper | vegetableScraps | spentFluorescentTube | outsideFirstThree

def wasteCategory : HouseholdWasteExample → WasteCategory
  | .wastePaper => .recyclable
  | .vegetableScraps => .perishable
  | .spentFluorescentTube => .hazardous
  | .outsideFirstThree => .other

theorem wastePaperIsRecyclable : wasteCategory .wastePaper = .recyclable := rfl

example : wasteCategory .vegetableScraps = .perishable := rfl
example : wasteCategory .spentFluorescentTube = .hazardous := rfl
example : wasteCategory .outsideFirstThree ≠ .recyclable := by decide

end LocalLaw.«河北省».«邢台市».«邢台市城乡生活垃圾处理一体化管理条例».Extra8
