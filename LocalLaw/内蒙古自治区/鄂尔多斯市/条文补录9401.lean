import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第二十八条（节选）　黄河河道管理范围内，取用水资源的组织和个人，应当按照取水许可制度和水资源有偿使用制度的规定，向水行政主管部门或者流域管理机构申请领取取水许可证。
按明文援引核对办理
-/
def check_149fc2916d13_28 : Rule :=
  ⟨"黄河河道管理范围内，取用水资源的组织和个人，应当", "按照", "取水许可制度和水资源有偿使用制度的规定", "向水行政主管部门或者流域管理机构申请领取取水许可证", .direct⟩
theorem rule_149fc2916d13_28 (e : Evidence) :
    review check_149fc2916d13_28 e = success check_149fc2916d13_28.mode ↔
    e.scope check_149fc2916d13_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_149fc2916d13_28.authority = .yes ∧ e.version check_149fc2916d13_28.authority = .yes ∧
    route check_149fc2916d13_28 e = .yes ∧ e.performed check_149fc2916d13_28.act = .yes ∧
    e.conformity check_149fc2916d13_28.authority check_149fc2916d13_28.act = .yes :=
  success_iff check_149fc2916d13_28 e
example : tests check_149fc2916d13_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
