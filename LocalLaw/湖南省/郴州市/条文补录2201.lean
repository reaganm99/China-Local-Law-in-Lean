import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第十九条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_a4f0c10d137c_19 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_a4f0c10d137c_19 (e : Evidence) :
    review check_a4f0c10d137c_19 e = .missing ↔ gap check_a4f0c10d137c_19 e :=
  gap_iff check_a4f0c10d137c_19 e
example : tests check_a4f0c10d137c_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第三十七条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_a4f0c10d137c_37 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_a4f0c10d137c_37 (e : Evidence) :
    review check_a4f0c10d137c_37 e = .missing ↔ gap check_a4f0c10d137c_37 e :=
  gap_iff check_a4f0c10d137c_37 e
example : tests check_a4f0c10d137c_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十七条（节选）　历史建筑保护责任人不具备维护和修缮能力的，经县（市、区）人民政府住房和城乡建设行政主管部门会同民政部门确认后，由县（市、区）人民政府组织维护和修缮。
组织实施主体
-/
def check_4b5aa0d8d87f_27 : Rule := ⟨"历史建筑保护责任人不具备维护和修缮能力的，经县（市、区）人民政府住房和城乡建设行政主管部门会同民政部门确认后，", "县（市、区）人民政府", .organize, "组织维护和修缮", false, false⟩
theorem rule_4b5aa0d8d87f_27 (e : Evidence) :
    review check_4b5aa0d8d87f_27 e = .missing ↔ gap check_4b5aa0d8d87f_27 e :=
  gap_iff check_4b5aa0d8d87f_27 e
example : tests check_4b5aa0d8d87f_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文节选
第二十八条（节选）　具体规定由市、县（市、区）人民政府制定并公布。
制定编制主体
-/
def check_0b8f22303edb_28 : Rule := ⟨"具体规定", "市、县（市、区）人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_0b8f22303edb_28 (e : Evidence) :
    review check_0b8f22303edb_28 e = .missing ↔ gap check_0b8f22303edb_28 e :=
  gap_iff check_0b8f22303edb_28 e
example : tests check_0b8f22303edb_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
