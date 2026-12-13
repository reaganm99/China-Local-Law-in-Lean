import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第二十四条（节选）　主要渔具的网目不得小于下列标准：中速网囊网9厘米，三层刺网中间层网衣8厘米，刺网（丝网，不含刁子网）7厘米，流刺网12厘米，稀大网取鱼部分网衣7厘米，卡子钓的卡子长度6厘米。
主要渔具网目下限
-/
-- 主要渔具网目下限。真限流刺网，假限中速网囊网，按整厘米核对。
def fishingMesh_120c656d809b_24 (driftNet : Bool) (cm : Nat) : Bool :=
  decide ((if driftNet then 12 else 9) ≤ cm)
theorem rule_120c656d809b_24 : fishingMesh_120c656d809b_24 true 12 = true ∧ fishingMesh_120c656d809b_24 true 11 = false := by decide
example : fishingMesh_120c656d809b_24 true 12 = true := by decide
example : fishingMesh_120c656d809b_24 false 9 = true := by decide
example : fishingMesh_120c656d809b_24 true 11 = false := by decide
example : fishingMesh_120c656d809b_24 false 8 = false := by decide

end LocalLaw.Supplement
