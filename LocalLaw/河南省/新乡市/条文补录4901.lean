import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第九条（节选）　城市管理、住房城乡建设、交通运输、水利等部门应当对建设单位建筑垃圾源头减量目标管理情况实施监督管理。建设单位应当将建筑垃圾减量化措施费用纳入工程概算，在工程设计、施工招标文件以及相关合同文本中明确建筑垃圾源头减量目标和要求，督促设计、施工、监理单位具体落实。
两项义务分句核对
-/
def check_fc7c392e9bd1_9 : Rule :=
  ⟨⟨"城市管理、住房城乡建设、交通运输、水利等部门", .must, "对建设单位建筑垃圾源头减量目标管理情况实施监督管理"⟩, ⟨"建设单位", .must, "将建筑垃圾减量化措施费用纳入工程概算，在工程设计、施工招标文件以及相关合同文本中明确建筑垃圾源头减量目标和要求，督促设计、施工、监理单位具体落实"⟩⟩
theorem rule_fc7c392e9bd1_9 (e : Evidence) :
    review check_fc7c392e9bd1_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_fc7c392e9bd1_9.first = .yes ∧ e.happened true check_fc7c392e9bd1_9.first = desired .must) ∧
      (e.applies false check_fc7c392e9bd1_9.second = .yes ∧ e.happened false check_fc7c392e9bd1_9.second = desired .must) :=
  both_iff check_fc7c392e9bd1_9 e
example : tests check_fc7c392e9bd1_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
