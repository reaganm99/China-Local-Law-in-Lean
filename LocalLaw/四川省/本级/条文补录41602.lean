import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第九条（节选）　社会公共墓地整体规划应科学合理，建筑设施与整体布局、自然景观应和谐一致，绿化面积应达可绿化面积的90%以上。
社会公共墓地绿化比例
-/
-- 社会公共墓地绿化比例。仅在可绿化面积为正且绿化面积不超过它的同单位数据上计算，不判定规划布局。
def cemeteryGreen_1c5f20a953df_9 (greenable planted : Nat) : Bool :=
  decide (0 < greenable) && decide (planted ≤ greenable) && decide (9 * greenable ≤ 10 * planted)
theorem rule_1c5f20a953df_9 : cemeteryGreen_1c5f20a953df_9 100 90 = true ∧ cemeteryGreen_1c5f20a953df_9 100 89 = false := by decide
example : cemeteryGreen_1c5f20a953df_9 100 90 = true := by decide
example : cemeteryGreen_1c5f20a953df_9 100 100 = true := by decide
example : cemeteryGreen_1c5f20a953df_9 101 91 = true := by decide
example : cemeteryGreen_1c5f20a953df_9 100 89 = false := by decide
example : cemeteryGreen_1c5f20a953df_9 101 90 = false := by decide
example : cemeteryGreen_1c5f20a953df_9 0 0 = false := by decide

end LocalLaw.Supplement
