import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第九条（节选）　未按时提请审议的，提案人应当向市人民代表大会常务委员会主任会议提交书面说明。
条件与规范方向核对
-/
def check_e2036c93dbaf_9 : Rule :=
  ⟨"未按时提请审议", .condition, "提案人", .duty, "向市人民代表大会常务委员会主任会议提交书面说明"⟩
theorem rule_e2036c93dbaf_9 (e : Evidence) :
    (review check_e2036c93dbaf_9 e = .missing ∨ review check_e2036c93dbaf_9 e = .prohibited) ↔
    conflict check_e2036c93dbaf_9 e := conflict_iff check_e2036c93dbaf_9 e
example : tests check_e2036c93dbaf_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
