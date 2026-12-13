import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第九条（节选）　街道办事处管辖的位于城镇开发边界外的村庄，由街道办事处按照本条例规定组织编制村庄规划。
按明文援引核对办理
-/
def check_b7005fb61a04_9 : Rule :=
  ⟨"街道办事处管辖的位于城镇开发边界外的村庄，由街道办事处", "按照", "本条例规定", "组织编制村庄规划", .direct⟩
theorem rule_b7005fb61a04_9 (e : Evidence) :
    review check_b7005fb61a04_9 e = success check_b7005fb61a04_9.mode ↔
    e.scope check_b7005fb61a04_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b7005fb61a04_9.authority = .yes ∧ e.version check_b7005fb61a04_9.authority = .yes ∧
    route check_b7005fb61a04_9 e = .yes ∧ e.performed check_b7005fb61a04_9.act = .yes ∧
    e.conformity check_b7005fb61a04_9.authority check_b7005fb61a04_9.act = .yes :=
  success_iff check_b7005fb61a04_9 e
example : tests check_b7005fb61a04_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十条（节选）　单位和个人有权对城市发展、建设、管理等方面提出意见和建议，有关部门应当按照规定及时予以答复。
按明文援引核对办理
-/
def check_6479b605db2b_30 : Rule :=
  ⟨"单位和个人有权对城市发展、建设、管理等方面提出意见和建议，有关部门应当", "按照", "规定", "及时予以答复", .direct⟩
theorem rule_6479b605db2b_30 (e : Evidence) :
    review check_6479b605db2b_30 e = success check_6479b605db2b_30.mode ↔
    e.scope check_6479b605db2b_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6479b605db2b_30.authority = .yes ∧ e.version check_6479b605db2b_30.authority = .yes ∧
    route check_6479b605db2b_30 e = .yes ∧ e.performed check_6479b605db2b_30.act = .yes ∧
    e.conformity check_6479b605db2b_30.authority check_6479b605db2b_30.act = .yes :=
  success_iff check_6479b605db2b_30 e
example : tests check_6479b605db2b_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第三十条（节选）　单位和个人有权对海绵城市建设管理工作提出意见和建议，有关部门应当按照规定及时予以答复。
按明文援引核对办理
-/
def check_bf81089d071e_30 : Rule :=
  ⟨"单位和个人有权对海绵城市建设管理工作提出意见和建议，有关部门应当", "按照", "规定", "及时予以答复", .direct⟩
theorem rule_bf81089d071e_30 (e : Evidence) :
    review check_bf81089d071e_30 e = success check_bf81089d071e_30.mode ↔
    e.scope check_bf81089d071e_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bf81089d071e_30.authority = .yes ∧ e.version check_bf81089d071e_30.authority = .yes ∧
    route check_bf81089d071e_30 e = .yes ∧ e.performed check_bf81089d071e_30.act = .yes ∧
    e.conformity check_bf81089d071e_30.authority check_bf81089d071e_30.act = .yes :=
  success_iff check_bf81089d071e_30 e
example : tests check_bf81089d071e_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
