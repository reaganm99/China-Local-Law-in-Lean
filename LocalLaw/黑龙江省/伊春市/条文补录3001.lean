import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十一条（节选）　单位提出立法建议项目，应当包括法规名称、立法依据、立法目的、需要解决的主要问题和采取的对策等内容；
明确事项核对
-/
def check_b49fe23c210b_21 : Rule := ⟨"单位提出立法建议项目，", .specify, none, "包括", "法规名称、立法依据、立法目的、需要解决的主要问题和采取的对策等内容", []⟩
theorem rule_b49fe23c210b_21 (e : Evidence) :
    review check_b49fe23c210b_21 e = .unmet ↔ deficient check_b49fe23c210b_21 e :=
  gap_iff check_b49fe23c210b_21 e
example : tests check_b49fe23c210b_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十七条（节选）　绿道建设应当包括绿廊、慢行道、驿站和指示标牌等设施，
明确事项核对
-/
def check_e84057daca7b_17 : Rule := ⟨"绿道建设", .specify, none, "包括", "绿廊、慢行道、驿站和指示标牌等设施", []⟩
theorem rule_e84057daca7b_17 (e : Evidence) :
    review check_e84057daca7b_17 e = .unmet ↔ deficient check_e84057daca7b_17 e :=
  gap_iff check_e84057daca7b_17 e
example : tests check_e84057daca7b_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
