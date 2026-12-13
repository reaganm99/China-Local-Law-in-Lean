import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第十四条（节选）　本条例公布前使用泡沫制品、塑料瓶等作为海水养殖设施的，应当在所在地县级以上人民政府规定的时限内予以清除并改造升级。
条件与规范方向核对
-/
def check_a22f20a4fa58_14 : Rule :=
  ⟨"本条例公布前使用泡沫制品、塑料瓶等作为海水养殖设施", .condition, "", .duty, "在所在地县级以上人民政府规定的时限内予以清除并改造升级"⟩
theorem rule_a22f20a4fa58_14 (e : Evidence) :
    (review check_a22f20a4fa58_14 e = .missing ∨ review check_a22f20a4fa58_14 e = .prohibited) ↔
    conflict check_a22f20a4fa58_14 e := conflict_iff check_a22f20a4fa58_14 e
example : tests check_a22f20a4fa58_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
