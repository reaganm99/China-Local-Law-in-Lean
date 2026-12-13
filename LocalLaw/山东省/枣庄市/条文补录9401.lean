import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十三条（节选）　倡导鼓励单位和个人积极参与和开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动，对表现突出、成效显著的按照有关规定予以褒扬激励。
按明文援引核对办理
-/
def check_47f0f1481999_23 : Rule :=
  ⟨"倡导鼓励单位和个人积极参与和开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性精神文明创建活动，对表现突出、成效显著的", "按照", "有关规定", "予以褒扬激励", .direct⟩
theorem rule_47f0f1481999_23 (e : Evidence) :
    review check_47f0f1481999_23 e = success check_47f0f1481999_23.mode ↔
    e.scope check_47f0f1481999_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_47f0f1481999_23.authority = .yes ∧ e.version check_47f0f1481999_23.authority = .yes ∧
    route check_47f0f1481999_23 e = .yes ∧ e.performed check_47f0f1481999_23.act = .yes ∧
    e.conformity check_47f0f1481999_23.authority check_47f0f1481999_23.act = .yes :=
  success_iff check_47f0f1481999_23 e
example : tests check_47f0f1481999_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第三十三条（节选）　电梯安全评估单位应当按照规定开展安全评估活动，对评估结论的真实性、公正性负责，并将评估结论报电梯所在地特种设备安全监督管理部门。
按明文援引核对办理
-/
def check_89b9dfa76827_33 : Rule :=
  ⟨"电梯安全评估单位应当", "按照", "规定", "开展安全评估活动，对评估结论的真实性、公正性负责，并将评估结论报电梯所在地特种设备安全监督管理部门", .direct⟩
theorem rule_89b9dfa76827_33 (e : Evidence) :
    review check_89b9dfa76827_33 e = success check_89b9dfa76827_33.mode ↔
    e.scope check_89b9dfa76827_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_89b9dfa76827_33.authority = .yes ∧ e.version check_89b9dfa76827_33.authority = .yes ∧
    route check_89b9dfa76827_33 e = .yes ∧ e.performed check_89b9dfa76827_33.act = .yes ∧
    e.conformity check_89b9dfa76827_33.authority check_89b9dfa76827_33.act = .yes :=
  success_iff check_89b9dfa76827_33 e
example : tests check_89b9dfa76827_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
