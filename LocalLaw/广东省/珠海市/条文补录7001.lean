import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十八条（节选）　向市人民代表大会常务委员会提出法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_4bf95396d49a_38 : Rule :=
  ⟨"向市人民代表大会常务委员会提出法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_4bf95396d49a_38 (e : Evidence) :
    (review check_4bf95396d49a_38 e = .missing ∨ review check_4bf95396d49a_38 e = .prohibited) ↔
    conflict check_4bf95396d49a_38 e := conflict_iff check_4bf95396d49a_38 e
example : tests check_4bf95396d49a_38 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十九条（节选）　行政机关、司法机关违反法律或者本条例规定，侵犯律师执业权利的，律师可以向本级人民代表大会常务委员会提出申诉和控告。
条件与规范方向核对
-/
def check_13467acd212a_29 : Rule :=
  ⟨"行政机关、司法机关违反法律或者本条例规定，侵犯律师执业权利", .condition, "律师", .option, "向本级人民代表大会常务委员会提出申诉和控告"⟩
theorem rule_13467acd212a_29 (e : Evidence) :
    (review check_13467acd212a_29 e = .missing ∨ review check_13467acd212a_29 e = .prohibited) ↔
    conflict check_13467acd212a_29 e := conflict_iff check_13467acd212a_29 e
example : tests check_13467acd212a_29 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第七条（节选）　遇恶劣天气等特殊情况需改变地点登离船舶或者改变引航计划的，应当事先向海事机构报告。
条件与规范方向核对
-/
def check_3c4dcfe661fa_7 : Rule :=
  ⟨"遇恶劣天气等特殊情况需改变地点登离船舶或者改变引航计划", .condition, "", .duty, "事先向海事机构报告"⟩
theorem rule_3c4dcfe661fa_7 (e : Evidence) :
    (review check_3c4dcfe661fa_7 e = .missing ∨ review check_3c4dcfe661fa_7 e = .prohibited) ↔
    conflict check_3c4dcfe661fa_7 e := conflict_iff check_3c4dcfe661fa_7 e
example : tests check_3c4dcfe661fa_7 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第四十四条（节选）　造成水域污染事故的，有关责任者应当排除污染危害，承担相应的污染清除费用。
条件与规范方向核对
-/
def check_0624062ffdf0_44 : Rule :=
  ⟨"造成水域污染事故", .condition, "有关责任者", .duty, "排除污染危害，承担相应的污染清除费用"⟩
theorem rule_0624062ffdf0_44 (e : Evidence) :
    (review check_0624062ffdf0_44 e = .missing ∨ review check_0624062ffdf0_44 e = .prohibited) ↔
    conflict check_0624062ffdf0_44 e := conflict_iff check_0624062ffdf0_44 e
example : tests check_0624062ffdf0_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
