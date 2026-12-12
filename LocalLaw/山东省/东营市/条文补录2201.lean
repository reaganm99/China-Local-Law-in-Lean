import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第五十五条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_797c8ad1598d_55 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_797c8ad1598d_55 (e : Evidence) :
    review check_797c8ad1598d_55 e = .missing ↔ gap check_797c8ad1598d_55 e :=
  gap_iff check_797c8ad1598d_55 e
example : tests check_797c8ad1598d_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第六条（节选）　规划委和规划咨询委的组织形式、职能和工作制度，由市、县人民政府规定。
制定编制主体
-/
def check_4a91a1a6dd0d_6 : Rule := ⟨"规划委和规划咨询委的组织形式、职能和工作制度，", "市、县人民政府", .prepare, "规定", false, false⟩
theorem rule_4a91a1a6dd0d_6 (e : Evidence) :
    review check_4a91a1a6dd0d_6 e = .missing ↔ gap check_4a91a1a6dd0d_6 e :=
  gap_iff check_4a91a1a6dd0d_6 e
example : tests check_4a91a1a6dd0d_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十四条（节选）　重点地区的范围由市、县、镇人民政府确定。
决定审批主体
-/
def check_4a91a1a6dd0d_14 : Rule := ⟨"重点地区的范围", "市、县、镇人民政府", .decide, "确定", false, false⟩
theorem rule_4a91a1a6dd0d_14 (e : Evidence) :
    review check_4a91a1a6dd0d_14 e = .missing ↔ gap check_4a91a1a6dd0d_14 e :=
  gap_iff check_4a91a1a6dd0d_14 e
example : tests check_4a91a1a6dd0d_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第三十七条（节选）　具体管理办法由市人民政府制定。
制定编制主体
-/
def check_4a91a1a6dd0d_37 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_4a91a1a6dd0d_37 (e : Evidence) :
    review check_4a91a1a6dd0d_37 e = .missing ↔ gap check_4a91a1a6dd0d_37 e :=
  gap_iff check_4a91a1a6dd0d_37 e
example : tests check_4a91a1a6dd0d_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第十八条（节选）　原有住宅小区内供水设施尚未移交的，按照《山东省物业管理条例》的有关规定交城市供水专业经营单位维护和管理，具体办法由市人民政府制定。
制定编制主体
-/
def check_b2664fadfd5f_18 : Rule := ⟨"原有住宅小区内供水设施尚未移交的，按照《山东省物业管理条例》的有关规定交城市供水专业经营单位维护和管理，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b2664fadfd5f_18 (e : Evidence) :
    review check_b2664fadfd5f_18 e = .missing ↔ gap check_b2664fadfd5f_18 e :=
  gap_iff check_b2664fadfd5f_18 e
example : tests check_b2664fadfd5f_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第二十九条（节选）　因水价构成要素中的制水成本、原水费等发生变化，需要进行城市供水价格调整时，由城市供水行政主管部门提出申请，
制定编制主体
-/
def check_b2664fadfd5f_29 : Rule := ⟨"因水价构成要素中的制水成本、原水费等发生变化，需要进行城市供水价格调整时，", "城市供水行政主管部门", .prepare, "提出申请", false, false⟩
theorem rule_b2664fadfd5f_29 (e : Evidence) :
    review check_b2664fadfd5f_29 e = .missing ↔ gap check_b2664fadfd5f_29 e :=
  gap_iff check_b2664fadfd5f_29 e
example : tests check_b2664fadfd5f_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第二条（节选）　实行城市化管理的区域范围由市、县（区）人民政府向社会公布。
公告发布主体
-/
def check_3d281de1720f_2 : Rule := ⟨"实行城市化管理的区域范围", "市、县（区）人民政府", .publish, "向社会公布", false, false⟩
theorem rule_3d281de1720f_2 (e : Evidence) :
    review check_3d281de1720f_2 e = .missing ↔ gap check_3d281de1720f_2 e :=
  gap_iff check_3d281de1720f_2 e
example : tests check_3d281de1720f_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十二条（节选）　未实行物业管理的居住区，业主委员会自行管理的，由业主委员会负责；
办理管理主体
-/
def check_3d281de1720f_12 : Rule := ⟨"未实行物业管理的居住区，业主委员会自行管理的，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_3d281de1720f_12 (e : Evidence) :
    review check_3d281de1720f_12 e = .missing ↔ gap check_3d281de1720f_12 e :=
  gap_iff check_3d281de1720f_12 e
example : tests check_3d281de1720f_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第十七条（节选）　一般湿地名录的认定管理办法由市人民政府制定。
制定编制主体
-/
def check_68bcc2768834_17 : Rule := ⟨"一般湿地名录的认定管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_68bcc2768834_17 (e : Evidence) :
    review check_68bcc2768834_17 e = .missing ↔ gap check_68bcc2768834_17 e :=
  gap_iff check_68bcc2768834_17 e
example : tests check_68bcc2768834_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第十一条（节选）　具体办法由县（区）人民政府制定。
制定编制主体
-/
def check_cec95c5852a0_11 : Rule := ⟨"具体办法", "县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_cec95c5852a0_11 (e : Evidence) :
    review check_cec95c5852a0_11 e = .missing ↔ gap check_cec95c5852a0_11 e :=
  gap_iff check_cec95c5852a0_11 e
example : tests check_cec95c5852a0_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
