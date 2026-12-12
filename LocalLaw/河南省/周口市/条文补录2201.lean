import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第六条（节选）　非政府投资建设的公园，由建设单位负责，
办理管理主体
-/
def check_e469d20e0ef2_6 : Rule := ⟨"非政府投资建设的公园，", "建设单位", .administer, "负责", false, false⟩
theorem rule_e469d20e0ef2_6 (e : Evidence) :
    review check_e469d20e0ef2_6 e = .missing ↔ gap check_e469d20e0ef2_6 e :=
  gap_iff check_e469d20e0ef2_6 e
example : tests check_e469d20e0ef2_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十一条（节选）　实行物业管理的住宅区，由物业服务企业负责；
办理管理主体
-/
def check_36b59f62c8a6_11 : Rule := ⟨"实行物业管理的住宅区，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_36b59f62c8a6_11 (e : Evidence) :
    review check_36b59f62c8a6_11 e = .missing ↔ gap check_36b59f62c8a6_11 e :=
  gap_iff check_36b59f62c8a6_11 e
example : tests check_36b59f62c8a6_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十七条（节选）　具体办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_36b59f62c8a6_37 : Rule := ⟨"具体办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_36b59f62c8a6_37 (e : Evidence) :
    review check_36b59f62c8a6_37 e = .missing ↔ gap check_36b59f62c8a6_37 e :=
  gap_iff check_36b59f62c8a6_37 e
example : tests check_36b59f62c8a6_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第四十二条（节选）　在城市道路范围内从事道路维修、给排水工程、园林植物修剪、供电线路维护等产生的废弃物，由作业单位负责清理干净、恢复原状。
办理管理主体
-/
def check_36b59f62c8a6_42 : Rule := ⟨"在城市道路范围内从事道路维修、给排水工程、园林植物修剪、供电线路维护等产生的废弃物，", "作业单位", .administer, "负责清理干净、恢复原状", false, false⟩
theorem rule_36b59f62c8a6_42 (e : Evidence) :
    review check_36b59f62c8a6_42 e = .missing ↔ gap check_36b59f62c8a6_42 e :=
  gap_iff check_36b59f62c8a6_42 e
example : tests check_36b59f62c8a6_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第四十一条（节选）　办理犬只登记的具体办法由市人民政府制定。
制定编制主体
-/
def check_eb4b1286092b_41 : Rule := ⟨"办理犬只登记的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_eb4b1286092b_41 (e : Evidence) :
    review check_eb4b1286092b_41 e = .missing ↔ gap check_eb4b1286092b_41 e :=
  gap_iff check_eb4b1286092b_41 e
example : tests check_eb4b1286092b_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
