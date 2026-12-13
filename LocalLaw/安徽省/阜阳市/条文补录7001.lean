import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十二条（节选）　新建、改建和扩建污水处理厂时，污泥处理处置设施应当与污水处理设施同时规划、同时建设、同时投入运行。
事项发生阶段核对
-/
def check_7cad9ed62e72_12 : Rule :=
  ⟨"新建、改建和扩建污水处理厂", .during, "污泥处理处置设施", .duty, "与污水处理设施同时规划、同时建设、同时投入运行"⟩
theorem rule_7cad9ed62e72_12 (e : Evidence) :
    (review check_7cad9ed62e72_12 e = .missing ∨ review check_7cad9ed62e72_12 e = .prohibited) ↔
    conflict check_7cad9ed62e72_12 e := conflict_iff check_7cad9ed62e72_12 e
example : tests check_7cad9ed62e72_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
