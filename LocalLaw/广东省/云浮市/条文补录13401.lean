import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第三十条（节选）　市、县（市、区）人民政府和工业园区管理机构应当加强与对口帮扶协作地区等的跨区域合作，按照优势互补、责任共担、利益共享的原则，采取合作共建、委托管理等形式，通过建设跨区域合作园区、双向“飞地经济”或者产业合作联盟等途径，在产业合作、园区建设、招商引资、园区配套服务和营商环境共建等方面加大合作建设力度，促进双方在产业、资金、土地、技术、人才等方面实现资源优势互补和优化配置，推动双方产业融合、协同发展。
机构身份与应办事项记录
-/
def check_116f64bd05ae_30 : Rule :=
  ⟨"市、县（市、区）人民政府和工业园区管理机构", "加强与对口帮扶协作地区等的跨区域合作，按照优势互补、责任共担、利益共享的原则，采取合作共建、委托管理等形式，通过建设跨区域合作园区、双向“飞地经济”或者产业合作联盟等途径，在产业合作、园区建设、招商引资、园区配套服务和营商环境共建等方面加大合作建设力度，促进双方在产业、资金、土地、技术、人才等方面实现资源优势互补和优化配置，推动双方产业融合、协同发展", .duty⟩
theorem rule_116f64bd05ae_30 (e : Evidence) :
    review check_116f64bd05ae_30 e = finding check_116f64bd05ae_30.role true ↔ e.sameCase = true ∧
    e.identity check_116f64bd05ae_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_116f64bd05ae_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_116f64bd05ae_30.office check_116f64bd05ae_30.remit = .yes :=
  seen_iff check_116f64bd05ae_30 e
example : tests check_116f64bd05ae_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
