import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十五条（节选）　城镇公共供水管道及其附属设施的安全保护范围，由市、县人民政府城镇供水行政主管部门依据国家规定划定，并由供水单位设立明显保护标志。
按明文援引核对办理
-/
def check_d8df6690cc69_45 : Rule :=
  ⟨"城镇公共供水管道及其附属设施的安全保护范围，由市、县人民政府城镇供水行政主管部门", "依据", "国家规定", "划定，并由供水单位设立明显保护标志", .direct⟩
theorem rule_d8df6690cc69_45 (e : Evidence) :
    review check_d8df6690cc69_45 e = success check_d8df6690cc69_45.mode ↔
    e.scope check_d8df6690cc69_45.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d8df6690cc69_45.authority = .yes ∧ e.version check_d8df6690cc69_45.authority = .yes ∧
    route check_d8df6690cc69_45 e = .yes ∧ e.performed check_d8df6690cc69_45.act = .yes ∧
    e.conformity check_d8df6690cc69_45.authority check_d8df6690cc69_45.act = .yes :=
  success_iff check_d8df6690cc69_45 e
example : tests check_d8df6690cc69_45 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
