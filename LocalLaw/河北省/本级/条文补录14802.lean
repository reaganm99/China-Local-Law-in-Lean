import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十条（节选）　省、设区的市、县（市、区）应当建立健全公共数据共享协调推进机制，统筹协调本行政区域公共数据共享工作。
同一义务下的连续要求记录
-/
def check_85c95cf21135_20 : Rule :=
  ⟨"省、设区的市、县（市、区）", ["建立健全公共数据共享协调推进机制", "统筹协调本行政区域公共数据共享工作"]⟩
theorem rule_85c95cf21135_20 (e : Evidence) :
    complete check_85c95cf21135_20 e = true ↔ e.sameCase = true ∧ e.context check_85c95cf21135_20.subject = .yes ∧
      (∃ a ∈ check_85c95cf21135_20.actions, documented check_85c95cf21135_20 e a = true) ∧
      ∀ a ∈ check_85c95cf21135_20.actions, e.applicable a = .no ∨ documented check_85c95cf21135_20 e a = true :=
  complete_iff check_85c95cf21135_20 e
set_option maxRecDepth 4096 in
example : tests check_85c95cf21135_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
