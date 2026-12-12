import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第九条（节选）　市级传统村落申报认定、批准公布的条件和程序由市人民政府确定。
决定审批主体
-/
def check_6bd8705c5241_9 : Rule := ⟨"市级传统村落申报认定、批准公布的条件和程序", "市人民政府", .decide, "确定", false, false⟩
theorem rule_6bd8705c5241_9 (e : Evidence) :
    review check_6bd8705c5241_9 e = .missing ↔ gap check_6bd8705c5241_9 e :=
  gap_iff check_6bd8705c5241_9 e
example : tests check_6bd8705c5241_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十二条（节选）　公共体育设施由管理单位负责管理和维护。
办理管理主体
-/
def check_c77e3f17aa62_12 : Rule := ⟨"公共体育设施", "管理单位", .administer, "负责管理和维护", false, false⟩
theorem rule_c77e3f17aa62_12 (e : Evidence) :
    review check_c77e3f17aa62_12 e = .missing ↔ gap check_c77e3f17aa62_12 e :=
  gap_iff check_c77e3f17aa62_12 e
example : tests check_c77e3f17aa62_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第三十九条（节选）　报请批准法规的书面报告、法规文本及其说明和有关资料的准备和报送工作，由常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_c2820e8b8453_39 : Rule := ⟨"报请批准法规的书面报告、法规文本及其说明和有关资料的准备和报送工作，", "常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_c2820e8b8453_39 (e : Evidence) :
    review check_c2820e8b8453_39 e = .missing ↔ gap check_c2820e8b8453_39 e :=
  gap_iff check_c2820e8b8453_39 e
example : tests check_c2820e8b8453_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十四条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c2820e8b8453_44 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c2820e8b8453_44 (e : Evidence) :
    review check_c2820e8b8453_44 e = .missing ↔ gap check_c2820e8b8453_44 e :=
  gap_iff check_c2820e8b8453_44 e
example : tests check_c2820e8b8453_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十八条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_c2820e8b8453_48 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_c2820e8b8453_48 (e : Evidence) :
    review check_c2820e8b8453_48 e = .missing ↔ gap check_c2820e8b8453_48 e :=
  gap_iff check_c2820e8b8453_48 e
example : tests check_c2820e8b8453_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
