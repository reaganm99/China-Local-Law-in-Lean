import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_12861f829f4b_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_12861f829f4b_5 (e : Evidence) :
    review check_12861f829f4b_5 e = .missing ↔ gap check_12861f829f4b_5 e :=
  gap_iff check_12861f829f4b_5 e
example : tests check_12861f829f4b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第八条（节选）　市、县级人民政府应当组织水行政、自然资源、生态环境等主管部门开展地下水状况调查评价工作。
组织活动
-/
def check_c03a27a1bde6_8 : Rule := ⟨"市、县级人民政府", .organize, "水行政、自然资源、生态环境等主管部门开展地下水状况调查评价工作"⟩
theorem rule_c03a27a1bde6_8 (e : Evidence) :
    review check_c03a27a1bde6_8 e = .missing ↔ gap check_c03a27a1bde6_8 e :=
  gap_iff check_c03a27a1bde6_8 e
example : tests check_c03a27a1bde6_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十五条（节选）　市、县级人民政府应当加强节水型社会建设，
加强工作
-/
def check_c03a27a1bde6_15 : Rule := ⟨"市、县级人民政府", .strengthen, "节水型社会建设"⟩
theorem rule_c03a27a1bde6_15 (e : Evidence) :
    review check_c03a27a1bde6_15 e = .missing ↔ gap check_c03a27a1bde6_15 e :=
  gap_iff check_c03a27a1bde6_15 e
example : tests check_c03a27a1bde6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十三条（节选）　市、县级人民政府应当加强河湖生态补水，
加强工作
-/
def check_c03a27a1bde6_23 : Rule := ⟨"市、县级人民政府", .strengthen, "河湖生态补水"⟩
theorem rule_c03a27a1bde6_23 (e : Evidence) :
    review check_c03a27a1bde6_23 e = .missing ↔ gap check_c03a27a1bde6_23 e :=
  gap_iff check_c03a27a1bde6_23 e
example : tests check_c03a27a1bde6_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十四条（节选）　市、县级人民政府及其农业农村等有关主管部门应当加强农药、肥料等农业投入品的使用指导和技术服务，
加强工作
-/
def check_c03a27a1bde6_24 : Rule := ⟨"市、县级人民政府及其农业农村等有关主管部门", .strengthen, "农药、肥料等农业投入品的使用指导和技术服务"⟩
theorem rule_c03a27a1bde6_24 (e : Evidence) :
    review check_c03a27a1bde6_24 e = .missing ↔ gap check_c03a27a1bde6_24 e :=
  gap_iff check_c03a27a1bde6_24 e
example : tests check_c03a27a1bde6_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第二十七条（节选）　市、县级人民政府应当组织编制本行政区域地下水超采综合治理方案，
组织活动
-/
def check_c03a27a1bde6_27 : Rule := ⟨"市、县级人民政府", .organize, "编制本行政区域地下水超采综合治理方案"⟩
theorem rule_c03a27a1bde6_27 (e : Evidence) :
    review check_c03a27a1bde6_27 e = .missing ↔ gap check_c03a27a1bde6_27 e :=
  gap_iff check_c03a27a1bde6_27 e
example : tests check_c03a27a1bde6_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_9967c2792ecc_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_9967c2792ecc_4 (e : Evidence) :
    review check_9967c2792ecc_4 e = .missing ↔ gap check_9967c2792ecc_4 e :=
  gap_iff check_9967c2792ecc_4 e
example : tests check_9967c2792ecc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强城市公共停车信息系统建设，
加强工作
-/
def check_9967c2792ecc_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市公共停车信息系统建设"⟩
theorem rule_9967c2792ecc_22 (e : Evidence) :
    review check_9967c2792ecc_22 e = .missing ↔ gap check_9967c2792ecc_22 e :=
  gap_iff check_9967c2792ecc_22 e
example : tests check_9967c2792ecc_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十条（节选）　县（市、区）人民政府文物行政主管部门和乡（镇）人民政府应当加强对文物安全保护员的培训和指导。
加强工作
-/
def check_ccd1e62d2979_20 : Rule := ⟨"县（市、区）人民政府文物行政主管部门和乡（镇）人民政府", .strengthen, "对文物安全保护员的培训和指导"⟩
theorem rule_ccd1e62d2979_20 (e : Evidence) :
    review check_ccd1e62d2979_20 e = .missing ↔ gap check_ccd1e62d2979_20 e :=
  gap_iff check_ccd1e62d2979_20 e
example : tests check_ccd1e62d2979_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第四条（节选）　市、县级人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_2373aea15ba2_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_2373aea15ba2_4 (e : Evidence) :
    review check_2373aea15ba2_4 e = .missing ↔ gap check_2373aea15ba2_4 e :=
  gap_iff check_2373aea15ba2_4 e
example : tests check_2373aea15ba2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当开展生态环境宣传教育活动，
开展活动
-/
def check_64c2593cbcf4_25 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "生态环境宣传教育活动"⟩
theorem rule_64c2593cbcf4_25 (e : Evidence) :
    review check_64c2593cbcf4_25 e = .missing ↔ gap check_64c2593cbcf4_25 e :=
  gap_iff check_64c2593cbcf4_25 e
example : tests check_64c2593cbcf4_25 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十三条（节选）　城镇公共供水单位和自建供水设施的单位应当加强对供用水设施的维护管理，
加强工作
-/
def check_3c866d3e024b_33 : Rule := ⟨"城镇公共供水单位和自建供水设施的单位", .strengthen, "对供用水设施的维护管理"⟩
theorem rule_3c866d3e024b_33 (e : Evidence) :
    review check_3c866d3e024b_33 e = .missing ↔ gap check_3c866d3e024b_33 e :=
  gap_iff check_3c866d3e024b_33 e
example : tests check_3c866d3e024b_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对非物质文化遗产保护、保存工作的领导，
加强工作
-/
def check_21ca395ce06e_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对非物质文化遗产保护、保存工作的领导"⟩
theorem rule_21ca395ce06e_6 (e : Evidence) :
    review check_21ca395ce06e_6 e = .missing ↔ gap check_21ca395ce06e_6 e :=
  gap_iff check_21ca395ce06e_6 e
example : tests check_21ca395ce06e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强非物质文化遗产保护人才队伍建设，
加强工作
-/
def check_21ca395ce06e_19 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "非物质文化遗产保护人才队伍建设"⟩
theorem rule_21ca395ce06e_19 (e : Evidence) :
    review check_21ca395ce06e_19 e = .missing ↔ gap check_21ca395ce06e_19 e :=
  gap_iff check_21ca395ce06e_19 e
example : tests check_21ca395ce06e_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
