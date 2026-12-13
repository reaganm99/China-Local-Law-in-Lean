import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十二条（节选）　鼓励和支持开展文明单位、文明村镇、文明社区、文明校园、文明家庭等群众性精神文明创建活动，对表现突出、成效显著的按照有关规定予以表扬奖励。
按明文援引核对办理
-/
def check_cc49fe915bac_32 : Rule :=
  ⟨"鼓励和支持开展文明单位、文明村镇、文明社区、文明校园、文明家庭等群众性精神文明创建活动，对表现突出、成效显著的", "按照", "有关规定", "予以表扬奖励", .direct⟩
theorem rule_cc49fe915bac_32 (e : Evidence) :
    review check_cc49fe915bac_32 e = success check_cc49fe915bac_32.mode ↔
    e.scope check_cc49fe915bac_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cc49fe915bac_32.authority = .yes ∧ e.version check_cc49fe915bac_32.authority = .yes ∧
    route check_cc49fe915bac_32 e = .yes ∧ e.performed check_cc49fe915bac_32.act = .yes ∧
    e.conformity check_cc49fe915bac_32.authority check_cc49fe915bac_32.act = .yes :=
  success_iff check_cc49fe915bac_32 e
example : tests check_cc49fe915bac_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十二条（节选）　文物销售单位和文物拍卖企业应当取得省人民政府文物行政部门颁发的文物销售许可证和文物拍卖许可证，依法开展经营活动，其销售、拍卖记录按照规定向省人民政府文物行政部门备案。
按明文援引核对办理
-/
def check_7ab21dc29727_22 : Rule :=
  ⟨"文物销售单位和文物拍卖企业应当取得省人民政府文物行政部门颁发的文物销售许可证和文物拍卖许可证，依法开展经营活动，其销售、拍卖记录", "按照", "规定", "向省人民政府文物行政部门备案", .direct⟩
theorem rule_7ab21dc29727_22 (e : Evidence) :
    review check_7ab21dc29727_22 e = success check_7ab21dc29727_22.mode ↔
    e.scope check_7ab21dc29727_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ab21dc29727_22.authority = .yes ∧ e.version check_7ab21dc29727_22.authority = .yes ∧
    route check_7ab21dc29727_22 e = .yes ∧ e.performed check_7ab21dc29727_22.act = .yes ∧
    e.conformity check_7ab21dc29727_22.authority check_7ab21dc29727_22.act = .yes :=
  success_iff check_7ab21dc29727_22 e
example : tests check_7ab21dc29727_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
