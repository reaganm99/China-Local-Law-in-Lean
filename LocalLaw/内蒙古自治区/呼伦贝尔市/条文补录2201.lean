import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第七条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_84393de6381b_7 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_84393de6381b_7 (e : Evidence) :
    review check_84393de6381b_7 e = .missing ↔ gap check_84393de6381b_7 e :=
  gap_iff check_84393de6381b_7 e
example : tests check_84393de6381b_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第十条（节选）　住宅小区未实行物业服务的物业管理区域，由乡镇人民政府、街道办事处负责；
办理管理主体
-/
def check_9b3e344dd748_10 : Rule := ⟨"住宅小区未实行物业服务的物业管理区域，", "乡镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_9b3e344dd748_10 (e : Evidence) :
    review check_9b3e344dd748_10 e = .missing ↔ gap check_9b3e344dd748_10 e :=
  gap_iff check_9b3e344dd748_10 e
example : tests check_9b3e344dd748_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第十一条（节选）　集中式饮用水水源保护区的划定，由市、旗（市、区）人民政府提出划定方案，
制定编制主体
-/
def check_0e6a442b04a8_11 : Rule := ⟨"集中式饮用水水源保护区的划定，", "市、旗（市、区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_0e6a442b04a8_11 (e : Evidence) :
    review check_0e6a442b04a8_11 e = .missing ↔ gap check_0e6a442b04a8_11 e :=
  gap_iff check_0e6a442b04a8_11 e
example : tests check_0e6a442b04a8_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
