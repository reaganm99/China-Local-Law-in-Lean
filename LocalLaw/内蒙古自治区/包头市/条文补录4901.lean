import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第十五条（节选）　市、旗县区人民政府及其发展改革、交通运输等部门应当提升物流枢纽功能，优化综合立体交通布局，推进铁路、公路、航空等交通基础设施建设，提升基础设施联通水平，畅通物流运输网络，建设安全便捷、绿色低碳的综合交通体系。市、旗县区人民政府交通运输主管部门应当会同有关部门创新多式联运合作机制，优化运营线路，完善信息平台，降低交通物流成本。
两项义务分句核对
-/
def check_bdab6769688f_15 : Rule :=
  ⟨⟨"市、旗县区人民政府及其发展改革、交通运输等部门", .must, "提升物流枢纽功能，优化综合立体交通布局，推进铁路、公路、航空等交通基础设施建设，提升基础设施联通水平，畅通物流运输网络，建设安全便捷、绿色低碳的综合交通体系"⟩, ⟨"市、旗县区人民政府交通运输主管部门", .must, "会同有关部门创新多式联运合作机制，优化运营线路，完善信息平台，降低交通物流成本"⟩⟩
theorem rule_bdab6769688f_15 (e : Evidence) :
    review check_bdab6769688f_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_bdab6769688f_15.first = .yes ∧ e.happened true check_bdab6769688f_15.first = desired .must) ∧
      (e.applies false check_bdab6769688f_15.second = .yes ∧ e.happened false check_bdab6769688f_15.second = desired .must) :=
  both_iff check_bdab6769688f_15 e
example : tests check_bdab6769688f_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
