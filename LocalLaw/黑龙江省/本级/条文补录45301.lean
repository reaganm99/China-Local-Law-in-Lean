import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十九条（节选）　架空电力线路的保护区：导线边线向外侧水平延伸并垂直于地面所形成的两平行面内的区域。在厂矿、城镇等人口密集地区之外的地区，各电压等级导线的边线向外侧水平延伸的距离为：-----------------------------------------------------------------------电压等级导线的边线向外侧水平延伸的距离----------------------------------------------------------------------1---10千伏5米35---110千伏10米220**---**330千伏15米500千伏20米-----------------------------------------------------------------------在厂矿、城镇等人口密集地区，各电压等级导线的边线在计算最大风偏情况下，距离建筑物的最小水平安全距离为：-----------------------------------------------------------------------电压等级距离建筑物最小水平距离----------------------------------------------------------------------10千伏绝缘导线0.75米10千伏裸导线1.5米35千伏3.0米66---110千伏4.0米154---220千伏5.0米330千伏6.0米500千伏8.5米-----------------------------------------------------------------------
人口密集地区之外架空线路延伸宽度表
-/
-- 人口密集地区之外架空线路延伸宽度表。只译第一表四个电压档，比较整千伏及边线向外侧水平延伸的法定厘米数，未译第二表建筑物间距。
def outsideDenseArea_6609f2a8cf6b_19 (notDense : Bool) (voltageKV offsetCm : Nat) : Bool :=
  notDense && ((decide (1 ≤ voltageKV ∧ voltageKV ≤ 10) && offsetCm == 500) || (decide (35 ≤ voltageKV ∧ voltageKV ≤ 110) && offsetCm == 1000) || (decide (220 ≤ voltageKV ∧ voltageKV ≤ 330) && offsetCm == 1500) || (voltageKV == 500 && offsetCm == 2000))
theorem rule_6609f2a8cf6b_19 : outsideDenseArea_6609f2a8cf6b_19 true 1 500 = true ∧ outsideDenseArea_6609f2a8cf6b_19 false 500 2000 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 1 500 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 10 500 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 35 1000 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 110 1000 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 220 1500 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 330 1500 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 500 2000 = true := by decide
example : outsideDenseArea_6609f2a8cf6b_19 false 500 2000 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 11 500 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 35 999 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 220 1501 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 501 2000 = false := by decide
example : outsideDenseArea_6609f2a8cf6b_19 true 500 1500 = false := by decide

end LocalLaw.Supplement
