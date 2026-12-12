import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第十八条（节选）　骑楼建筑修缮、加固、翻建具体办法由市人民政府组织制定并公布。
组织实施主体
-/
def check_b690f3e35f83_18 : Rule := ⟨"骑楼建筑修缮、加固、翻建具体办法", "市人民政府", .organize, "组织制定并公布", false, false⟩
theorem rule_b690f3e35f83_18 (e : Evidence) :
    review check_b690f3e35f83_18 e = .missing ↔ gap check_b690f3e35f83_18 e :=
  gap_iff check_b690f3e35f83_18 e
example : tests check_b690f3e35f83_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十六条（节选）　历史建筑修缮、加固、修复等具体办法由市人民政府组织制定并公布。
组织实施主体
-/
def check_5233eeaf1b03_26 : Rule := ⟨"历史建筑修缮、加固、修复等具体办法", "市人民政府", .organize, "组织制定并公布", false, false⟩
theorem rule_5233eeaf1b03_26 (e : Evidence) :
    review check_5233eeaf1b03_26 e = .missing ↔ gap check_5233eeaf1b03_26 e :=
  gap_iff check_5233eeaf1b03_26 e
example : tests check_5233eeaf1b03_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第十一条（节选）　跨县（市、区）的，由市城市管理主管部门确定。
决定审批主体
-/
def check_b6387b71898a_11 : Rule := ⟨"跨县（市、区）的，", "市城市管理主管部门", .decide, "确定", false, false⟩
theorem rule_b6387b71898a_11 (e : Evidence) :
    review check_b6387b71898a_11 e = .missing ↔ gap check_b6387b71898a_11 e :=
  gap_iff check_b6387b71898a_11 e
example : tests check_b6387b71898a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第二十七条（节选）　停车泊位错时共享具体办法由市人民政府制定，
制定编制主体
-/
def check_e27151783690_27 : Rule := ⟨"停车泊位错时共享具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e27151783690_27 (e : Evidence) :
    review check_e27151783690_27 e = .missing ↔ gap check_e27151783690_27 e :=
  gap_iff check_e27151783690_27 e
example : tests check_e27151783690_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十二条（节选）　自用外剩余砂石具体处置办法由县（市、区）人民政府组织制定。
组织实施主体
-/
def check_e959b7525f4b_12 : Rule := ⟨"自用外剩余砂石具体处置办法", "县（市、区）人民政府", .organize, "组织制定", false, false⟩
theorem rule_e959b7525f4b_12 (e : Evidence) :
    review check_e959b7525f4b_12 e = .missing ↔ gap check_e959b7525f4b_12 e :=
  gap_iff check_e959b7525f4b_12 e
example : tests check_e959b7525f4b_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
