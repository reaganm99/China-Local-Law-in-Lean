import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十四条（节选）　车站、机场、停车场、公园、广场以及专用道路等露天公共场所，其产权单位或者经营管理者应当参照前款规定进行定期清扫保洁，防止扬尘污染。
按参照援引核对办理
-/
def check_07c1cb5ad336_14 : Rule :=
  ⟨"车站、机场、停车场、公园、广场以及专用道路等露天公共场所，其产权单位或者经营管理者应当", "参照", "前款规定", "进行定期清扫保洁，防止扬尘污染", .analogous⟩
theorem rule_07c1cb5ad336_14 (e : Evidence) :
    review check_07c1cb5ad336_14 e = success check_07c1cb5ad336_14.mode ↔
    e.scope check_07c1cb5ad336_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_07c1cb5ad336_14.authority = .yes ∧ e.version check_07c1cb5ad336_14.authority = .yes ∧
    route check_07c1cb5ad336_14 e = .yes ∧ e.performed check_07c1cb5ad336_14.act = .yes ∧
    e.conformity check_07c1cb5ad336_14.authority check_07c1cb5ad336_14.act = .yes :=
  success_iff check_07c1cb5ad336_14 e
example : tests check_07c1cb5ad336_14 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第十八条（节选）　鼓励和支持开展文明单位、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动，对表现突出、成绩显著的，按照有关规定予以表彰和奖励。
按明文援引核对办理
-/
def check_abfb1bdaf2ed_18 : Rule :=
  ⟨"鼓励和支持开展文明单位、文明社区、文明村镇、文明家庭、文明行业、文明服务品牌等群众性精神文明创建活动，对表现突出、成绩显著的，", "按照", "有关规定", "予以表彰和奖励", .direct⟩
theorem rule_abfb1bdaf2ed_18 (e : Evidence) :
    review check_abfb1bdaf2ed_18 e = success check_abfb1bdaf2ed_18.mode ↔
    e.scope check_abfb1bdaf2ed_18.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_abfb1bdaf2ed_18.authority = .yes ∧ e.version check_abfb1bdaf2ed_18.authority = .yes ∧
    route check_abfb1bdaf2ed_18 e = .yes ∧ e.performed check_abfb1bdaf2ed_18.act = .yes ∧
    e.conformity check_abfb1bdaf2ed_18.authority check_abfb1bdaf2ed_18.act = .yes :=
  success_iff check_abfb1bdaf2ed_18 e
example : tests check_abfb1bdaf2ed_18 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
