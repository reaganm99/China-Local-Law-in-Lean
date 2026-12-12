import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第二十三条（节选）　城市供热价格的制定和调整由市价格行政主管部门会同市供热行政主管部门提出方案，并举行听证，按规定程序报批后实施。
会同分工核对
-/
def check_7643bc850a98_23 : Rule := ⟨"城市供热价格的制定和调整", "市价格行政主管部门", .assignment, .joint, "市供热行政主管部门", "提出方案，并举行听证，按规定程序报批后实施"⟩
theorem rule_7643bc850a98_23 (e : Evidence) :
    review check_7643bc850a98_23 e = outcome .assignment (e check_7643bc850a98_23).performed ∧
      outcome .assignment (e check_7643bc850a98_23).performed ≠ .pending ↔
    corresponds check_7643bc850a98_23 e ∧ outcome .assignment (e check_7643bc850a98_23).performed ≠ .pending :=
  review_iff check_7643bc850a98_23 e
example : tests check_7643bc850a98_23 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
