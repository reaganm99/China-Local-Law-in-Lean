import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第三十四条（节选）　活禽交易具体管理办法由市人民政府制定。
制定编制主体
-/
def check_738bdd90df0a_34 : Rule := ⟨"活禽交易具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_738bdd90df0a_34 (e : Evidence) :
    review check_738bdd90df0a_34 e = .missing ↔ gap check_738bdd90df0a_34 e :=
  gap_iff check_738bdd90df0a_34 e
example : tests check_738bdd90df0a_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第五条（节选）　常务委员会会议日期由主任会议决定。
决定审批主体
-/
def check_07f4f70e32f7_5 : Rule := ⟨"常务委员会会议日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_07f4f70e32f7_5 (e : Evidence) :
    review check_07f4f70e32f7_5 e = .missing ↔ gap check_07f4f70e32f7_5 e :=
  gap_iff check_07f4f70e32f7_5 e
example : tests check_07f4f70e32f7_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第二十一条（节选）　提出的书面申辩意见，由主任会议决定印发会议。
决定审批主体
-/
def check_07f4f70e32f7_21 : Rule := ⟨"提出的书面申辩意见，", "主任会议", .decide, "决定印发会议", false, false⟩
theorem rule_07f4f70e32f7_21 (e : Evidence) :
    review check_07f4f70e32f7_21 e = .missing ↔ gap check_07f4f70e32f7_21 e :=
  gap_iff check_07f4f70e32f7_21 e
example : tests check_07f4f70e32f7_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第四十三条（节选）　议案需要交付表决的，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_07f4f70e32f7_43 : Rule := ⟨"议案需要交付表决的，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_07f4f70e32f7_43 (e : Evidence) :
    review check_07f4f70e32f7_43 e = .missing ↔ gap check_07f4f70e32f7_43 e :=
  gap_iff check_07f4f70e32f7_43 e
example : tests check_07f4f70e32f7_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876abe03498
原文节选
第四十四条（节选）　常务委员会会议表决方式，由常务委员会全体会议决定。
决定审批主体
-/
def check_07f4f70e32f7_44 : Rule := ⟨"常务委员会会议表决方式，", "常务委员会全体会议", .decide, "决定", false, false⟩
theorem rule_07f4f70e32f7_44 (e : Evidence) :
    review check_07f4f70e32f7_44 e = .missing ↔ gap check_07f4f70e32f7_44 e :=
  gap_iff check_07f4f70e32f7_44 e
example : tests check_07f4f70e32f7_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第四十二条（节选）　实施审批办证的收费，由市价格行政管理部门、财政部门制订收费核查表。
制定编制主体
-/
def check_f9422a839238_42 : Rule := ⟨"实施审批办证的收费，", "市价格行政管理部门、财政部门", .prepare, "制订收费核查表", false, false⟩
theorem rule_f9422a839238_42 (e : Evidence) :
    review check_f9422a839238_42 e = .missing ↔ gap check_f9422a839238_42 e :=
  gap_iff check_f9422a839238_42 e
example : tests check_f9422a839238_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452f535d41104
原文节选
第二条（节选）　公园的具体名录由市、县（区）园林行政主管部门公布。
公告发布主体
-/
def check_448c2ac7e967_2 : Rule := ⟨"公园的具体名录", "市、县（区）园林行政主管部门", .publish, "公布", false, false⟩
theorem rule_448c2ac7e967_2 (e : Evidence) :
    review check_448c2ac7e967_2 e = .missing ↔ gap check_448c2ac7e967_2 e :=
  gap_iff check_448c2ac7e967_2 e
example : tests check_448c2ac7e967_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第十条（节选）　本市市区和市人民政府划定的其他区域以及县人民政府所在地的镇规划区为重点管理区，具体范围由市、县人民政府向社会公布，
公告发布主体
-/
def check_9646b249413f_10 : Rule := ⟨"本市市区和市人民政府划定的其他区域以及县人民政府所在地的镇规划区为重点管理区，具体范围", "市、县人民政府", .publish, "向社会公布", false, false⟩
theorem rule_9646b249413f_10 (e : Evidence) :
    review check_9646b249413f_10 e = .missing ↔ gap check_9646b249413f_10 e :=
  gap_iff check_9646b249413f_10 e
example : tests check_9646b249413f_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十六条（节选）　具体工作由市人民代表大会财政经济委员会组织实施。
组织实施主体
-/
def check_16199372f0d1_16 : Rule := ⟨"具体工作", "市人民代表大会财政经济委员会", .organize, "组织实施", false, false⟩
theorem rule_16199372f0d1_16 (e : Evidence) :
    review check_16199372f0d1_16 e = .missing ↔ gap check_16199372f0d1_16 e :=
  gap_iff check_16199372f0d1_16 e
example : tests check_16199372f0d1_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第十七条（节选）　主要道路的名录由市、县人民政府公布。
公告发布主体
-/
def check_452da1ed019b_17 : Rule := ⟨"主要道路的名录", "市、县人民政府", .publish, "公布", false, false⟩
theorem rule_452da1ed019b_17 (e : Evidence) :
    review check_452da1ed019b_17 e = .missing ↔ gap check_452da1ed019b_17 e :=
  gap_iff check_452da1ed019b_17 e
example : tests check_452da1ed019b_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第四十五条（节选）　本规定规定的行政处罚事项属于城市管理相对集中行政处罚权范围的，按照有关规定由市城市管理行政执法部门执行。
组织实施主体
-/
def check_452da1ed019b_45 : Rule := ⟨"本规定规定的行政处罚事项属于城市管理相对集中行政处罚权范围的，按照有关规定", "市城市管理行政执法部门", .organize, "执行", false, false⟩
theorem rule_452da1ed019b_45 (e : Evidence) :
    review check_452da1ed019b_45 e = .missing ↔ gap check_452da1ed019b_45 e :=
  gap_iff check_452da1ed019b_45 e
example : tests check_452da1ed019b_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第十五条（节选）　自建设施供水的供水设施由自建设施供水企业负责维护管理。
办理管理主体
-/
def check_76fc65901529_15 : Rule := ⟨"自建设施供水的供水设施", "自建设施供水企业", .administer, "负责维护管理", false, false⟩
theorem rule_76fc65901529_15 (e : Evidence) :
    review check_76fc65901529_15 e = .missing ↔ gap check_76fc65901529_15 e :=
  gap_iff check_76fc65901529_15 e
example : tests check_76fc65901529_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752765330e
原文节选
第二十七条（节选）　已交付使用的居民住宅的贸易结算水表一户一表改造，由城市公共供水企业结合市政道路建设和改造等情况逐步组织实施。
组织实施主体
-/
def check_76fc65901529_27 : Rule := ⟨"已交付使用的居民住宅的贸易结算水表一户一表改造，", "城市公共供水企业结合市政道路建设和改造等情况逐步组织", .organize, "实施", false, false⟩
theorem rule_76fc65901529_27 (e : Evidence) :
    review check_76fc65901529_27 e = .missing ↔ gap check_76fc65901529_27 e :=
  gap_iff check_76fc65901529_27 e
example : tests check_76fc65901529_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十三条（节选）　居民和个体工商户的生活垃圾由街道办事处、镇（乡）人民政府组织民办保洁员上门收集，
组织实施主体
-/
def check_839286ba6fc9_23 : Rule := ⟨"居民和个体工商户的生活垃圾", "街道办事处、镇（乡）人民政府", .organize, "组织民办保洁员上门收集", false, false⟩
theorem rule_839286ba6fc9_23 (e : Evidence) :
    review check_839286ba6fc9_23 e = .missing ↔ gap check_839286ba6fc9_23 e :=
  gap_iff check_839286ba6fc9_23 e
example : tests check_839286ba6fc9_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十五条（节选）　具体管理办法由市人民政府制定。
制定编制主体
-/
def check_9618c25b6bd6_35 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9618c25b6bd6_35 (e : Evidence) :
    review check_9618c25b6bd6_35 e = .missing ↔ gap check_9618c25b6bd6_35 e :=
  gap_iff check_9618c25b6bd6_35 e
example : tests check_9618c25b6bd6_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第五十五条（节选）　考核奖惩办法由市人民政府制定。
制定编制主体
-/
def check_9618c25b6bd6_55 : Rule := ⟨"考核奖惩办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9618c25b6bd6_55 (e : Evidence) :
    review check_9618c25b6bd6_55 e = .missing ↔ gap check_9618c25b6bd6_55 e :=
  gap_iff check_9618c25b6bd6_55 e
example : tests check_9618c25b6bd6_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十六条（节选）　政府投资建设的城市道路，由城市道路主管部门负责组织实施养护、维修。
办理管理主体
-/
def check_40c423ded152_16 : Rule := ⟨"政府投资建设的城市道路，", "城市道路主管部门", .administer, "负责组织实施养护、维修", false, false⟩
theorem rule_40c423ded152_16 (e : Evidence) :
    review check_40c423ded152_16 e = .missing ↔ gap check_40c423ded152_16 e :=
  gap_iff check_40c423ded152_16 e
example : tests check_40c423ded152_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市实施《中华人民共和国集会游行示威法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286775d5262e
原文节选
第二十二条（节选）　本规定具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_372f3d8903c5_22 : Rule := ⟨"本规定具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_372f3d8903c5_22 (e : Evidence) :
    review check_372f3d8903c5_22 e = .missing ↔ gap check_372f3d8903c5_22 e :=
  gap_iff check_372f3d8903c5_22 e
example : tests check_372f3d8903c5_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第三十二条（节选）　工会劳动法律监督委员会议事规则以及工会劳动法律监督员聘任和管理的具体办法，由市总工会另行制定。
制定编制主体
-/
def check_e02a24ca1f51_32 : Rule := ⟨"工会劳动法律监督委员会议事规则以及工会劳动法律监督员聘任和管理的具体办法，", "市总工会", .prepare, "制定", false, true⟩
theorem rule_e02a24ca1f51_32 (e : Evidence) :
    review check_e02a24ca1f51_32 e = .missing ↔ gap check_e02a24ca1f51_32 e :=
  gap_iff check_e02a24ca1f51_32 e
example : tests check_e02a24ca1f51_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第四十条（节选）　专职消防队、志愿消防队的器材装备、学习训练等所需经费，由组建单位负责。
办理管理主体
-/
def check_41fd782ea5b0_40 : Rule := ⟨"专职消防队、志愿消防队的器材装备、学习训练等所需经费，", "组建单位", .administer, "负责", false, false⟩
theorem rule_41fd782ea5b0_40 (e : Evidence) :
    review check_41fd782ea5b0_40 e = .missing ↔ gap check_41fd782ea5b0_40 e :=
  gap_iff check_41fd782ea5b0_40 e
example : tests check_41fd782ea5b0_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第二十九条（节选）　在规定的产品保修期内，误差超过法定标准的，由燃气经营企业承担校验费，
办理管理主体
-/
def check_dfc427545f59_29 : Rule := ⟨"在规定的产品保修期内，误差超过法定标准的，", "燃气经营企业", .administer, "承担校验费", false, false⟩
theorem rule_dfc427545f59_29 (e : Evidence) :
    review check_dfc427545f59_29 e = .missing ↔ gap check_dfc427545f59_29 e :=
  gap_iff check_dfc427545f59_29 e
example : tests check_dfc427545f59_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第十四条（节选）　荣誉市民相关工作经费由市财政统筹保障。
组织实施主体
-/
def check_84a2604601ac_14 : Rule := ⟨"荣誉市民相关工作经费", "市财政", .organize, "统筹保障", false, false⟩
theorem rule_84a2604601ac_14 (e : Evidence) :
    review check_84a2604601ac_14 e = .missing ↔ gap check_84a2604601ac_14 e :=
  gap_iff check_84a2604601ac_14 e
example : tests check_84a2604601ac_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十八条（节选）　本市行政区域内跨县（区）饮用水水源保护区、准保护区的划定，由市人民政府提出划定方案，
制定编制主体
-/
def check_acf80030145a_18 : Rule := ⟨"本市行政区域内跨县（区）饮用水水源保护区、准保护区的划定，", "市人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_acf80030145a_18 (e : Evidence) :
    review check_acf80030145a_18 e = .missing ↔ gap check_acf80030145a_18 e :=
  gap_iff check_acf80030145a_18 e
example : tests check_acf80030145a_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
