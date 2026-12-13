import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十六条（节选）　矿山、金属冶炼建设项目或者用于生产、储存、装卸危险物品的建设项目实施过程中，安全设施设计需要作重大修改的，应当经原批准单位同意。
安全设施设计重大修改的同意
-/
-- 须经原批准单位同意，建设项目属于原文列举类型由外部判定。
def appliesTo_440172a91365_16 (listedProject duringImplementation majorDesignChange : Bool) : Bool :=
  listedProject && duringImplementation && majorDesignChange
theorem rule_440172a91365_16 : appliesTo_440172a91365_16 true true true = true ∧ appliesTo_440172a91365_16 false true true = false := by decide
example : appliesTo_440172a91365_16 true true true = true := by decide
example : appliesTo_440172a91365_16 false true true = false := by decide
example : appliesTo_440172a91365_16 true false true = false := by decide
example : appliesTo_440172a91365_16 true true false = false := by decide

end LocalLaw.Supplement
