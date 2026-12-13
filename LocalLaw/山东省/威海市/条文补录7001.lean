import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第三十条（节选）　违反本条例规定，破坏温泉资源或者污染环境、破坏生态，损害国家利益、社会公共利益的，人民检察院、法律规定的机关和有关组织可以依法向人民法院提起诉讼。
条件与规范方向核对
-/
def check_5aebaae81f5b_30 : Rule :=
  ⟨"违反本条例规定，破坏温泉资源或者污染环境、破坏生态，损害国家利益、社会公共利益", .condition, "人民检察院、法律规定的机关和有关组织", .option, "依法向人民法院提起诉讼"⟩
theorem rule_5aebaae81f5b_30 (e : Evidence) :
    (review check_5aebaae81f5b_30 e = .missing ∨ review check_5aebaae81f5b_30 e = .prohibited) ↔
    conflict check_5aebaae81f5b_30 e := conflict_iff check_5aebaae81f5b_30 e
example : tests check_5aebaae81f5b_30 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
