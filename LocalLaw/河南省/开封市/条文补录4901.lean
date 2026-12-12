import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十三条（节选）　政务大厅、车站、商场、宾馆、餐饮等公共场所、经营场所的管理者或者经营者应当主动宣传文明礼仪，及时劝阻不文明行为。相关行业协会应当将文明行为促进工作纳入行业服务规范，制定服务标准，提升行业文明形象。
两项义务分句核对
-/
def check_5f2e532f03ce_23 : Rule :=
  ⟨⟨"政务大厅、车站、商场、宾馆、餐饮等公共场所、经营场所的管理者或者经营者", .must, "主动宣传文明礼仪，及时劝阻不文明行为"⟩, ⟨"相关行业协会", .must, "将文明行为促进工作纳入行业服务规范，制定服务标准，提升行业文明形象"⟩⟩
theorem rule_5f2e532f03ce_23 (e : Evidence) :
    review check_5f2e532f03ce_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5f2e532f03ce_23.first = .yes ∧ e.happened true check_5f2e532f03ce_23.first = desired .must) ∧
      (e.applies false check_5f2e532f03ce_23.second = .yes ∧ e.happened false check_5f2e532f03ce_23.second = desired .must) :=
  both_iff check_5f2e532f03ce_23 e
example : tests check_5f2e532f03ce_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十六条（节选）　市、县（区）水行政主管部门应当按照河湖管辖权限根据规定标准提出方案并征求有关部门意见后，报由本级人民政府划定河湖管理范围。市、县（区）水行政主管部门应当根据规定标准和堤防的重要程度、堤基土质条件等，报经本级人民政府批准，在与河湖管理范围相连地域划定堤防安全保护区。
两项义务分句核对
-/
def check_f8defeea56dd_16 : Rule :=
  ⟨⟨"市、县（区）水行政主管部门", .must, "按照河湖管辖权限根据规定标准提出方案并征求有关部门意见后，报由本级人民政府划定河湖管理范围"⟩, ⟨"市、县（区）水行政主管部门", .must, "根据规定标准和堤防的重要程度、堤基土质条件等，报经本级人民政府批准，在与河湖管理范围相连地域划定堤防安全保护区"⟩⟩
theorem rule_f8defeea56dd_16 (e : Evidence) :
    review check_f8defeea56dd_16 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f8defeea56dd_16.first = .yes ∧ e.happened true check_f8defeea56dd_16.first = desired .must) ∧
      (e.applies false check_f8defeea56dd_16.second = .yes ∧ e.happened false check_f8defeea56dd_16.second = desired .must) :=
  both_iff check_f8defeea56dd_16 e
example : tests check_f8defeea56dd_16 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
