import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第十九条（节选）　未建民兵、预备役组织的单位，依法应当服预备役的公民，必须到当地军事领导指挥机关指定的地点参加预备役登记。
未建组织单位的登记义务
-/
-- 单位未建立条列组织且公民依法应服预备役时触发指定地点登记义务。
def appliesTo_7b8bcce6671f_19 (unitWithoutOrganization citizenLiableForReserve : Bool) : Bool :=
  unitWithoutOrganization && citizenLiableForReserve
theorem rule_7b8bcce6671f_19 : appliesTo_7b8bcce6671f_19 true true = true ∧ appliesTo_7b8bcce6671f_19 false true = false := by decide
example : appliesTo_7b8bcce6671f_19 true true = true := by decide
example : appliesTo_7b8bcce6671f_19 false true = false := by decide
example : appliesTo_7b8bcce6671f_19 true false = false := by decide

end LocalLaw.Supplement
