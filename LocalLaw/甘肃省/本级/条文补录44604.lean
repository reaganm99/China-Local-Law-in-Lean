import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十三条（节选）　专职人民武装干部队伍应当保持稳定，因工作需要调整交流时，应当先征求有任免权限的军分区(警备区)或者县(市、区)人民武装部的意见；兼任预备役部队预备役军官的，还应当征求预备役部队的意见。
干部调整交流时征求意见程序
-/
-- 专职干部因工作需要调整交流，先征求有任免权限一方的意见，兼任预备役军官时还需征求预备役部队意见。
def appliesTo_42a50e4b00ba_13 (workTransferNeeded competentSubdistrictConsulted competentCountyOfficeConsulted concurrentReserveOfficer reserveUnitConsulted : Bool) : Bool :=
  workTransferNeeded && (competentSubdistrictConsulted || competentCountyOfficeConsulted) && (!concurrentReserveOfficer || reserveUnitConsulted)
theorem rule_42a50e4b00ba_13 : appliesTo_42a50e4b00ba_13 true false true false false = true ∧ appliesTo_42a50e4b00ba_13 false false true false false = false := by decide
example : appliesTo_42a50e4b00ba_13 true false true false false = true := by decide
example : appliesTo_42a50e4b00ba_13 true true false false false = true := by decide
example : appliesTo_42a50e4b00ba_13 false false true false false = false := by decide
example : appliesTo_42a50e4b00ba_13 true false false false false = false := by decide
example : appliesTo_42a50e4b00ba_13 true false true true false = false := by decide

end LocalLaw.Supplement
