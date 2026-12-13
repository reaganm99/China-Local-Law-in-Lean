import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十四条（节选）　户外广告设置人应当按照有关规定发布公益性广告。
按明文援引核对办理
-/
def check_c7acdcf67786_24 : Rule :=
  ⟨"户外广告设置人应当", "按照", "有关规定", "发布公益性广告", .direct⟩
theorem rule_c7acdcf67786_24 (e : Evidence) :
    review check_c7acdcf67786_24 e = success check_c7acdcf67786_24.mode ↔
    e.scope check_c7acdcf67786_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c7acdcf67786_24.authority = .yes ∧ e.version check_c7acdcf67786_24.authority = .yes ∧
    route check_c7acdcf67786_24 e = .yes ∧ e.performed check_c7acdcf67786_24.act = .yes ∧
    e.conformity check_c7acdcf67786_24.authority check_c7acdcf67786_24.act = .yes :=
  success_iff check_c7acdcf67786_24 e
example : tests check_c7acdcf67786_24 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
