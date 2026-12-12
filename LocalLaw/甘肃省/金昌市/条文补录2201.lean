import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十四条（节选）　交付使用前的环境卫生工作，由建设单位负责。
办理管理主体
-/
def check_70b5883bd33c_34 : Rule := ⟨"交付使用前的环境卫生工作，", "建设单位", .administer, "负责", false, false⟩
theorem rule_70b5883bd33c_34 (e : Evidence) :
    review check_70b5883bd33c_34 e = .missing ↔ gap check_70b5883bd33c_34 e :=
  gap_iff check_70b5883bd33c_34 e
example : tests check_70b5883bd33c_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第二十七条（节选）　需要迁移、改建、连接排（中）水、防洪设施的，须经市政公用设施行政主管部门批准，迁移、改建费用由建设单位承担。
办理管理主体
-/
def check_cf855e6c3864_27 : Rule := ⟨"需要迁移、改建、连接排（中）水、防洪设施的，须经市政公用设施行政主管部门批准，迁移、改建费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_cf855e6c3864_27 (e : Evidence) :
    review check_cf855e6c3864_27 e = .missing ↔ gap check_cf855e6c3864_27 e :=
  gap_iff check_cf855e6c3864_27 e
example : tests check_cf855e6c3864_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
