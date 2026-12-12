import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第十一条（节选）　传统风貌建筑实行保护名录制度，具体认定和管理办法由市人民政府另行制定，
制定编制主体
-/
def check_67f62a34b363_11 : Rule := ⟨"传统风貌建筑实行保护名录制度，具体认定和管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_67f62a34b363_11 (e : Evidence) :
    review check_67f62a34b363_11 e = .missing ↔ gap check_67f62a34b363_11 e :=
  gap_iff check_67f62a34b363_11 e
example : tests check_67f62a34b363_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第十九条（节选）　年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_90a8829823c6_19 : Rule := ⟨"年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_90a8829823c6_19 (e : Evidence) :
    review check_90a8829823c6_19 e = .missing ↔ gap check_90a8829823c6_19 e :=
  gap_iff check_90a8829823c6_19 e
example : tests check_90a8829823c6_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第十四条（节选）　城乡建筑垃圾临时堆放点的设置和管理规范由县（市、区）人民政府建筑垃圾主管部门联合相关部门制定。
制定编制主体
-/
def check_2fe13f818a82_14 : Rule := ⟨"城乡建筑垃圾临时堆放点的设置和管理规范", "县（市、区）人民政府建筑垃圾主管部门联合相关部门", .prepare, "制定", false, false⟩
theorem rule_2fe13f818a82_14 (e : Evidence) :
    review check_2fe13f818a82_14 e = .missing ↔ gap check_2fe13f818a82_14 e :=
  gap_iff check_2fe13f818a82_14 e
example : tests check_2fe13f818a82_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第五条（节选）　在未实行城市管理综合执法的区域，依法由相关行政主管部门实施。
组织实施主体
-/
def check_e48ce5b602c7_5 : Rule := ⟨"在未实行城市管理综合执法的区域，依法", "相关行政主管部门", .organize, "实施", false, false⟩
theorem rule_e48ce5b602c7_5 (e : Evidence) :
    review check_e48ce5b602c7_5 e = .missing ↔ gap check_e48ce5b602c7_5 e :=
  gap_iff check_e48ce5b602c7_5 e
example : tests check_e48ce5b602c7_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文节选
第九条（节选）　管理人不明确的，由属地县级市容和环境卫生行政主管部门负责；
办理管理主体
-/
def check_e48ce5b602c7_9 : Rule := ⟨"管理人不明确的，", "属地县级市容和环境卫生行政主管部门", .administer, "负责", false, false⟩
theorem rule_e48ce5b602c7_9 (e : Evidence) :
    review check_e48ce5b602c7_9 e = .missing ↔ gap check_e48ce5b602c7_9 e :=
  gap_iff check_e48ce5b602c7_9 e
example : tests check_e48ce5b602c7_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十六条（节选）　评估程序和标准由市人民政府文化主管部门制定。
制定编制主体
-/
def check_c8746c05a9b6_16 : Rule := ⟨"评估程序和标准", "市人民政府文化主管部门", .prepare, "制定", false, false⟩
theorem rule_c8746c05a9b6_16 (e : Evidence) :
    review check_c8746c05a9b6_16 e = .missing ↔ gap check_c8746c05a9b6_16 e :=
  gap_iff check_c8746c05a9b6_16 e
example : tests check_c8746c05a9b6_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十七条（节选）　年度项目保护传承经费和传承人补助经费标准由市、县（市、区）人民政府文化主管部门制定。
制定编制主体
-/
def check_c8746c05a9b6_17 : Rule := ⟨"年度项目保护传承经费和传承人补助经费标准", "市、县（市、区）人民政府文化主管部门", .prepare, "制定", false, false⟩
theorem rule_c8746c05a9b6_17 (e : Evidence) :
    review check_c8746c05a9b6_17 e = .missing ↔ gap check_c8746c05a9b6_17 e :=
  gap_iff check_c8746c05a9b6_17 e
example : tests check_c8746c05a9b6_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
