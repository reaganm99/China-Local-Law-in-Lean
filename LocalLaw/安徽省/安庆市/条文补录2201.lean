import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第二条（节选）　市区实施城市化管理的区域由市人民政府确定并公布；
决定审批主体
-/
def check_574d7433afa3_2 : Rule := ⟨"市区实施城市化管理的区域", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_574d7433afa3_2 (e : Evidence) :
    review check_574d7433afa3_2 e = .missing ↔ gap check_574d7433afa3_2 e :=
  gap_iff check_574d7433afa3_2 e
example : tests check_574d7433afa3_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第二十八条（节选）　具体管理办法由太湖县人民政府依法制定并公布施行。
制定编制主体
-/
def check_d08131d3167d_28 : Rule := ⟨"具体管理办法", "太湖县人民政府", .prepare, "制定并公布施行", true, false⟩
theorem rule_d08131d3167d_28 (e : Evidence) :
    review check_d08131d3167d_28 e = .missing ↔ gap check_d08131d3167d_28 e :=
  gap_iff check_d08131d3167d_28 e
example : tests check_d08131d3167d_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第三十四条（节选）　进入风景区的门票，由风景区管理机构负责出售，
办理管理主体
-/
def check_d08131d3167d_34 : Rule := ⟨"进入风景区的门票，", "风景区管理机构", .administer, "负责出售", false, false⟩
theorem rule_d08131d3167d_34 (e : Evidence) :
    review check_d08131d3167d_34 e = .missing ↔ gap check_d08131d3167d_34 e :=
  gap_iff check_d08131d3167d_34 e
example : tests check_d08131d3167d_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
