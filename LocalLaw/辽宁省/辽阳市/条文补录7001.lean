import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文节选
第十五条（节选）　一级保护区、二级保护区及准保护区已建成的道路，出现不符合经审批的环境影响评价文件的情形的，建设单位应当组织环境影响后评价；
条件与规范方向核对
-/
def check_474d8c5b5e06_15 : Rule :=
  ⟨"一级保护区、二级保护区及准保护区已建成的道路，出现不符合经审批的环境影响评价文件的情形", .condition, "建设单位", .duty, "组织环境影响后评价"⟩
theorem rule_474d8c5b5e06_15 (e : Evidence) :
    (review check_474d8c5b5e06_15 e = .missing ∨ review check_474d8c5b5e06_15 e = .prohibited) ↔
    conflict check_474d8c5b5e06_15 e := conflict_iff check_474d8c5b5e06_15 e
example : tests check_474d8c5b5e06_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
