import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十七条（节选）　建设单位应当按照招投标、采购文件以及中标结果，与中标单位及时签定合同。监理单位应当根据有关工程设计文件、工程建设合同、监理合同，以控制工程投资、工期和质量为主要内容进行监理。
两项义务分句核对
-/
def check_de214a59729b_17 : Rule :=
  ⟨⟨"建设单位", .must, "按照招投标、采购文件以及中标结果，与中标单位及时签定合同"⟩, ⟨"监理单位", .must, "根据有关工程设计文件、工程建设合同、监理合同，以控制工程投资、工期和质量为主要内容进行监理"⟩⟩
theorem rule_de214a59729b_17 (e : Evidence) :
    review check_de214a59729b_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_de214a59729b_17.first = .yes ∧ e.happened true check_de214a59729b_17.first = desired .must) ∧
      (e.applies false check_de214a59729b_17.second = .yes ∧ e.happened false check_de214a59729b_17.second = desired .must) :=
  both_iff check_de214a59729b_17 e
example : tests check_de214a59729b_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十六条（节选）　区（市、县）人民政府应当提供与社区服务管理工作相适应的设施和设备保障，将社区服务管理机构人员经费、办公经费和公益事业经费纳入年度财政预算，并且形成逐年正常增长机制。财政部门应当深入社区调研，听取社区服务管理机构的意见和建议，了解社区各项工作的经费需要，科学、合理编制社区经费预算，及时拨付工作经费，保障社区工作正常开展。
两项义务分句核对
-/
def check_9eca3a134421_36 : Rule :=
  ⟨⟨"区（市、县）人民政府", .must, "提供与社区服务管理工作相适应的设施和设备保障，将社区服务管理机构人员经费、办公经费和公益事业经费纳入年度财政预算，并且形成逐年正常增长机制"⟩, ⟨"财政部门", .must, "深入社区调研，听取社区服务管理机构的意见和建议，了解社区各项工作的经费需要，科学、合理编制社区经费预算，及时拨付工作经费，保障社区工作正常开展"⟩⟩
theorem rule_9eca3a134421_36 (e : Evidence) :
    review check_9eca3a134421_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_9eca3a134421_36.first = .yes ∧ e.happened true check_9eca3a134421_36.first = desired .must) ∧
      (e.applies false check_9eca3a134421_36.second = .yes ∧ e.happened false check_9eca3a134421_36.second = desired .must) :=
  both_iff check_9eca3a134421_36 e
example : tests check_9eca3a134421_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
