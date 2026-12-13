import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十四条（节选）　市人民政府依法设立的天使投资基金、风险投资基金和产业投资基金，按照规定为种子期、初创期、成长期、成熟期的企业和项目提供支持。
按明文援引核对办理
-/
def check_8ab36ce845a7_14 : Rule :=
  ⟨"市人民政府依法设立的天使投资基金、风险投资基金和产业投资基金，", "按照", "规定", "为种子期、初创期、成长期、成熟期的企业和项目提供支持", .direct⟩
theorem rule_8ab36ce845a7_14 (e : Evidence) :
    review check_8ab36ce845a7_14 e = success check_8ab36ce845a7_14.mode ↔
    e.scope check_8ab36ce845a7_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8ab36ce845a7_14.authority = .yes ∧ e.version check_8ab36ce845a7_14.authority = .yes ∧
    route check_8ab36ce845a7_14 e = .yes ∧ e.performed check_8ab36ce845a7_14.act = .yes ∧
    e.conformity check_8ab36ce845a7_14.authority check_8ab36ce845a7_14.act = .yes :=
  success_iff check_8ab36ce845a7_14 e
example : tests check_8ab36ce845a7_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十三条（节选）　在江河、湖泊新设、改设或者扩大排污口，应当按照国家有关规定报经有管辖权的生态环境主管部门或者长江流域生态环境监督管理机构同意。
按明文援引核对办理
-/
def check_f9994dfa1545_13 : Rule :=
  ⟨"在江河、湖泊新设、改设或者扩大排污口，应当", "按照", "国家有关规定", "报经有管辖权的生态环境主管部门或者长江流域生态环境监督管理机构同意", .direct⟩
theorem rule_f9994dfa1545_13 (e : Evidence) :
    review check_f9994dfa1545_13 e = success check_f9994dfa1545_13.mode ↔
    e.scope check_f9994dfa1545_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f9994dfa1545_13.authority = .yes ∧ e.version check_f9994dfa1545_13.authority = .yes ∧
    route check_f9994dfa1545_13 e = .yes ∧ e.performed check_f9994dfa1545_13.act = .yes ∧
    e.conformity check_f9994dfa1545_13.authority check_f9994dfa1545_13.act = .yes :=
  success_iff check_f9994dfa1545_13 e
example : tests check_f9994dfa1545_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
