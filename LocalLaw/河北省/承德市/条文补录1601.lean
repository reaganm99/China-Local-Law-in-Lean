import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第四条（节选）　市、县级人民政府应当将乡村旅游发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3a90b009dca9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "乡村旅游发展"⟩
theorem rule_3a90b009dca9_4 (e : Evidence) :
    review check_3a90b009dca9_4 e = .missing ↔ gap check_3a90b009dca9_4 e :=
  gap_iff check_3a90b009dca9_4 e
example : tests check_3a90b009dca9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十六条（节选）　市、县级人民政府应当将土壤污染防治资金纳入本级财政预算。
纳入或列入事项
-/
def check_4d5eaad957ba_26 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "土壤污染防治资金"⟩
theorem rule_4d5eaad957ba_26 (e : Evidence) :
    review check_4d5eaad957ba_26 e = .missing ↔ gap check_4d5eaad957ba_26 e :=
  gap_iff check_4d5eaad957ba_26 e
example : tests check_4d5eaad957ba_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第二十八条（节选）　市、县(市、区)人民政府、供热单位应当建立供热救助制度，
建立或设立事项
-/
def check_8bd86154a2e1_28 : Rule := ⟨.establish, "市、县(市、区)人民政府、供热单位", "供热救助制度"⟩
theorem rule_8bd86154a2e1_28 (e : Evidence) :
    review check_8bd86154a2e1_28 e = .missing ↔ gap check_8bd86154a2e1_28 e :=
  gap_iff check_8bd86154a2e1_28 e
example : tests check_8bd86154a2e1_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第五条（节选）　本市应当建立和完善党委领导、政府负责、部门联动、社会协同、公众参与、法治保障的矛盾纠纷排查化解工作机制。
建立与健全事项
-/
def check_c6a337a87b6d_5 : Rule := ⟨.both, "本市", "党委领导、政府负责、部门联动、社会协同、公众参与、法治保障的矛盾纠纷排查化解工作机制"⟩
theorem rule_c6a337a87b6d_5 (e : Evidence) :
    review check_c6a337a87b6d_5 e = .missing ↔ gap check_c6a337a87b6d_5 e :=
  gap_iff check_c6a337a87b6d_5 e
example : tests check_c6a337a87b6d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十条（节选）　本市各级人民政府及其相关部门应当建立健全重大决策社会风险评估机制，
建立与健全事项
-/
def check_c6a337a87b6d_10 : Rule := ⟨.both, "本市各级人民政府及其相关部门", "重大决策社会风险评估机制"⟩
theorem rule_c6a337a87b6d_10 (e : Evidence) :
    review check_c6a337a87b6d_10 e = .missing ↔ gap check_c6a337a87b6d_10 e :=
  gap_iff check_c6a337a87b6d_10 e
example : tests check_c6a337a87b6d_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当健全落实基层矛盾纠纷排查网格化管理机制，
健全或完善事项
-/
def check_c6a337a87b6d_17 : Rule := ⟨.improve, "乡镇人民政府、街道办事处", "落实基层矛盾纠纷排查网格化管理机制"⟩
theorem rule_c6a337a87b6d_17 (e : Evidence) :
    review check_c6a337a87b6d_17 e = .missing ↔ gap check_c6a337a87b6d_17 e :=
  gap_iff check_c6a337a87b6d_17 e
example : tests check_c6a337a87b6d_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十三条（节选）　市、县级人民政府应当将矛盾纠纷排查化解工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_c6a337a87b6d_33 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "矛盾纠纷排查化解工作经费"⟩
theorem rule_c6a337a87b6d_33 (e : Evidence) :
    review check_c6a337a87b6d_33 e = .missing ↔ gap check_c6a337a87b6d_33 e :=
  gap_iff check_c6a337a87b6d_33 e
example : tests check_c6a337a87b6d_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第七条（节选）　政府有关部门应当将履行赡养、扶养义务的情况纳入信用信息共享平台。
纳入或列入事项
-/
def check_20d0fb88607a_7 : Rule := ⟨.includeIn "信用信息共享平台", "政府有关部门", "履行赡养、扶养义务的情况"⟩
theorem rule_20d0fb88607a_7 (e : Evidence) :
    review check_20d0fb88607a_7 e = .missing ↔ gap check_20d0fb88607a_7 e :=
  gap_iff check_20d0fb88607a_7 e
example : tests check_20d0fb88607a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第二十条（节选）　旅游和文化广电、体育等部门应当完善覆盖城乡的公共文体设施网络，
健全或完善事项
-/
def check_20d0fb88607a_20 : Rule := ⟨.improve, "旅游和文化广电、体育等部门", "覆盖城乡的公共文体设施网络"⟩
theorem rule_20d0fb88607a_20 (e : Evidence) :
    review check_20d0fb88607a_20 e = .missing ↔ gap check_20d0fb88607a_20 e :=
  gap_iff check_20d0fb88607a_20 e
example : tests check_20d0fb88607a_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第七条（节选）　市、县（市、区）人民政府应当将工业遗产保护经费列入本级财政预算。
纳入或列入事项
-/
def check_0e2179c0ff4c_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "工业遗产保护经费"⟩
theorem rule_0e2179c0ff4c_7 (e : Evidence) :
    review check_0e2179c0ff4c_7 e = .missing ↔ gap check_0e2179c0ff4c_7 e :=
  gap_iff check_0e2179c0ff4c_7 e
example : tests check_0e2179c0ff4c_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全旅游联合执法机制，
建立与健全事项
-/
def check_6c421be4ed2c_27 : Rule := ⟨.both, "市、县（市、区）人民政府", "旅游联合执法机制"⟩
theorem rule_6c421be4ed2c_27 (e : Evidence) :
    review check_6c421be4ed2c_27 e = .missing ↔ gap check_6c421be4ed2c_27 e :=
  gap_iff check_6c421be4ed2c_27 e
example : tests check_6c421be4ed2c_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立健全旅游诚信体系，
建立与健全事项
-/
def check_6c421be4ed2c_28 : Rule := ⟨.both, "市、县（市、区）人民政府", "旅游诚信体系"⟩
theorem rule_6c421be4ed2c_28 (e : Evidence) :
    review check_6c421be4ed2c_28 e = .missing ↔ gap check_6c421be4ed2c_28 e :=
  gap_iff check_6c421be4ed2c_28 e
example : tests check_6c421be4ed2c_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十条（节选）　市、县（市、区）人民政府应当将停车场供地计划纳入国有建设用地供应计划，
纳入或列入事项
-/
def check_7715a93d7ca0_10 : Rule := ⟨.includeIn "国有建设用地供应计划", "市、县（市、区）人民政府", "停车场供地计划"⟩
theorem rule_7715a93d7ca0_10 (e : Evidence) :
    review check_7715a93d7ca0_10 e = .missing ↔ gap check_7715a93d7ca0_10 e :=
  gap_iff check_7715a93d7ca0_10 e
example : tests check_7715a93d7ca0_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第六条（节选）　市、县级人民政府应当将水源涵养功能区保护所需资金纳入年度财政预算。
纳入或列入事项
-/
def check_29d50d881d55_6 : Rule := ⟨.includeIn "年度财政预算", "市、县级人民政府", "水源涵养功能区保护所需资金"⟩
theorem rule_29d50d881d55_6 (e : Evidence) :
    review check_29d50d881d55_6 e = .missing ↔ gap check_29d50d881d55_6 e :=
  gap_iff check_29d50d881d55_6 e
example : tests check_29d50d881d55_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十五条（节选）　市、县级人民政府应当建立取用水总量控制指标体系，
建立或设立事项
-/
def check_29d50d881d55_15 : Rule := ⟨.establish, "市、县级人民政府", "取用水总量控制指标体系"⟩
theorem rule_29d50d881d55_15 (e : Evidence) :
    review check_29d50d881d55_15 e = .missing ↔ gap check_29d50d881d55_15 e :=
  gap_iff check_29d50d881d55_15 e
example : tests check_29d50d881d55_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十七条（节选）　市、县级人民政府应当建立水源涵养监测预警机制，
建立或设立事项
-/
def check_29d50d881d55_27 : Rule := ⟨.establish, "市、县级人民政府", "水源涵养监测预警机制"⟩
theorem rule_29d50d881d55_27 (e : Evidence) :
    review check_29d50d881d55_27 e = .missing ↔ gap check_29d50d881d55_27 e :=
  gap_iff check_29d50d881d55_27 e
example : tests check_29d50d881d55_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第二十八条（节选）　市、县级人民政府应当建立水源涵养工作协作机制，
建立或设立事项
-/
def check_29d50d881d55_28 : Rule := ⟨.establish, "市、县级人民政府", "水源涵养工作协作机制"⟩
theorem rule_29d50d881d55_28 (e : Evidence) :
    review check_29d50d881d55_28 e = .missing ↔ gap check_29d50d881d55_28 e :=
  gap_iff check_29d50d881d55_28 e
example : tests check_29d50d881d55_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全爱国卫生工作监督检查制度，
建立与健全事项
-/
def check_aab4eb1745e5_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "爱国卫生工作监督检查制度"⟩
theorem rule_aab4eb1745e5_19 (e : Evidence) :
    review check_aab4eb1745e5_19 e = .missing ↔ gap check_aab4eb1745e5_19 e :=
  gap_iff check_aab4eb1745e5_19 e
example : tests check_aab4eb1745e5_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十一条（节选）　国家机关、企事业单位和社会组织等应当建立爱国卫生管理制度，
建立或设立事项
-/
def check_aab4eb1745e5_21 : Rule := ⟨.establish, "国家机关、企事业单位和社会组织等", "爱国卫生管理制度"⟩
theorem rule_aab4eb1745e5_21 (e : Evidence) :
    review check_aab4eb1745e5_21 e = .missing ↔ gap check_aab4eb1745e5_21 e :=
  gap_iff check_aab4eb1745e5_21 e
example : tests check_aab4eb1745e5_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当将社会健康管理纳入爱国卫生工作重要内容，
纳入或列入事项
-/
def check_aab4eb1745e5_22 : Rule := ⟨.includeIn "爱国卫生工作重要内容", "市、县（市、区）人民政府", "社会健康管理"⟩
theorem rule_aab4eb1745e5_22 (e : Evidence) :
    review check_aab4eb1745e5_22 e = .missing ↔ gap check_aab4eb1745e5_22 e :=
  gap_iff check_aab4eb1745e5_22 e
example : tests check_aab4eb1745e5_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第五条（节选）　市、县（市、区）人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c9bfc578c8ab_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "社会信用体系建设"⟩
theorem rule_c9bfc578c8ab_5 (e : Evidence) :
    review check_c9bfc578c8ab_5 e = .missing ↔ gap check_c9bfc578c8ab_5 e :=
  gap_iff check_c9bfc578c8ab_5 e
example : tests check_c9bfc578c8ab_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十八条（节选）　各级人民政府应当建立举报奖励制度，
建立或设立事项
-/
def check_ca3c3155b874_18 : Rule := ⟨.establish, "各级人民政府", "举报奖励制度"⟩
theorem rule_ca3c3155b874_18 (e : Evidence) :
    review check_ca3c3155b874_18 e = .missing ↔ gap check_ca3c3155b874_18 e :=
  gap_iff check_ca3c3155b874_18 e
example : tests check_ca3c3155b874_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十八条（节选）　市、县级人民政府旅游和文化主管部门应当建立代表性传承人评估制度，
建立或设立事项
-/
def check_e1996166b936_18 : Rule := ⟨.establish, "市、县级人民政府旅游和文化主管部门", "代表性传承人评估制度"⟩
theorem rule_e1996166b936_18 (e : Evidence) :
    review check_e1996166b936_18 e = .missing ↔ gap check_e1996166b936_18 e :=
  gap_iff check_e1996166b936_18 e
example : tests check_e1996166b936_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
