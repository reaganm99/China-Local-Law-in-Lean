import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第十五条（节选）　无申请主体的白酒历史文化资源，由所在地县级人民政府文化旅游主管部门向市人民政府文化旅游主管部门提出申请，按照前款规定列入名录。
按明文援引核对办理
-/
def check_bfd71880517c_15 : Rule :=
  ⟨"无申请主体的白酒历史文化资源，由所在地县级人民政府文化旅游主管部门向市人民政府文化旅游主管部门提出申请，", "按照", "前款规定", "列入名录", .direct⟩
theorem rule_bfd71880517c_15 (e : Evidence) :
    review check_bfd71880517c_15 e = success check_bfd71880517c_15.mode ↔
    e.scope check_bfd71880517c_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bfd71880517c_15.authority = .yes ∧ e.version check_bfd71880517c_15.authority = .yes ∧
    route check_bfd71880517c_15 e = .yes ∧ e.performed check_bfd71880517c_15.act = .yes ∧
    e.conformity check_bfd71880517c_15.authority check_bfd71880517c_15.act = .yes :=
  success_iff check_bfd71880517c_15 e
example : tests check_bfd71880517c_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
