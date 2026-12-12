import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第七条（节选）　会议日程由主任会议决定。
决定审批主体
-/
def check_f389d2a4726d_7 : Rule := ⟨"会议日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_f389d2a4726d_7 (e : Evidence) :
    review check_f389d2a4726d_7 e = .missing ↔ gap check_f389d2a4726d_7 e :=
  gap_iff check_f389d2a4726d_7 e
example : tests check_f389d2a4726d_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第四十条（节选）　市人民代表大会常务委员会通过的经省人民代表大会常务委员会批准的地方性法规，关于市人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_f389d2a4726d_40 : Rule := ⟨"市人民代表大会常务委员会通过的经省人民代表大会常务委员会批准的地方性法规，关于市人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_f389d2a4726d_40 (e : Evidence) :
    review check_f389d2a4726d_40 e = .missing ↔ gap check_f389d2a4726d_40 e :=
  gap_iff check_f389d2a4726d_40 e
example : tests check_f389d2a4726d_40 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_cad2e06e1f75_5 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_cad2e06e1f75_5 (e : Evidence) :
    review check_cad2e06e1f75_5 e = .missing ↔ gap check_cad2e06e1f75_5 e :=
  gap_iff check_cad2e06e1f75_5 e
example : tests check_cad2e06e1f75_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第十条（节选）　代表团审议议案和有关报告，由代表团全体会议审议。
决定审批主体
-/
def check_cad2e06e1f75_10 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议", .decide, "审议", false, false⟩
theorem rule_cad2e06e1f75_10 (e : Evidence) :
    review check_cad2e06e1f75_10 e = .missing ↔ gap check_cad2e06e1f75_10 e :=
  gap_iff check_cad2e06e1f75_10 e
example : tests check_cad2e06e1f75_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十条（节选）　各项报告由各代表团审议。
决定审批主体
-/
def check_cad2e06e1f75_30 : Rule := ⟨"各项报告", "各代表团", .decide, "审议", false, false⟩
theorem rule_cad2e06e1f75_30 (e : Evidence) :
    review check_cad2e06e1f75_30 e = .missing ↔ gap check_cad2e06e1f75_30 e :=
  gap_iff check_cad2e06e1f75_30 e
example : tests check_cad2e06e1f75_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十六条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_1eeca84e8c15_56 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_1eeca84e8c15_56 (e : Evidence) :
    review check_1eeca84e8c15_56 e = .missing ↔ gap check_1eeca84e8c15_56 e :=
  gap_iff check_1eeca84e8c15_56 e
example : tests check_1eeca84e8c15_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第九条（节选）　通化市城市总体规划，由通化市人民政府报省人民政府审批；
决定审批主体
-/
def check_b6e1b55a61ba_9 : Rule := ⟨"通化市城市总体规划，", "通化市人民政府报省人民政府", .decide, "审批", false, false⟩
theorem rule_b6e1b55a61ba_9 (e : Evidence) :
    review check_b6e1b55a61ba_9 e = .missing ↔ gap check_b6e1b55a61ba_9 e :=
  gap_iff check_b6e1b55a61ba_9 e
example : tests check_b6e1b55a61ba_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十一条（节选）　县人民政府所在地镇的总体规划由县人民政府组织编制，
组织实施主体
-/
def check_b6e1b55a61ba_11 : Rule := ⟨"县人民政府所在地镇的总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_b6e1b55a61ba_11 (e : Evidence) :
    review check_b6e1b55a61ba_11 e = .missing ↔ gap check_b6e1b55a61ba_11 e :=
  gap_iff check_b6e1b55a61ba_11 e
example : tests check_b6e1b55a61ba_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十二条（节选）　未验收移交的由产权单位负责；
办理管理主体
-/
def check_46eb281add11_32 : Rule := ⟨"未验收移交的", "产权单位", .administer, "负责", false, false⟩
theorem rule_46eb281add11_32 (e : Evidence) :
    review check_46eb281add11_32 e = .missing ↔ gap check_46eb281add11_32 e :=
  gap_iff check_46eb281add11_32 e
example : tests check_46eb281add11_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十九条（节选）　热经营企业无法保障安全稳定供热，严重影响公共利益，由属地人民政府组织符合条件的热经营企业应急接管供热经营项目。
组织实施主体
-/
def check_46eb281add11_39 : Rule := ⟨"热经营企业无法保障安全稳定供热，严重影响公共利益，", "属地人民政府", .organize, "组织符合条件的热经营企业应急接管供热经营项目", false, false⟩
theorem rule_46eb281add11_39 (e : Evidence) :
    review check_46eb281add11_39 e = .missing ↔ gap check_46eb281add11_39 e :=
  gap_iff check_46eb281add11_39 e
example : tests check_46eb281add11_39 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第三十四条（节选）　生活垃圾处理费收费办法由市、县两级人民政府制定。
制定编制主体
-/
def check_9af5cc345bba_34 : Rule := ⟨"生活垃圾处理费收费办法", "市、县两级人民政府", .prepare, "制定", false, false⟩
theorem rule_9af5cc345bba_34 (e : Evidence) :
    review check_9af5cc345bba_34 e = .missing ↔ gap check_9af5cc345bba_34 e :=
  gap_iff check_9af5cc345bba_34 e
example : tests check_9af5cc345bba_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
