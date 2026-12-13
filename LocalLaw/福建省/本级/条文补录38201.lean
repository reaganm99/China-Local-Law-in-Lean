import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第十六条（节选）　除法律、法规规定的检查和评比项目以外，取消对自贸试验区企业的检查和评比项目。除法律、法规规定的行政事业性收费项目外，自贸试验区内的行政事业性收费一律免收。
区内收费免收的法定例外
-/
-- 只译第二句。检查评比的取消条件另行处理，未命中不推定应收费。
def appliesTo_8238a70eabf2_16 (insideFreeTradeZone administrativeCharge requiredByLawOrRegulation : Bool) : Bool :=
  insideFreeTradeZone && administrativeCharge && !requiredByLawOrRegulation
theorem rule_8238a70eabf2_16 : appliesTo_8238a70eabf2_16 true true false = true ∧ appliesTo_8238a70eabf2_16 false true false = false := by decide
example : appliesTo_8238a70eabf2_16 true true false = true := by decide
example : appliesTo_8238a70eabf2_16 false true false = false := by decide
example : appliesTo_8238a70eabf2_16 true false false = false := by decide
example : appliesTo_8238a70eabf2_16 true true true = false := by decide

end LocalLaw.Supplement
