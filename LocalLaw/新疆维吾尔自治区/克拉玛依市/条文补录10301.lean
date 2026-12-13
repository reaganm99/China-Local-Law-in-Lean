import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第十三条（节选）　常务委员会决定提请市人民代表大会会议审议的地方性法规案，应当在会议举行的一个月前将法规草案发给代表，常务委员会有关工作机构可以适时组织代表研读讨论，征求代表意见。
义务和选项分句分别核对
-/
def check_cfaec50ad22c_13 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会会议审议的地方性法规案，", .duty, "在会议举行的一个月前将法规草案发给代表"⟩, ⟨"常务委员会有关工作机构", .option, "适时组织代表研读讨论，征求代表意见"⟩⟩
theorem rule_cfaec50ad22c_13 (a b : Evidence) :
    verified check_cfaec50ad22c_13.first a (review check_cfaec50ad22c_13 a b).1 ∧
    verified check_cfaec50ad22c_13.second b (review check_cfaec50ad22c_13 a b).2 :=
  verified_pair check_cfaec50ad22c_13 a b
example : tests check_cfaec50ad22c_13 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
