import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第二十一条（节选）　市人民代表大会通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_0d01e7fd8e81_21 : Rule := ⟨"市人民代表大会通过的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_0d01e7fd8e81_21 (e : Evidence) :
    review check_0d01e7fd8e81_21 e = .missing ↔ gap check_0d01e7fd8e81_21 e :=
  gap_iff check_0d01e7fd8e81_21 e
example : tests check_0d01e7fd8e81_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第四十五条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0d01e7fd8e81_45 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0d01e7fd8e81_45 (e : Evidence) :
    review check_0d01e7fd8e81_45 e = .missing ↔ gap check_0d01e7fd8e81_45 e :=
  gap_iff check_0d01e7fd8e81_45 e
example : tests check_0d01e7fd8e81_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十四条（节选）　9.施工工地由施工单位负责，
办理管理主体
-/
def check_4142b0dcd456_14 : Rule := ⟨"9.施工工地", "施工单位", .administer, "负责", false, false⟩
theorem rule_4142b0dcd456_14 (e : Evidence) :
    review check_4142b0dcd456_14 e = .missing ↔ gap check_4142b0dcd456_14 e :=
  gap_iff check_4142b0dcd456_14 e
example : tests check_4142b0dcd456_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第十一条（节选）　具体规模由市消防救援机构确定，
决定审批主体
-/
def check_63a70e1be7d2_11 : Rule := ⟨"具体规模", "市消防救援机构", .decide, "确定", false, false⟩
theorem rule_63a70e1be7d2_11 (e : Evidence) :
    review check_63a70e1be7d2_11 e = .missing ↔ gap check_63a70e1be7d2_11 e :=
  gap_iff check_63a70e1be7d2_11 e
example : tests check_63a70e1be7d2_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十四条（节选）　一般湿地名录的确定及调整，由市、县（市、区）人民政府发布，
公告发布主体
-/
def check_868d250f2187_14 : Rule := ⟨"一般湿地名录的确定及调整，", "市、县（市、区）人民政府", .publish, "发布", false, false⟩
theorem rule_868d250f2187_14 (e : Evidence) :
    review check_868d250f2187_14 e = .missing ↔ gap check_868d250f2187_14 e :=
  gap_iff check_868d250f2187_14 e
example : tests check_868d250f2187_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
