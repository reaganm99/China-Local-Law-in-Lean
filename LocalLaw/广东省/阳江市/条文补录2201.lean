import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二条（节选）　公园绿地实行名录管理，名录由市人民政府城市绿化主管部门制定，
制定编制主体
-/
def check_556298360920_2 : Rule := ⟨"公园绿地实行名录管理，名录", "市人民政府城市绿化主管部门", .prepare, "制定", false, false⟩
theorem rule_556298360920_2 (e : Evidence) :
    review check_556298360920_2 e = .missing ↔ gap check_556298360920_2 e :=
  gap_iff check_556298360920_2 e
example : tests check_556298360920_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十五条（节选）　立法规划和立法计划需要调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_39c4f781ddd1_15 : Rule := ⟨"立法规划和立法计划需要调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_39c4f781ddd1_15 (e : Evidence) :
    review check_39c4f781ddd1_15 e = .missing ↔ gap check_39c4f781ddd1_15 e :=
  gap_iff check_39c4f781ddd1_15 e
example : tests check_39c4f781ddd1_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第十八条（节选）　未能及时移交的，扬尘污染防治工作由建设单位负责实施。
办理管理主体
-/
def check_d72094e7abe1_18 : Rule := ⟨"未能及时移交的，扬尘污染防治工作", "建设单位", .administer, "负责实施", false, false⟩
theorem rule_d72094e7abe1_18 (e : Evidence) :
    review check_d72094e7abe1_18 e = .missing ↔ gap check_d72094e7abe1_18 e :=
  gap_iff check_d72094e7abe1_18 e
example : tests check_d72094e7abe1_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第三十四条（节选）　养殖散户的具体认定标准由县（市、区）人民政府确定，
决定审批主体
-/
def check_7819ce498627_34 : Rule := ⟨"养殖散户的具体认定标准", "县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_7819ce498627_34 (e : Evidence) :
    review check_7819ce498627_34 e = .missing ↔ gap check_7819ce498627_34 e :=
  gap_iff check_7819ce498627_34 e
example : tests check_7819ce498627_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
