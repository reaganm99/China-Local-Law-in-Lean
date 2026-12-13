import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十一条（节选）　因特殊情况不能避开历史建筑的，应当报建瓯市城乡规划主管部门会同建瓯历史文化名城保护主管部门批准，实施原址保护。
条件与规范方向核对
-/
def check_9db674fea313_31 : Rule :=
  ⟨"因特殊情况不能避开历史建筑", .condition, "", .duty, "报建瓯市城乡规划主管部门会同建瓯历史文化名城保护主管部门批准，实施原址保护"⟩
theorem rule_9db674fea313_31 (e : Evidence) :
    (review check_9db674fea313_31 e = .missing ∨ review check_9db674fea313_31 e = .prohibited) ↔
    conflict check_9db674fea313_31 e := conflict_iff check_9db674fea313_31 e
example : tests check_9db674fea313_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
