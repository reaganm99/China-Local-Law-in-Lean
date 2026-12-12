import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第八条（节选）　未委托物业服务企业管理的住宅区，由街道办事处负责组织专人履行门前三包责任。
办理管理主体
-/
def check_8a5e562fd23f_8 : Rule := ⟨"未委托物业服务企业管理的住宅区，", "街道办事处", .administer, "负责组织专人履行门前三包责任", false, false⟩
theorem rule_8a5e562fd23f_8 (e : Evidence) :
    review check_8a5e562fd23f_8 e = .missing ↔ gap check_8a5e562fd23f_8 e :=
  gap_iff check_8a5e562fd23f_8 e
example : tests check_8a5e562fd23f_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
