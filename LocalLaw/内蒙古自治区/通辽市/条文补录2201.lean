import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第七条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_a8ecf7dec67f_7 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_a8ecf7dec67f_7 (e : Evidence) :
    review check_a8ecf7dec67f_7 e = .missing ↔ gap check_a8ecf7dec67f_7 e :=
  gap_iff check_a8ecf7dec67f_7 e
example : tests check_a8ecf7dec67f_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十二条（节选）　城市公共消防用水设施由城市供水单位负责建设、维护、管理，
办理管理主体
-/
def check_4b196dc35cd1_12 : Rule := ⟨"城市公共消防用水设施", "城市供水单位", .administer, "负责建设、维护、管理", false, false⟩
theorem rule_4b196dc35cd1_12 (e : Evidence) :
    review check_4b196dc35cd1_12 e = .missing ↔ gap check_4b196dc35cd1_12 e :=
  gap_iff check_4b196dc35cd1_12 e
example : tests check_4b196dc35cd1_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十九条（节选）　计量水表的管理、更换，由城市供水单位负责；
办理管理主体
-/
def check_4b196dc35cd1_19 : Rule := ⟨"计量水表的管理、更换，", "城市供水单位", .administer, "负责", false, false⟩
theorem rule_4b196dc35cd1_19 (e : Evidence) :
    review check_4b196dc35cd1_19 e = .missing ↔ gap check_4b196dc35cd1_19 e :=
  gap_iff check_4b196dc35cd1_19 e
example : tests check_4b196dc35cd1_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十八条（节选）　居民居住区产生的生活垃圾，实行物业管理的，由物业服务企业负责运送到垃圾转运站；
办理管理主体
-/
def check_a49dbf7bc2f6_38 : Rule := ⟨"居民居住区产生的生活垃圾，实行物业管理的，", "物业服务企业", .administer, "负责运送到垃圾转运站", false, false⟩
theorem rule_a49dbf7bc2f6_38 (e : Evidence) :
    review check_a49dbf7bc2f6_38 e = .missing ↔ gap check_a49dbf7bc2f6_38 e :=
  gap_iff check_a49dbf7bc2f6_38 e
example : tests check_a49dbf7bc2f6_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十二条（节选）　具体办法由属地排水主管部门制定。
制定编制主体
-/
def check_b81ffa0b4bf9_22 : Rule := ⟨"具体办法", "属地排水主管部门", .prepare, "制定", false, false⟩
theorem rule_b81ffa0b4bf9_22 (e : Evidence) :
    review check_b81ffa0b4bf9_22 e = .missing ↔ gap check_b81ffa0b4bf9_22 e :=
  gap_iff check_b81ffa0b4bf9_22 e
example : tests check_b81ffa0b4bf9_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十七条（节选）　建设单位未依法办理移交手续的，由建设单位负责运行维护，
办理管理主体
-/
def check_b81ffa0b4bf9_27 : Rule := ⟨"建设单位未依法办理移交手续的，", "建设单位", .administer, "负责运行维护", false, false⟩
theorem rule_b81ffa0b4bf9_27 (e : Evidence) :
    review check_b81ffa0b4bf9_27 e = .missing ↔ gap check_b81ffa0b4bf9_27 e :=
  gap_iff check_b81ffa0b4bf9_27 e
example : tests check_b81ffa0b4bf9_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
