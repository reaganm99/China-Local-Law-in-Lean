import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十二条（节选）　法规解释草案由市人民代表大会常务委员会法制工作机构拟订，
制定编制主体
-/
def check_2655412843ea_62 : Rule := ⟨"法规解释草案", "市人民代表大会常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_2655412843ea_62 (e : Evidence) :
    review check_2655412843ea_62 e = .missing ↔ gap check_2655412843ea_62 e :=
  gap_iff check_2655412843ea_62 e
example : tests check_2655412843ea_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十六条（节选）　本规则由市人民代表大会常务委员会负责解释。
办理管理主体
-/
def check_2655412843ea_86 : Rule := ⟨"本规则", "市人民代表大会常务委员会", .administer, "负责解释", false, false⟩
theorem rule_2655412843ea_86 (e : Evidence) :
    review check_2655412843ea_86 e = .missing ↔ gap check_2655412843ea_86 e :=
  gap_iff check_2655412843ea_86 e
example : tests check_2655412843ea_86 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二十条（节选）　附属绿地由建设单位负责建设，
办理管理主体
-/
def check_4ab6886f219c_20 : Rule := ⟨"附属绿地", "建设单位", .administer, "负责建设", false, false⟩
theorem rule_4ab6886f219c_20 (e : Evidence) :
    review check_4ab6886f219c_20 e = .missing ↔ gap check_4ab6886f219c_20 e :=
  gap_iff check_4ab6886f219c_20 e
example : tests check_4ab6886f219c_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
