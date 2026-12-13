import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第九条（节选）　导游人员在导游服务开始前，应当请旅游者核验导游证件和接受旅行社委派的手续，与旅游者核对电子行程单或者其他形式约定的行程安排。
事项发生阶段核对
-/
def check_d778c271d5ab_9 : Rule :=
  ⟨"导游人员在导游服务开始", .before, "", .duty, "请旅游者核验导游证件和接受旅行社委派的手续，与旅游者核对电子行程单或者其他形式约定的行程安排"⟩
theorem rule_d778c271d5ab_9 (e : Evidence) :
    (review check_d778c271d5ab_9 e = .missing ∨ review check_d778c271d5ab_9 e = .prohibited) ↔
    conflict check_d778c271d5ab_9 e := conflict_iff check_d778c271d5ab_9 e
example : tests check_d778c271d5ab_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第三十六条（节选）　因违反本条例造成长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，国家规定的机关和法律规定的组织可以依据有关法律规定提起公益诉讼。
条件与规范方向核对
-/
def check_f87695877851_36 : Rule :=
  ⟨"因违反本条例造成长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害", .condition, "国家规定的机关和法律规定的组织", .option, "依据有关法律规定提起公益诉讼"⟩
theorem rule_f87695877851_36 (e : Evidence) :
    (review check_f87695877851_36 e = .missing ∨ review check_f87695877851_36 e = .prohibited) ↔
    conflict check_f87695877851_36 e := conflict_iff check_f87695877851_36 e
example : tests check_f87695877851_36 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
