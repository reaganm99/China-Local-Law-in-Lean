import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第二十一条（节选）　城市管理综合执法部门查处违法占用城市道路、公共场所摆摊经营、兜售物品，设置户外广告，或者悬挂、张贴、涂写、刻画宣传品等违反城市市容管理规定行为时，应当责令其改正；
事项发生阶段核对
-/
def check_510eb21a9bfa_21 : Rule :=
  ⟨"城市管理综合执法部门查处违法占用城市道路、公共场所摆摊经营、兜售物品，设置户外广告，或者悬挂、张贴、涂写、刻画宣传品等违反城市市容管理规定行为", .during, "", .duty, "责令其改正"⟩
theorem rule_510eb21a9bfa_21 (e : Evidence) :
    (review check_510eb21a9bfa_21 e = .missing ∨ review check_510eb21a9bfa_21 e = .prohibited) ↔
    conflict check_510eb21a9bfa_21 e := conflict_iff check_510eb21a9bfa_21 e
example : tests check_510eb21a9bfa_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
