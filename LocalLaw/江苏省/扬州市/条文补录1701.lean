import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第十条（节选）　市人民政府和广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会应当加强扬州古城保护的宣传教育，
加强工作
-/
def check_234192e19514_10 : Rule := ⟨"市人民政府和广陵区人民政府、邗江区人民政府、蜀冈-瘦西湖风景名胜区管理委员会", .strengthen, "扬州古城保护的宣传教育"⟩
theorem rule_234192e19514_10 (e : Evidence) :
    review check_234192e19514_10 e = .missing ↔ gap check_234192e19514_10 e :=
  gap_iff check_234192e19514_10 e
example : tests check_234192e19514_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市产业科创促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc55c28ef645a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内产业科创工作的引导、组织和管理，
加强工作
-/
def check_a3dfeb309317_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内产业科创工作的引导、组织和管理"⟩
theorem rule_a3dfeb309317_4 (e : Evidence) :
    review check_a3dfeb309317_4 e = .missing ↔ gap check_a3dfeb309317_4 e :=
  gap_iff check_a3dfeb309317_4 e
example : tests check_a3dfeb309317_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第三条（节选）　市、县（市、区）人民政府及有关部门、单位应当加强住宅小区电动自行车充电安全宣传教育，
加强工作
-/
def check_66d0d0cc69d0_3 : Rule := ⟨"市、县（市、区）人民政府及有关部门、单位", .strengthen, "住宅小区电动自行车充电安全宣传教育"⟩
theorem rule_66d0d0cc69d0_3 (e : Evidence) :
    review check_66d0d0cc69d0_3 e = .missing ↔ gap check_66d0d0cc69d0_3 e :=
  gap_iff check_66d0d0cc69d0_3 e
example : tests check_66d0d0cc69d0_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强儿童友好城市建设工作的组织领导，
加强工作
-/
def check_f52c6c48e12c_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "儿童友好城市建设工作的组织领导"⟩
theorem rule_f52c6c48e12c_5 (e : Evidence) :
    review check_f52c6c48e12c_5 e = .missing ↔ gap check_f52c6c48e12c_5 e :=
  gap_iff check_f52c6c48e12c_5 e
example : tests check_f52c6c48e12c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第二十三条（节选）　网信、新闻出版、教育、电信、公安等部门应当组织开展涉及儿童的网络环境治理活动，
组织开展活动
-/
def check_f52c6c48e12c_23 : Rule := ⟨"网信、新闻出版、教育、电信、公安等部门", .organizeConduct, "涉及儿童的网络环境治理活动"⟩
theorem rule_f52c6c48e12c_23 (e : Evidence) :
    review check_f52c6c48e12c_23 e = .missing ↔ gap check_f52c6c48e12c_23 e :=
  gap_iff check_f52c6c48e12c_23 e
example : tests check_f52c6c48e12c_23 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十七条（节选）　专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_3416fc61315e_77 : Rule := ⟨"专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_3416fc61315e_77 (e : Evidence) :
    review check_3416fc61315e_77 e = .missing ↔ gap check_3416fc61315e_77 e :=
  gap_iff check_3416fc61315e_77 e
example : tests check_3416fc61315e_77 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二十一条（节选）　市人民政府、区人民政府、市功能区管理委员会应当加强政府投资建设的公共停车场经费保障。
加强工作
-/
def check_0512061ac914_21 : Rule := ⟨"市人民政府、区人民政府、市功能区管理委员会", .strengthen, "政府投资建设的公共停车场经费保障"⟩
theorem rule_0512061ac914_21 (e : Evidence) :
    review check_0512061ac914_21 e = .missing ↔ gap check_0512061ac914_21 e :=
  gap_iff check_0512061ac914_21 e
example : tests check_0512061ac914_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二十八条（节选）　市、县（市、区）人民政府及有关部门应当加强市政、交通等文明促进基础设施的规划、建设、管理，
加强工作
-/
def check_8833c3937c2f_28 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .strengthen, "市政、交通等文明促进基础设施的规划、建设、管理"⟩
theorem rule_8833c3937c2f_28 (e : Evidence) :
    review check_8833c3937c2f_28 e = .missing ↔ gap check_8833c3937c2f_28 e :=
  gap_iff check_8833c3937c2f_28 e
example : tests check_8833c3937c2f_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强保护旅游资源和环境的宣传，
加强工作
-/
def check_b96a6069c042_13 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "保护旅游资源和环境的宣传"⟩
theorem rule_b96a6069c042_13 (e : Evidence) :
    review check_b96a6069c042_13 e = .missing ↔ gap check_b96a6069c042_13 e :=
  gap_iff check_b96a6069c042_13 e
example : tests check_b96a6069c042_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强河道管理工作，
加强工作
-/
def check_dbd6dfd775c8_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "河道管理工作"⟩
theorem rule_dbd6dfd775c8_4 (e : Evidence) :
    review check_dbd6dfd775c8_4 e = .missing ↔ gap check_dbd6dfd775c8_4 e :=
  gap_iff check_dbd6dfd775c8_4 e
example : tests check_dbd6dfd775c8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十一条（节选）　区人民政府、管理委员会应当组织编制城市片区水系规划。
组织活动
-/
def check_dbd6dfd775c8_21 : Rule := ⟨"区人民政府、管理委员会", .organize, "编制城市片区水系规划"⟩
theorem rule_dbd6dfd775c8_21 (e : Evidence) :
    review check_dbd6dfd775c8_21 e = .missing ↔ gap check_dbd6dfd775c8_21 e :=
  gap_iff check_dbd6dfd775c8_21 e
example : tests check_dbd6dfd775c8_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十八条（节选）　农业农村、商务、市场监督管理等部门应当加强对果蔬生产基地、农贸市场、超市等场所的管理，
加强工作
-/
def check_de53272b50a8_18 : Rule := ⟨"农业农村、商务、市场监督管理等部门", .strengthen, "对果蔬生产基地、农贸市场、超市等场所的管理"⟩
theorem rule_de53272b50a8_18 (e : Evidence) :
    review check_de53272b50a8_18 e = .missing ↔ gap check_de53272b50a8_18 e :=
  gap_iff check_de53272b50a8_18 e
example : tests check_de53272b50a8_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护工作的领导，
加强工作
-/
def check_c75f1b44cabf_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对非物质文化遗产保护工作的领导"⟩
theorem rule_c75f1b44cabf_3 (e : Evidence) :
    review check_c75f1b44cabf_3 e = .missing ↔ gap check_c75f1b44cabf_3 e :=
  gap_iff check_c75f1b44cabf_3 e
example : tests check_c75f1b44cabf_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第五条（节选）　市、县（市、区）人民政府应当组织文化主管部门及其他有关部门进行非物质文化遗产调查。
组织活动
-/
def check_c75f1b44cabf_5 : Rule := ⟨"市、县（市、区）人民政府", .organize, "文化主管部门及其他有关部门进行非物质文化遗产调查"⟩
theorem rule_c75f1b44cabf_5 (e : Evidence) :
    review check_c75f1b44cabf_5 e = .missing ↔ gap check_c75f1b44cabf_5 e :=
  gap_iff check_c75f1b44cabf_5 e
example : tests check_c75f1b44cabf_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《扬州市高技能人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c49d58ae41b7
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强高技能人才工作信息化建设，
加强工作
-/
def check_e68fea1272ce_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "高技能人才工作信息化建设"⟩
theorem rule_e68fea1272ce_22 (e : Evidence) :
    review check_e68fea1272ce_22 e = .missing ↔ gap check_e68fea1272ce_22 e :=
  gap_iff check_e68fea1272ce_22 e
example : tests check_e68fea1272ce_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
