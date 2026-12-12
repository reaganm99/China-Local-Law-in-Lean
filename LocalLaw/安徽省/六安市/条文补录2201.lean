import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第四条（节选）　立法规划和立法计划由常务委员会主任会议组织实施，
组织实施主体
-/
def check_db41dffc243e_4 : Rule := ⟨"立法规划和立法计划", "常务委员会主任会议", .organize, "组织实施", false, false⟩
theorem rule_db41dffc243e_4 (e : Evidence) :
    review check_db41dffc243e_4 e = .missing ↔ gap check_db41dffc243e_4 e :=
  gap_iff check_db41dffc243e_4 e
example : tests check_db41dffc243e_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第二十六条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_db41dffc243e_26 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_db41dffc243e_26 (e : Evidence) :
    review check_db41dffc243e_26 e = .missing ↔ gap check_db41dffc243e_26 e :=
  gap_iff check_db41dffc243e_26 e
example : tests check_db41dffc243e_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十九条（节选）　未实行物业管理的，由街道办事处、乡镇人民政府负责；
办理管理主体
-/
def check_82f56865cb01_19 : Rule := ⟨"未实行物业管理的，", "街道办事处、乡镇人民政府", .administer, "负责", false, false⟩
theorem rule_82f56865cb01_19 (e : Evidence) :
    review check_82f56865cb01_19 e = .missing ↔ gap check_82f56865cb01_19 e :=
  gap_iff check_82f56865cb01_19 e
example : tests check_82f56865cb01_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十四条（节选）　首次业主大会会议的筹备经费由建设单位承担。
办理管理主体
-/
def check_f884e4c798b8_14 : Rule := ⟨"首次业主大会会议的筹备经费", "建设单位", .administer, "承担", false, false⟩
theorem rule_f884e4c798b8_14 (e : Evidence) :
    review check_f884e4c798b8_14 e = .missing ↔ gap check_f884e4c798b8_14 e :=
  gap_iff check_f884e4c798b8_14 e
example : tests check_f884e4c798b8_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第六条（节选）　使用单位不明确的，由电梯所在地街道办事处、乡镇人民政府协调确定。
组织实施主体
-/
def check_20a50979c7ae_6 : Rule := ⟨"使用单位不明确的，", "电梯所在地街道办事处、乡镇人民政府", .organize, "协调确定", false, false⟩
theorem rule_20a50979c7ae_6 (e : Evidence) :
    review check_20a50979c7ae_6 e = .missing ↔ gap check_20a50979c7ae_6 e :=
  gap_iff check_20a50979c7ae_6 e
example : tests check_20a50979c7ae_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
