import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十条（节选）　地方性法规解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_6afa2c987780_80 : Rule := ⟨"地方性法规解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_6afa2c987780_80 (e : Evidence) :
    review check_6afa2c987780_80 e = .missing ↔ gap check_6afa2c987780_80 e :=
  gap_iff check_6afa2c987780_80 e
example : tests check_6afa2c987780_80 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第九十条（节选）　地方性法规编撰工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_6afa2c987780_90 : Rule := ⟨"地方性法规编撰工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_6afa2c987780_90 (e : Evidence) :
    review check_6afa2c987780_90 e = .missing ↔ gap check_6afa2c987780_90 e :=
  gap_iff check_6afa2c987780_90 e
example : tests check_6afa2c987780_90 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第八条（节选）　责任区跨行政区域责任不明确的，由共同的上一级市容环境主管部门确定。
决定审批主体
-/
def check_210b5451dcb0_8 : Rule := ⟨"责任区跨行政区域责任不明确的，", "共同的上一级市容环境主管部门", .decide, "确定", false, false⟩
theorem rule_210b5451dcb0_8 (e : Evidence) :
    review check_210b5451dcb0_8 e = .missing ↔ gap check_210b5451dcb0_8 e :=
  gap_iff check_210b5451dcb0_8 e
example : tests check_210b5451dcb0_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第九条（节选）　具体补助办法由县（市、区）人民政府制定。
制定编制主体
-/
def check_eb61a839c594_9 : Rule := ⟨"具体补助办法", "县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_eb61a839c594_9 (e : Evidence) :
    review check_eb61a839c594_9 e = .missing ↔ gap check_eb61a839c594_9 e :=
  gap_iff check_eb61a839c594_9 e
example : tests check_eb61a839c594_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第二条（节选）　具体区域的确定和调整，由县级以上人民政府决定并向社会公布。
决定审批主体
-/
def check_da97ba154304_2 : Rule := ⟨"具体区域的确定和调整，", "县级以上人民政府", .decide, "决定并向社会公布", false, false⟩
theorem rule_da97ba154304_2 (e : Evidence) :
    review check_da97ba154304_2 e = .missing ↔ gap check_da97ba154304_2 e :=
  gap_iff check_da97ba154304_2 e
example : tests check_da97ba154304_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
