import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第十七条（节选）　混凝土（沥青）、砂浆预拌站，应当采取下列扬尘污染防治措施：（一）场区地面及出场道路应当硬化，并采取洒水、喷淋、冲洗、及时清扫等措施；（二）物料堆场应当建设密闭罩棚、挡风墙等防尘设施，临时堆存的砂石、水泥等应当采用防尘网（布）完全覆盖；（三）预拌生产过程应当实行密闭运行，粉料筒仓应当配置集尘除尘设施；（四）出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离场地。
逐项履行核对
-/
def check_fa9499f38c15_17 : Rule := ⟨.duty, "混凝土（沥青）、砂浆预拌站，应当采取下列扬尘污染防治措施：", ["场区地面及出场道路应当硬化，并采取洒水、喷淋、冲洗、及时清扫等措施", "物料堆场应当建设密闭罩棚、挡风墙等防尘设施，临时堆存的砂石、水泥等应当采用防尘网（布）完全覆盖", "预拌生产过程应当实行密闭运行，粉料筒仓应当配置集尘除尘设施", "出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离场地"]⟩
theorem rule_fa9499f38c15_17 (e : Evidence) (k : Nat) (s : String) (h : check_fa9499f38c15_17.items[k]? = some s) :
    (review check_fa9499f38c15_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fa9499f38c15_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fa9499f38c15_17 e k s h, applicable check_fa9499f38c15_17 e k s h⟩
example : probes check_fa9499f38c15_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
