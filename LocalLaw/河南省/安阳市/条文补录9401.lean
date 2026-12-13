import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第十一条（节选）　市人民政府水行政主管部门应当会同生态环境主管部门依照前款规定，划定南海泉域水资源保护区具体范围，报市人民政府批准，并向社会公布。
按明文援引核对办理
-/
def check_fb2c2dd231f7_11 : Rule :=
  ⟨"市人民政府水行政主管部门应当会同生态环境主管部门", "依照", "前款规定", "划定南海泉域水资源保护区具体范围，报市人民政府批准，并向社会公布", .direct⟩
theorem rule_fb2c2dd231f7_11 (e : Evidence) :
    review check_fb2c2dd231f7_11 e = success check_fb2c2dd231f7_11.mode ↔
    e.scope check_fb2c2dd231f7_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fb2c2dd231f7_11.authority = .yes ∧ e.version check_fb2c2dd231f7_11.authority = .yes ∧
    route check_fb2c2dd231f7_11 e = .yes ∧ e.performed check_fb2c2dd231f7_11.act = .yes ∧
    e.conformity check_fb2c2dd231f7_11.authority check_fb2c2dd231f7_11.act = .yes :=
  success_iff check_fb2c2dd231f7_11 e
example : tests check_fb2c2dd231f7_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
