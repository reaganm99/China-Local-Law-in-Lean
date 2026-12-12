import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十二条（节选）　提案人不能按照年度立法计划确定的时间提出法规案的，应当作出书面说明，
文书及材料核对
-/
def check_d463517bf8b4_42 : Rule := ⟨"提案人不能按照年度立法计划确定的时间提出法规案的，", .submit, none, "作出", "书面说明", []⟩
theorem rule_d463517bf8b4_42 (e : Evidence) :
    review check_d463517bf8b4_42 e = .unmet ↔ deficient check_d463517bf8b4_42 e :=
  gap_iff check_d463517bf8b4_42 e
example : tests check_d463517bf8b4_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十四条（节选）　有关的专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_d463517bf8b4_44 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_d463517bf8b4_44 (e : Evidence) :
    review check_d463517bf8b4_44 e = .unmet ↔ deficient check_d463517bf8b4_44 e :=
  gap_iff check_d463517bf8b4_44 e
example : tests check_d463517bf8b4_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十二条（节选）　城市景观风貌保护专项规划确定的江河景观风貌保护范围应当明确规划建设管控要求，
明确事项核对
-/
def check_cff42ec3936d_32 : Rule := ⟨"城市景观风貌保护专项规划确定的江河景观风貌保护范围", .specify, none, "明确", "规划建设管控要求", []⟩
theorem rule_cff42ec3936d_32 (e : Evidence) :
    review check_cff42ec3936d_32 e = .unmet ↔ deficient check_cff42ec3936d_32 e :=
  gap_iff check_cff42ec3936d_32 e
example : tests check_cff42ec3936d_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十一条（节选）　被委托人应当提供委托人和本人身份证明材料、委托人签署的授权委托书、委托人不动产产权证明的复印件，
文书及材料核对
-/
def check_9f4dbcbcf9e2_11 : Rule := ⟨"被委托人", .submit, none, "提供", "委托人和本人身份证明材料、委托人签署的授权委托书、委托人不动产产权证明的复印件", []⟩
theorem rule_9f4dbcbcf9e2_11 (e : Evidence) :
    review check_9f4dbcbcf9e2_11 e = .unmet ↔ deficient check_9f4dbcbcf9e2_11 e :=
  gap_iff check_9f4dbcbcf9e2_11 e
example : tests check_9f4dbcbcf9e2_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
