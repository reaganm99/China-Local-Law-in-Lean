import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十四条（节选）　对能源消费增量超过所在地能源消费控制目标、节能考核结果未完成和未按期完成淘汰落后产能目标的地区，限制新上高耗能项目。
新增高耗能项目限制
-/
-- 新增高耗能项目限制。地区是否符合原文列明的考核与目标条件整体另核，不扩张到全部项目。
def energyProject_085d916a94dc_14 (regionAsListed newHighEnergyProject : Bool)  : Bool :=
  regionAsListed && newHighEnergyProject
theorem rule_085d916a94dc_14 : energyProject_085d916a94dc_14 true true = true ∧ energyProject_085d916a94dc_14 false true = false := by decide
example : energyProject_085d916a94dc_14 true true = true := by decide
example : energyProject_085d916a94dc_14 false true = false := by decide
example : energyProject_085d916a94dc_14 true false = false := by decide

end LocalLaw.Supplement
