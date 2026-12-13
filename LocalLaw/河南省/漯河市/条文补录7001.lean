import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《漯河市电动自行车服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a92061d1133be
原文节选
第十六条（节选）　没有设置停放区域的，电动自行车停放不得妨碍其他车辆和行人通行。
条件与规范方向核对
-/
def check_ba19949f90c4_16 : Rule :=
  ⟨"没有设置停放区域", .condition, "电动自行车停放", .ban, "妨碍其他车辆和行人通行"⟩
theorem rule_ba19949f90c4_16 (e : Evidence) :
    (review check_ba19949f90c4_16 e = .missing ∨ review check_ba19949f90c4_16 e = .prohibited) ↔
    conflict check_ba19949f90c4_16 e := conflict_iff check_ba19949f90c4_16 e
example : tests check_ba19949f90c4_16 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
