import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十八条（节选）　新区开发、旧城改造以及建设项目需要配建中小学校、幼儿园的，政府除自行组织建设外，可以委托建设单位根据中小学校、幼儿园规划及有关规定予以配建。
按明文援引核对办理
-/
def check_190ef75e96d2_28 : Rule :=
  ⟨"新区开发、旧城改造以及建设项目需要配建中小学校、幼儿园的，政府除自行组织建设外，可以委托建设单位", "根据", "中小学校、幼儿园规划及有关规定", "予以配建", .direct⟩
theorem rule_190ef75e96d2_28 (e : Evidence) :
    review check_190ef75e96d2_28 e = success check_190ef75e96d2_28.mode ↔
    e.scope check_190ef75e96d2_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_190ef75e96d2_28.authority = .yes ∧ e.version check_190ef75e96d2_28.authority = .yes ∧
    route check_190ef75e96d2_28 e = .yes ∧ e.performed check_190ef75e96d2_28.act = .yes ∧
    e.conformity check_190ef75e96d2_28.authority check_190ef75e96d2_28.act = .yes :=
  success_iff check_190ef75e96d2_28 e
example : tests check_190ef75e96d2_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
