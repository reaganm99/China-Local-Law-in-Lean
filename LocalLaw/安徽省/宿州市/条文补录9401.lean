import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第三十七条（节选）　从事畜禽规模养殖应当按照《畜禽规模养殖污染防治条例》的有关规定收集、贮存、利用或者处置养殖过程中产生的畜禽粪便，防治污染环境。
按明文援引核对办理
-/
def check_224267fe70b0_37 : Rule :=
  ⟨"从事畜禽规模养殖应当", "按照", "《畜禽规模养殖污染防治条例》的有关规定", "收集、贮存、利用或者处置养殖过程中产生的畜禽粪便，防治污染环境", .direct⟩
theorem rule_224267fe70b0_37 (e : Evidence) :
    review check_224267fe70b0_37 e = success check_224267fe70b0_37.mode ↔
    e.scope check_224267fe70b0_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_224267fe70b0_37.authority = .yes ∧ e.version check_224267fe70b0_37.authority = .yes ∧
    route check_224267fe70b0_37 e = .yes ∧ e.performed check_224267fe70b0_37.act = .yes ∧
    e.conformity check_224267fe70b0_37.authority check_224267fe70b0_37.act = .yes :=
  success_iff check_224267fe70b0_37 e
example : tests check_224267fe70b0_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第三十九条（节选）　单位和个人实施慈善公益、志愿服务、见义勇为等文明行为的信息、因实施文明行为受到表彰的信息，由有关部门按照国家有关规定纳入公共信用信息系统。
按明文援引核对办理
-/
def check_144c768c5c3d_39 : Rule :=
  ⟨"单位和个人实施慈善公益、志愿服务、见义勇为等文明行为的信息、因实施文明行为受到表彰的信息，由有关部门", "按照", "国家有关规定", "纳入公共信用信息系统", .direct⟩
theorem rule_144c768c5c3d_39 (e : Evidence) :
    review check_144c768c5c3d_39 e = success check_144c768c5c3d_39.mode ↔
    e.scope check_144c768c5c3d_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_144c768c5c3d_39.authority = .yes ∧ e.version check_144c768c5c3d_39.authority = .yes ∧
    route check_144c768c5c3d_39 e = .yes ∧ e.performed check_144c768c5c3d_39.act = .yes ∧
    e.conformity check_144c768c5c3d_39.authority check_144c768c5c3d_39.act = .yes :=
  success_iff check_144c768c5c3d_39 e
example : tests check_144c768c5c3d_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
