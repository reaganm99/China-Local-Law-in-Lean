import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第三条（节选）　海上搜救的对象是：（一）发生火灾、爆炸、碰撞、搁浅、触礁、倾覆、操纵能力受损、大风遇险等海难事故的船舶、设施上的遇险人员；（二）海上失事或者迫降的航空器上的遇险人员；（三）海上紧急伤病人员；（四）其他海上遇险人员。
地方民生与行业管理的明确范围及对应职责
-/
-- 只核对第三、四项所列救助对象。第一项取「海上搜救」这类主体或条件，第二项取「海上紧急伤病人员」这类对应事项。
def listedPair_40a5c8f5e54a_3 (scope item : String) : Bool :=
  (["海上搜救"] : List String).contains scope && (["海上紧急伤病人员", "其他海上遇险人员"] : List String).contains item
theorem rule_40a5c8f5e54a_3 (s i : String) :
    listedPair_40a5c8f5e54a_3 s i = true ↔ s ∈ (["海上搜救"] : List String) ∧ i ∈ (["海上紧急伤病人员", "其他海上遇险人员"] : List String) := by
  simp only [listedPair_40a5c8f5e54a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_40a5c8f5e54a_3 "海上搜救" "海上紧急伤病人员" = true := by decide
example : listedPair_40a5c8f5e54a_3 "海上搜救" "其他海上遇险人员" = true := by decide
example : listedPair_40a5c8f5e54a_3 "海上搜救" "未列事项" = false := by decide
example : listedPair_40a5c8f5e54a_3 "未列对象" "其他海上遇险人员" = false := by decide

end LocalLaw.Supplement
