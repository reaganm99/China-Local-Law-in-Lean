import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第十六条（节选）　建设项目的立体绿化符合相关技术标准和规范的，其面积可以按照一定比例折算为规划绿地总面积。
条件与规范方向核对
-/
def check_2f3a3e84ee96_16 : Rule :=
  ⟨"建设项目的立体绿化符合相关技术标准和规范", .condition, "其面积", .option, "按照一定比例折算为规划绿地总面积"⟩
theorem rule_2f3a3e84ee96_16 (e : Evidence) :
    (review check_2f3a3e84ee96_16 e = .missing ∨ review check_2f3a3e84ee96_16 e = .prohibited) ↔
    conflict check_2f3a3e84ee96_16 e := conflict_iff check_2f3a3e84ee96_16 e
example : tests check_2f3a3e84ee96_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
