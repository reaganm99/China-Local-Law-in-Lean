import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十七条（节选）　县道养护由县（市、区）人民政府交通运输主管部门负责。
办理管理主体
-/
def check_3fee6be7c462_27 : Rule := ⟨"县道养护", "县（市、区）人民政府交通运输主管部门", .administer, "负责", false, false⟩
theorem rule_3fee6be7c462_27 (e : Evidence) :
    review check_3fee6be7c462_27 e = .missing ↔ gap check_3fee6be7c462_27 e :=
  gap_iff check_3fee6be7c462_27 e
example : tests check_3fee6be7c462_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第二十条（节选）　属于集体所有的，由本集体经济组织负责；
办理管理主体
-/
def check_ed712c418b8c_20 : Rule := ⟨"属于集体所有的，", "本集体经济组织", .administer, "负责", false, false⟩
theorem rule_ed712c418b8c_20 (e : Evidence) :
    review check_ed712c418b8c_20 e = .missing ↔ gap check_ed712c418b8c_20 e :=
  gap_iff check_ed712c418b8c_20 e
example : tests check_ed712c418b8c_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十四条（节选）　市容和环境卫生责任区的具体范围和责任要求，由市容和环境卫生行政主管部门确定，
决定审批主体
-/
def check_7b42560fa6aa_14 : Rule := ⟨"市容和环境卫生责任区的具体范围和责任要求，", "市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_7b42560fa6aa_14 (e : Evidence) :
    review check_7b42560fa6aa_14 e = .missing ↔ gap check_7b42560fa6aa_14 e :=
  gap_iff check_7b42560fa6aa_14 e
example : tests check_7b42560fa6aa_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
