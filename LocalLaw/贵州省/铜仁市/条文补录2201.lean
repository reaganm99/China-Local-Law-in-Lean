import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第二条（节选）　具体范围由市人民政府公布。
公告发布主体
-/
def check_4e55d11009e5_2 : Rule := ⟨"具体范围", "市人民政府", .publish, "公布", false, false⟩
theorem rule_4e55d11009e5_2 (e : Evidence) :
    review check_4e55d11009e5_2 e = .missing ↔ gap check_4e55d11009e5_2 e :=
  gap_iff check_4e55d11009e5_2 e
example : tests check_4e55d11009e5_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十条（节选）　一级保护山体、二级保护山体具体范围由市人民政府公布。
公告发布主体
-/
def check_aa4f062b9e25_10 : Rule := ⟨"一级保护山体、二级保护山体具体范围", "市人民政府", .publish, "公布", false, false⟩
theorem rule_aa4f062b9e25_10 (e : Evidence) :
    review check_aa4f062b9e25_10 e = .missing ↔ gap check_aa4f062b9e25_10 e :=
  gap_iff check_aa4f062b9e25_10 e
example : tests check_aa4f062b9e25_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第五条（节选）　法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规规定由市人民代表大会制定地方性法规的事项、市人民代表大会常务委员会（以下简称常务委员会）认为属于本市特别重大事项，
制定编制主体
-/
def check_dfa8fd5d6c45_5 : Rule := ⟨"法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规规定", "市人民代表大会", .prepare, "制定地方性法规的事项、市人民代表大会常务委员会（以下简称常务委员会）认为属于本市特别重大事项", false, false⟩
theorem rule_dfa8fd5d6c45_5 (e : Evidence) :
    review check_dfa8fd5d6c45_5 e = .missing ↔ gap check_dfa8fd5d6c45_5 e :=
  gap_iff check_dfa8fd5d6c45_5 e
example : tests check_dfa8fd5d6c45_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四十五条（节选）　法制委员会会同有关专门委员会根据具体情况，研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_dfa8fd5d6c45_45 : Rule := ⟨"法制委员会会同有关专门委员会根据具体情况，研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_dfa8fd5d6c45_45 (e : Evidence) :
    review check_dfa8fd5d6c45_45 e = .missing ↔ gap check_dfa8fd5d6c45_45 e :=
  gap_iff check_dfa8fd5d6c45_45 e
example : tests check_dfa8fd5d6c45_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第二条（节选）　具体范围由市人民政府公布。
公告发布主体
-/
def check_8ecb6571db9f_2 : Rule := ⟨"具体范围", "市人民政府", .publish, "公布", false, false⟩
theorem rule_8ecb6571db9f_2 (e : Evidence) :
    review check_8ecb6571db9f_2 e = .missing ↔ gap check_8ecb6571db9f_2 e :=
  gap_iff check_8ecb6571db9f_2 e
example : tests check_8ecb6571db9f_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第三条（节选）　建立锦江流域保护管理目标责任考核制度，考核办法由市人民政府制定并组织实施，
制定编制主体
-/
def check_93fc3bbf704f_3 : Rule := ⟨"建立锦江流域保护管理目标责任考核制度，考核办法", "市人民政府", .prepare, "制定并组织实施", false, false⟩
theorem rule_93fc3bbf704f_3 (e : Evidence) :
    review check_93fc3bbf704f_3 e = .missing ↔ gap check_93fc3bbf704f_3 e :=
  gap_iff check_93fc3bbf704f_3 e
example : tests check_93fc3bbf704f_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第三十一条（节选）　逾期不清除的，由县级人民政府防汛指挥机构组织清除，
组织实施主体
-/
def check_93fc3bbf704f_31 : Rule := ⟨"逾期不清除的，", "县级人民政府防汛指挥机构", .organize, "组织清除", false, false⟩
theorem rule_93fc3bbf704f_31 (e : Evidence) :
    review check_93fc3bbf704f_31 e = .missing ↔ gap check_93fc3bbf704f_31 e :=
  gap_iff check_93fc3bbf704f_31 e
example : tests check_93fc3bbf704f_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
