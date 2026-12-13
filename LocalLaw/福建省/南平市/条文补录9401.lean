import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第三十七条（节选）　南平市辖区范围外选认选派到南平市提供科技服务和开展创新创业工作的科技特派员，其职称评审、岗位聘任、工资待遇等涉及人事管理的事项，依照派出单位所在地的有关规定执行。
按明文援引核对办理
-/
def check_1337f75b0e61_37 : Rule :=
  ⟨"南平市辖区范围外选认选派到南平市提供科技服务和开展创新创业工作的科技特派员，其职称评审、岗位聘任、工资待遇等涉及人事管理的事项，", "依照", "派出单位所在地的有关规定", "执行", .direct⟩
theorem rule_1337f75b0e61_37 (e : Evidence) :
    review check_1337f75b0e61_37 e = success check_1337f75b0e61_37.mode ↔
    e.scope check_1337f75b0e61_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1337f75b0e61_37.authority = .yes ∧ e.version check_1337f75b0e61_37.authority = .yes ∧
    route check_1337f75b0e61_37 e = .yes ∧ e.performed check_1337f75b0e61_37.act = .yes ∧
    e.conformity check_1337f75b0e61_37.authority check_1337f75b0e61_37.act = .yes :=
  success_iff check_1337f75b0e61_37 e
example : tests check_1337f75b0e61_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十六条（节选）　市、县级人民政府应当加强饮用水水源保护区及相关流域、区域的生态环境建设，做好水土保持和水源涵养工作，依照规定将饮用水水源保护区内的森林、林木和林地优先纳入生态公益林建设与保护规划范围。
按明文援引核对办理
-/
def check_a11bec652210_16 : Rule :=
  ⟨"市、县级人民政府应当加强饮用水水源保护区及相关流域、区域的生态环境建设，做好水土保持和水源涵养工作，", "依照", "规定", "将饮用水水源保护区内的森林、林木和林地优先纳入生态公益林建设与保护规划范围", .direct⟩
theorem rule_a11bec652210_16 (e : Evidence) :
    review check_a11bec652210_16 e = success check_a11bec652210_16.mode ↔
    e.scope check_a11bec652210_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a11bec652210_16.authority = .yes ∧ e.version check_a11bec652210_16.authority = .yes ∧
    route check_a11bec652210_16 e = .yes ∧ e.performed check_a11bec652210_16.act = .yes ∧
    e.conformity check_a11bec652210_16.authority check_a11bec652210_16.act = .yes :=
  success_iff check_a11bec652210_16 e
example : tests check_a11bec652210_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
