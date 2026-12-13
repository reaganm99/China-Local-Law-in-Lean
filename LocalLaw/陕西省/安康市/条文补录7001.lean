import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第四十一条（节选）　本条例施行前，个人已经饲养犬只超过限养数量的，自本条例施行之日起九十日内按照本条例规定办理养犬登记后，可以继续饲养；
事项发生阶段核对
-/
def check_8bed1bcc9ebe_41 : Rule :=
  ⟨"本条例施行前，个人已经饲养犬只超过限养数量的，自本条例施行之日起九十日内按照本条例规定办理养犬登记", .after, "", .option, "继续饲养"⟩
theorem rule_8bed1bcc9ebe_41 (e : Evidence) :
    (review check_8bed1bcc9ebe_41 e = .missing ∨ review check_8bed1bcc9ebe_41 e = .prohibited) ↔
    conflict check_8bed1bcc9ebe_41 e := conflict_iff check_8bed1bcc9ebe_41 e
example : tests check_8bed1bcc9ebe_41 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十五条（节选）　未建立首期维修资金或者维修资金余额不足首期筹集金额百分之三十的，业主应当按照有关规定或者管理规约（临时管理规约），经业主共同决定，及时补建或者再次筹集维修资金。
条件与规范方向核对
-/
def check_653562bb8a03_75 : Rule :=
  ⟨"未建立首期维修资金或者维修资金余额不足首期筹集金额百分之三十", .condition, "业主", .duty, "按照有关规定或者管理规约（临时管理规约），经业主共同决定，及时补建或者再次筹集维修资金"⟩
theorem rule_653562bb8a03_75 (e : Evidence) :
    (review check_653562bb8a03_75 e = .missing ∨ review check_653562bb8a03_75 e = .prohibited) ↔
    conflict check_653562bb8a03_75 e := conflict_iff check_653562bb8a03_75 e
example : tests check_653562bb8a03_75 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
