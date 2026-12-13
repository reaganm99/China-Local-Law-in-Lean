import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十二条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，除特殊情况外，常务委员会办公室应当在会议举行的一个月前将法规案发给代表，并可以适时组织代表研读讨论，征求代表意见。
义务和选项分句分别核对
-/
def check_d1e809aaf680_32 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会会议审议的法规案，除特殊情况外，常务委员会办公室", .duty, "在会议举行的一个月前将法规案发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表意见"⟩⟩
theorem rule_d1e809aaf680_32 (a b : Evidence) :
    verified check_d1e809aaf680_32.first a (review check_d1e809aaf680_32 a b).1 ∧
    verified check_d1e809aaf680_32.second b (review check_d1e809aaf680_32 a b).2 :=
  verified_pair check_d1e809aaf680_32 a b
example : tests check_d1e809aaf680_32 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第六十八条（节选）　有关专门委员会和常务委员会工作机构可以对报送备案的规章及规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_d1e809aaf680_68 : Rule :=
  ⟨⟨"有关专门委员会和常务委员会工作机构", .option, "对报送备案的规章及规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_d1e809aaf680_68 (a b : Evidence) :
    verified check_d1e809aaf680_68.first a (review check_d1e809aaf680_68 a b).1 ∧
    verified check_d1e809aaf680_68.second b (review check_d1e809aaf680_68 a b).2 :=
  verified_pair check_d1e809aaf680_68 a b
example : tests check_d1e809aaf680_68 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
