import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十五条（节选）　单位在与个人终止或者解除劳动关系时，应当为其出具终止或者解除劳动关系的证明，告知其按照规定享受失业保险待遇的权利，并将失业人员的名单自终止或者解除劳动关系之日起7日内报社会保险经办机构备案。
按明文援引核对办理
-/
def check_fe251720b6fc_35 : Rule :=
  ⟨"单位在与个人终止或者解除劳动关系时，应当为其出具终止或者解除劳动关系的证明，告知其", "按照", "规定", "享受失业保险待遇的权利，并将失业人员的名单自终止或者解除劳动关系之日起7日内报社会保险经办机构备案", .direct⟩
theorem rule_fe251720b6fc_35 (e : Evidence) :
    review check_fe251720b6fc_35 e = success check_fe251720b6fc_35.mode ↔
    e.scope check_fe251720b6fc_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fe251720b6fc_35.authority = .yes ∧ e.version check_fe251720b6fc_35.authority = .yes ∧
    route check_fe251720b6fc_35 e = .yes ∧ e.performed check_fe251720b6fc_35.act = .yes ∧
    e.conformity check_fe251720b6fc_35.authority check_fe251720b6fc_35.act = .yes :=
  success_iff check_fe251720b6fc_35 e
example : tests check_fe251720b6fc_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十二条（节选）　审计机关履行职责所必需的经费，应当按照《中华人民共和国审计法实施条例》的规定编制预算草案，在本级预算中单独列项，由本级人民政府予以保证。
按明文援引核对办理
-/
def check_b8b5bce993c6_12 : Rule :=
  ⟨"审计机关履行职责所必需的经费，应当", "按照", "《中华人民共和国审计法实施条例》的规定", "编制预算草案，在本级预算中单独列项，由本级人民政府予以保证", .direct⟩
theorem rule_b8b5bce993c6_12 (e : Evidence) :
    review check_b8b5bce993c6_12 e = success check_b8b5bce993c6_12.mode ↔
    e.scope check_b8b5bce993c6_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b8b5bce993c6_12.authority = .yes ∧ e.version check_b8b5bce993c6_12.authority = .yes ∧
    route check_b8b5bce993c6_12 e = .yes ∧ e.performed check_b8b5bce993c6_12.act = .yes ∧
    e.conformity check_b8b5bce993c6_12.authority check_b8b5bce993c6_12.act = .yes :=
  success_iff check_b8b5bce993c6_12 e
example : tests check_b8b5bce993c6_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
