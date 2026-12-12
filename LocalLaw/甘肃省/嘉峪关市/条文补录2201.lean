import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第十二条（节选）　城区防洪沟内，由市建设主管部门负责；
办理管理主体
-/
def check_67478a49b90c_12 : Rule := ⟨"城区防洪沟内，", "市建设主管部门", .administer, "负责", false, false⟩
theorem rule_67478a49b90c_12 (e : Evidence) :
    review check_67478a49b90c_12 e = .missing ↔ gap check_67478a49b90c_12 e :=
  gap_iff check_67478a49b90c_12 e
example : tests check_67478a49b90c_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十五条（节选）　前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业费，由建设单位承担。
办理管理主体
-/
def check_7aabbf2f887c_15 : Rule := ⟨"前期物业服务合同生效之日至出售房屋交付之日的当月发生的物业费，", "建设单位", .administer, "承担", false, false⟩
theorem rule_7aabbf2f887c_15 (e : Evidence) :
    review check_7aabbf2f887c_15 e = .missing ↔ gap check_7aabbf2f887c_15 e :=
  gap_iff check_7aabbf2f887c_15 e
example : tests check_7aabbf2f887c_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
