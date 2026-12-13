import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七十五条（节选）　本条例所称阳宗海主要入湖河道包括：阳宗大河、七星河、鲁西冲河、东排浸沟。
阳宗海主要入湖河道范围
-/
-- 核对所指水体及主要入湖河道名称。未列明项不作扩大推断。
def inflow_a6c1c93fcfac_75 (yangzongLake : Bool) (item : String) : Bool :=
  yangzongLake && (["阳宗大河", "七星河", "鲁西冲河", "东排浸沟"] : List String).contains item
theorem rule_a6c1c93fcfac_75 : inflow_a6c1c93fcfac_75 true "阳宗大河" = true ∧ inflow_a6c1c93fcfac_75 false "阳宗大河" = false := by decide
example : inflow_a6c1c93fcfac_75 true "阳宗大河" = true := by decide
example : inflow_a6c1c93fcfac_75 true "东排浸沟" = true := by decide
example : inflow_a6c1c93fcfac_75 false "阳宗大河" = false := by decide
example : inflow_a6c1c93fcfac_75 true "未列项目" = false := by decide

end LocalLaw.Supplement
