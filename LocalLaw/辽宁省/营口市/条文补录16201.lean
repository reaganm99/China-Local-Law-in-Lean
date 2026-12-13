import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第六条（节选）　工商业联合会按照法律、法规和章程规定，发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，联系和服务民营经济组织，引导民营经济组织依法经营、积极履行社会责任，协助政府开展服务和指导工作，探索建立适应民营经济组织发展需要的服务载体和机制，反映民营经济组织合理诉求，依法维护民营经济组织及其经营管理者权益，提高服务民营经济水平。
分句明示机构与承办事项
-/
def check_f29c50d73e8b_6 : Rule :=
  ⟨"工商业联合会", "按照法律、法规和章程规定，发挥在促进民营经济健康发展和民营经济人士健康成长中的重要作用，加强民营经济组织经营者思想政治建设，联系和服务民营经济组织，引导民营经济组织依法经营、积极履行社会责任，协助政府开展服务和指导工作，探索建立适应民营经济组织发展需要的服务载体和机制，反映民营经济组织合理诉求，依法维护民营经济组织及其经营管理者权益，提高服务民营经济水平", .responsible⟩
theorem rule_f29c50d73e8b_6 (e : Evidence) :
    review check_f29c50d73e8b_6 e = finding check_f29c50d73e8b_6.role true ↔ e.sameCase = true ∧
    e.identity check_f29c50d73e8b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f29c50d73e8b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f29c50d73e8b_6.office check_f29c50d73e8b_6.remit = .yes :=
  seen_iff check_f29c50d73e8b_6 e
example : tests check_f29c50d73e8b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第十四条（节选）　市、县（市）区人民政府根据省人民政府确定的重点大气污染物排放总量控制指标，结合经济社会发展水平、环境质量状况、产业结构，制定本行政区域重点大气污染物削减计划，将重点大气污染物排放总量控制指标分解落实到排污单位，组织生态环境、工业和信息化、住房和城乡建设、公安、交通运输等部门按照各自职责督促工业企业和相关单位落实重点大气污染物排放总量控制指标。
分句明示机构与承办事项
-/
def check_326ad5b7b7fa_14 : Rule :=
  ⟨"市、县（市）区人民政府", "根据省人民政府确定的重点大气污染物排放总量控制指标，结合经济社会发展水平、环境质量状况、产业结构，制定本行政区域重点大气污染物削减计划，将重点大气污染物排放总量控制指标分解落实到排污单位，组织生态环境、工业和信息化、住房和城乡建设、公安、交通运输等部门按照各自职责督促工业企业和相关单位落实重点大气污染物排放总量控制指标", .responsible⟩
theorem rule_326ad5b7b7fa_14 (e : Evidence) :
    review check_326ad5b7b7fa_14 e = finding check_326ad5b7b7fa_14.role true ↔ e.sameCase = true ∧
    e.identity check_326ad5b7b7fa_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_326ad5b7b7fa_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_326ad5b7b7fa_14.office check_326ad5b7b7fa_14.remit = .yes :=
  seen_iff check_326ad5b7b7fa_14 e
example : tests check_326ad5b7b7fa_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
