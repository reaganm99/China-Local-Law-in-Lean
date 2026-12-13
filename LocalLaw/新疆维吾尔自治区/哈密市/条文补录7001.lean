import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第二十三条（节选）　期满后需要继续养犬的，养犬人应当在期满前三十日内，持有效免疫证明和养犬登记证，到原登记机关办理养犬延续登记。
条件与规范方向核对
-/
def check_057c25c95265_23 : Rule :=
  ⟨"期满后需要继续养犬", .condition, "养犬人", .duty, "在期满前三十日内，持有效免疫证明和养犬登记证，到原登记机关办理养犬延续登记"⟩
theorem rule_057c25c95265_23 (e : Evidence) :
    (review check_057c25c95265_23 e = .missing ∨ review check_057c25c95265_23 e = .prohibited) ↔
    conflict check_057c25c95265_23 e := conflict_iff check_057c25c95265_23 e
example : tests check_057c25c95265_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第五十七条（节选）　市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见、回答询问。
事项发生阶段核对
-/
def check_0e16491dc8bb_57 : Rule :=
  ⟨"市人民代表大会各代表团或者常务委员会分组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见、回答询问"⟩
theorem rule_0e16491dc8bb_57 (e : Evidence) :
    (review check_0e16491dc8bb_57 e = .missing ∨ review check_0e16491dc8bb_57 e = .prohibited) ↔
    conflict check_0e16491dc8bb_57 e := conflict_iff check_0e16491dc8bb_57 e
example : tests check_0e16491dc8bb_57 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十八条（节选）　供热单位未与热用户签订供热用热合同，但已形成事实供热用热关系的，热用户应当交纳热费。
条件与规范方向核对
-/
def check_6b3f4aedbbce_18 : Rule :=
  ⟨"供热单位未与热用户签订供热用热合同，但已形成事实供热用热关系", .condition, "热用户", .duty, "交纳热费"⟩
theorem rule_6b3f4aedbbce_18 (e : Evidence) :
    (review check_6b3f4aedbbce_18 e = .missing ∨ review check_6b3f4aedbbce_18 e = .prohibited) ↔
    conflict check_6b3f4aedbbce_18 e := conflict_iff check_6b3f4aedbbce_18 e
example : tests check_6b3f4aedbbce_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
