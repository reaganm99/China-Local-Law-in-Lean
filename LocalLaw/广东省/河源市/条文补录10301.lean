import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十七条（节选）　市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行前将法规草案文本发给代表，并可以适时组织代表研读讨论，征求代表的意见。
义务和选项分句分别核对
-/
def check_e7f25b64f67b_27 : Rule :=
  ⟨⟨"市人民代表大会常务委员会决定提请市人民代表大会会议审议的地方性法规案，", .duty, "在会议举行前将法规草案文本发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表的意见"⟩⟩
theorem rule_e7f25b64f67b_27 (a b : Evidence) :
    verified check_e7f25b64f67b_27.first a (review check_e7f25b64f67b_27 a b).1 ∧
    verified check_e7f25b64f67b_27.second b (review check_e7f25b64f67b_27 a b).2 :=
  verified_pair check_e7f25b64f67b_27 a b
example : tests check_e7f25b64f67b_27 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第十条（节选）　（四）不得从建筑物、构筑物内向外抛洒物品，不得在阳台外、窗外、屋顶等空间悬挂或者摆放可能危害公共安全的物品。
禁令和禁令分句分别核对
-/
def check_d4e6b0b673cf_10 : Rule :=
  ⟨⟨"（四）", .ban, "从建筑物、构筑物内向外抛洒物品"⟩, ⟨"", .ban, "在阳台外、窗外、屋顶等空间悬挂或者摆放可能危害公共安全的物品"⟩⟩
theorem rule_d4e6b0b673cf_10 (a b : Evidence) :
    verified check_d4e6b0b673cf_10.first a (review check_d4e6b0b673cf_10 a b).1 ∧
    verified check_d4e6b0b673cf_10.second b (review check_d4e6b0b673cf_10 a b).2 :=
  verified_pair check_d4e6b0b673cf_10 a b
example : tests check_d4e6b0b673cf_10 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第十五条（节选）　（三）未经消费者同意，不得收集、使用消费者个人信息；不得向消费者发送骚扰信息或者拨打骚扰电话。
禁令和禁令分句分别核对
-/
def check_d4e6b0b673cf_15 : Rule :=
  ⟨⟨"（三）未经消费者同意，", .ban, "收集、使用消费者个人信息"⟩, ⟨"", .ban, "向消费者发送骚扰信息或者拨打骚扰电话"⟩⟩
theorem rule_d4e6b0b673cf_15 (a b : Evidence) :
    verified check_d4e6b0b673cf_15.first a (review check_d4e6b0b673cf_15 a b).1 ∧
    verified check_d4e6b0b673cf_15.second b (review check_d4e6b0b673cf_15 a b).2 :=
  verified_pair check_d4e6b0b673cf_15 a b
example : tests check_d4e6b0b673cf_15 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
