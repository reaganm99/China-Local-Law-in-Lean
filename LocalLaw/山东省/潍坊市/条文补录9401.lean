import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十一条（节选）　经依法确定为自然保护区、水产种质资源保护区、海洋特别保护区、饮用水水源保护区、湿地公园的，依照有关法律、法规的规定进行保护和管理。
按明文援引核对办理
-/
def check_52b38420a9d9_21 : Rule :=
  ⟨"经依法确定为自然保护区、水产种质资源保护区、海洋特别保护区、饮用水水源保护区、湿地公园的，", "依照", "有关法律、法规的规定", "进行保护和管理", .direct⟩
theorem rule_52b38420a9d9_21 (e : Evidence) :
    review check_52b38420a9d9_21 e = success check_52b38420a9d9_21.mode ↔
    e.scope check_52b38420a9d9_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_52b38420a9d9_21.authority = .yes ∧ e.version check_52b38420a9d9_21.authority = .yes ∧
    route check_52b38420a9d9_21 e = .yes ∧ e.performed check_52b38420a9d9_21.act = .yes ∧
    e.conformity check_52b38420a9d9_21.authority check_52b38420a9d9_21.act = .yes :=
  success_iff check_52b38420a9d9_21 e
example : tests check_52b38420a9d9_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十一条（节选）　因重大公共利益需要进行建设活动，必须异地保护的，应当按照有关法律、法规规定执行。
按明文援引核对办理
-/
def check_0aed0c475d80_21 : Rule :=
  ⟨"因重大公共利益需要进行建设活动，必须异地保护的，应当", "按照", "有关法律、法规规定", "执行", .direct⟩
theorem rule_0aed0c475d80_21 (e : Evidence) :
    review check_0aed0c475d80_21 e = success check_0aed0c475d80_21.mode ↔
    e.scope check_0aed0c475d80_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0aed0c475d80_21.authority = .yes ∧ e.version check_0aed0c475d80_21.authority = .yes ∧
    route check_0aed0c475d80_21 e = .yes ∧ e.performed check_0aed0c475d80_21.act = .yes ∧
    e.conformity check_0aed0c475d80_21.authority check_0aed0c475d80_21.act = .yes :=
  success_iff check_0aed0c475d80_21 e
example : tests check_0aed0c475d80_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
