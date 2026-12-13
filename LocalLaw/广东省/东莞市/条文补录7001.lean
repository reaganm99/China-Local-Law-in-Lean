import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第十一条（节选）　制定、修改管理规约、业主大会议事规则的，业主大会会议组织者应当在组织业主表决前把管理规约、业主大会议事规则草案相关事项书面告知村（居）民委员会，听取村（居）民委员会的意见建议。
条件与规范方向核对
-/
def check_0c0536d35958_11 : Rule :=
  ⟨"制定、修改管理规约、业主大会议事规则", .condition, "业主大会会议组织者", .duty, "在组织业主表决前把管理规约、业主大会议事规则草案相关事项书面告知村（居）民委员会，听取村（居）民委员会的意见建议"⟩
theorem rule_0c0536d35958_11 (e : Evidence) :
    (review check_0c0536d35958_11 e = .missing ∨ review check_0c0536d35958_11 e = .prohibited) ↔
    conflict check_0c0536d35958_11 e := conflict_iff check_0c0536d35958_11 e
example : tests check_0c0536d35958_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
