import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十条（节选）　公共消防供水设施由城市公共供水单位负责维护，
办理管理主体
-/
def check_d585e90fe0a9_10 : Rule := ⟨"公共消防供水设施", "城市公共供水单位", .administer, "负责维护", false, false⟩
theorem rule_d585e90fe0a9_10 (e : Evidence) :
    review check_d585e90fe0a9_10 e = .missing ↔ gap check_d585e90fe0a9_10 e :=
  gap_iff check_d585e90fe0a9_10 e
example : tests check_d585e90fe0a9_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第三十五条（节选）　住宅小区等二次供水设施移交城市公共供水单位后，由城市公共供水单位负责统一运行管理。
办理管理主体
-/
def check_d585e90fe0a9_35 : Rule := ⟨"住宅小区等二次供水设施移交城市公共供水单位后，", "城市公共供水单位", .administer, "负责统一运行管理", false, false⟩
theorem rule_d585e90fe0a9_35 (e : Evidence) :
    review check_d585e90fe0a9_35 e = .missing ↔ gap check_d585e90fe0a9_35 e :=
  gap_iff check_d585e90fe0a9_35 e
example : tests check_d585e90fe0a9_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第八条（节选）　已向建设单位交付建设用地的待建工地，由建设单位负责；
办理管理主体
-/
def check_9c5f62fb3172_8 : Rule := ⟨"已向建设单位交付建设用地的待建工地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_9c5f62fb3172_8 (e : Evidence) :
    review check_9c5f62fb3172_8 e = .missing ↔ gap check_9c5f62fb3172_8 e :=
  gap_iff check_9c5f62fb3172_8 e
example : tests check_9c5f62fb3172_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十条（节选）　田野文物等无使用人的不可移动文物，由县（区）人民政府承担保护和管理责任。
办理管理主体
-/
def check_fa2ed1f8c149_20 : Rule := ⟨"田野文物等无使用人的不可移动文物，", "县（区）人民政府", .administer, "承担保护和管理责任", false, false⟩
theorem rule_fa2ed1f8c149_20 (e : Evidence) :
    review check_fa2ed1f8c149_20 e = .missing ↔ gap check_fa2ed1f8c149_20 e :=
  gap_iff check_fa2ed1f8c149_20 e
example : tests check_fa2ed1f8c149_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十六条（节选）　具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_f66a9407ccef_26 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_f66a9407ccef_26 (e : Evidence) :
    review check_f66a9407ccef_26 e = .missing ↔ gap check_f66a9407ccef_26 e :=
  gap_iff check_f66a9407ccef_26 e
example : tests check_f66a9407ccef_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
