import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十七条（节选）　年度立法计划应当明确法规草案拟提请市人民代表大会常务委员会会议审议的时间。
明确事项核对
-/
def check_90a8829823c6_17 : Rule := ⟨"年度立法计划", .specify, none, "明确", "法规草案拟提请市人民代表大会常务委员会会议审议的时间", []⟩
theorem rule_90a8829823c6_17 (e : Evidence) :
    review check_90a8829823c6_17 e = .unmet ↔ deficient check_90a8829823c6_17 e :=
  gap_iff check_90a8829823c6_17 e
example : tests check_90a8829823c6_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第九条（节选）　村庄规划基本成果应当包括村庄规划总图、近期建设项目表和村庄规划管制规则。
明确事项核对
-/
def check_410b59294965_9 : Rule := ⟨"村庄规划基本成果", .specify, none, "包括", "村庄规划总图、近期建设项目表和村庄规划管制规则", []⟩
theorem rule_410b59294965_9 (e : Evidence) :
    review check_410b59294965_9 e = .unmet ↔ deficient check_410b59294965_9 e :=
  gap_iff check_410b59294965_9 e
example : tests check_410b59294965_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
