import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十七条（节选）　列入市人大常委会会议议程第二次审议的地方性法规案，由法制委员会根据市人大常委会组成人员、有关委员会审议修改意见、社会各方面提出的意见建议，
决定审批主体
-/
def check_79d7e9ae22cb_47 : Rule := ⟨"列入市人大常委会会议议程第二次审议的地方性法规案，", "法制委员会根据市人大常委会组成人员、有关委员会", .decide, "审议修改意见、社会各方面提出的意见建议", false, false⟩
theorem rule_79d7e9ae22cb_47 (e : Evidence) :
    review check_79d7e9ae22cb_47 e = .missing ↔ gap check_79d7e9ae22cb_47 e :=
  gap_iff check_79d7e9ae22cb_47 e
example : tests check_79d7e9ae22cb_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十条（节选）　经协商不能达成一致的，由本级人民政府协调处理。
组织实施主体
-/
def check_41f9608dc501_10 : Rule := ⟨"经协商不能达成一致的，", "本级人民政府", .organize, "协调处理", false, false⟩
theorem rule_41f9608dc501_10 (e : Evidence) :
    review check_41f9608dc501_10 e = .missing ↔ gap check_41f9608dc501_10 e :=
  gap_iff check_41f9608dc501_10 e
example : tests check_41f9608dc501_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第二条（节选）　径流面积不足50平方千米的河流、总库容不足10万立方米的坝塘、水面面积不足1平方千米的湖泊的河湖岸线保护管理办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_619024c77c1d_2 : Rule := ⟨"径流面积不足50平方千米的河流、总库容不足10万立方米的坝塘、水面面积不足1平方千米的湖泊的河湖岸线保护管理办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_619024c77c1d_2 (e : Evidence) :
    review check_619024c77c1d_2 e = .missing ↔ gap check_619024c77c1d_2 e :=
  gap_iff check_619024c77c1d_2 e
example : tests check_619024c77c1d_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十二条（节选）　市水行政主管部门负责编制径流面积1000平方千米以上的河流、市管湖泊（水库），以及跨县级行政区域的河流、湖泊（水库）的河湖岸线保护和利用规划，其余河湖岸线保护和利用规划由县（市、区）水行政主管部门负责编制。
办理管理主体
-/
def check_619024c77c1d_12 : Rule := ⟨"市水行政主管部门负责编制径流面积1000平方千米以上的河流、市管湖泊（水库），以及跨县级行政区域的河流、湖泊（水库）的河湖岸线保护和利用规划，其余河湖岸线保护和利用规划", "县（市、区）水行政主管部门", .administer, "负责编制", false, false⟩
theorem rule_619024c77c1d_12 (e : Evidence) :
    review check_619024c77c1d_12 e = .missing ↔ gap check_619024c77c1d_12 e :=
  gap_iff check_619024c77c1d_12 e
example : tests check_619024c77c1d_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
