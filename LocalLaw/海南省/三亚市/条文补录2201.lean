import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十九条（节选）　立法规划和年度立法计划在执行过程中需要作部分调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_f499fe853f4c_19 : Rule := ⟨"立法规划和年度立法计划在执行过程中需要作部分调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_f499fe853f4c_19 (e : Evidence) :
    review check_f499fe853f4c_19 e = .missing ↔ gap check_f499fe853f4c_19 e :=
  gap_iff check_f499fe853f4c_19 e
example : tests check_f499fe853f4c_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十一条（节选）　省人民代表大会常务委员会批准的地方性法规由市人民代表大会常务委员会发布公告予以公布，
公告发布主体
-/
def check_f499fe853f4c_51 : Rule := ⟨"省人民代表大会常务委员会批准的地方性法规", "市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_f499fe853f4c_51 (e : Evidence) :
    review check_f499fe853f4c_51 e = .missing ↔ gap check_f499fe853f4c_51 e :=
  gap_iff check_f499fe853f4c_51 e
example : tests check_f499fe853f4c_51 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十四条（节选）　历史文化名镇、名村范围内古墓葬、碑刻、城墙、古桥梁、古人类遗址等古迹遗址，尚未公布为文物保护单位的，由市旅游文化主管部门依法登记，
办理管理主体
-/
def check_f3a2a7d50f39_14 : Rule := ⟨"历史文化名镇、名村范围内古墓葬、碑刻、城墙、古桥梁、古人类遗址等古迹遗址，尚未公布为文物保护单位的，", "市旅游文化主管部门", .administer, "登记", true, false⟩
theorem rule_f3a2a7d50f39_14 (e : Evidence) :
    review check_f3a2a7d50f39_14 e = .missing ↔ gap check_f3a2a7d50f39_14 e :=
  gap_iff check_f3a2a7d50f39_14 e
example : tests check_f3a2a7d50f39_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第三十七条（节选）　本办法的具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_b054d8ec9ad5_37 : Rule := ⟨"本办法的具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_b054d8ec9ad5_37 (e : Evidence) :
    review check_b054d8ec9ad5_37 e = .missing ↔ gap check_b054d8ec9ad5_37 e :=
  gap_iff check_b054d8ec9ad5_37 e
example : tests check_b054d8ec9ad5_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十五条（节选）　政府全额投资的公共停车场，由交通运输主管部门负责组织建设。
办理管理主体
-/
def check_1c2267857186_15 : Rule := ⟨"政府全额投资的公共停车场，", "交通运输主管部门", .administer, "负责组织建设", false, false⟩
theorem rule_1c2267857186_15 (e : Evidence) :
    review check_1c2267857186_15 e = .missing ↔ gap check_1c2267857186_15 e :=
  gap_iff check_1c2267857186_15 e
example : tests check_1c2267857186_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第三十条（节选）　道路临时停车泊位和政府全额投资建设的公共停车场、临时停车场，由交通运输主管部门负责管理，
办理管理主体
-/
def check_1c2267857186_30 : Rule := ⟨"道路临时停车泊位和政府全额投资建设的公共停车场、临时停车场，", "交通运输主管部门", .administer, "负责管理", false, false⟩
theorem rule_1c2267857186_30 (e : Evidence) :
    review check_1c2267857186_30 e = .missing ↔ gap check_1c2267857186_30 e :=
  gap_iff check_1c2267857186_30 e
example : tests check_1c2267857186_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文节选
第十七条（节选）　本规定具体应用的问题由市人民政府负责解释。
办理管理主体
-/
def check_138ff6dea0f9_17 : Rule := ⟨"本规定具体应用的问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_138ff6dea0f9_17 (e : Evidence) :
    review check_138ff6dea0f9_17 e = .missing ↔ gap check_138ff6dea0f9_17 e :=
  gap_iff check_138ff6dea0f9_17 e
example : tests check_138ff6dea0f9_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第十条（节选）　育才生态区的爱国卫生工作由育才生态区管理委员会负责。
办理管理主体
-/
def check_d457c7ee24ad_10 : Rule := ⟨"育才生态区的爱国卫生工作", "育才生态区管理委员会", .administer, "负责", false, false⟩
theorem rule_d457c7ee24ad_10 (e : Evidence) :
    review check_d457c7ee24ad_10 e = .missing ↔ gap check_d457c7ee24ad_10 e :=
  gap_iff check_d457c7ee24ad_10 e
example : tests check_d457c7ee24ad_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第四十九条（节选）　本办法具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_d457c7ee24ad_49 : Rule := ⟨"本办法具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_d457c7ee24ad_49 (e : Evidence) :
    review check_d457c7ee24ad_49 e = .missing ↔ gap check_d457c7ee24ad_49 e :=
  gap_iff check_d457c7ee24ad_49 e
example : tests check_d457c7ee24ad_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第三十条（节选）　本规定具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_0ceddbb4cf84_30 : Rule := ⟨"本规定具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_0ceddbb4cf84_30 (e : Evidence) :
    review check_0ceddbb4cf84_30 e = .missing ↔ gap check_0ceddbb4cf84_30 e :=
  gap_iff check_0ceddbb4cf84_30 e
example : tests check_0ceddbb4cf84_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第十一条（节选）　餐厨垃圾收运合同示范文本由市环境卫生主管部门负责拟制。
办理管理主体
-/
def check_fcd175a53953_11 : Rule := ⟨"餐厨垃圾收运合同示范文本", "市环境卫生主管部门", .administer, "负责拟制", false, false⟩
theorem rule_fcd175a53953_11 (e : Evidence) :
    review check_fcd175a53953_11 e = .missing ↔ gap check_fcd175a53953_11 e :=
  gap_iff check_fcd175a53953_11 e
example : tests check_fcd175a53953_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第三十二条（节选）　本规定的具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_fcd175a53953_32 : Rule := ⟨"本规定的具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_fcd175a53953_32 (e : Evidence) :
    review check_fcd175a53953_32 e = .missing ↔ gap check_fcd175a53953_32 e :=
  gap_iff check_fcd175a53953_32 e
example : tests check_fcd175a53953_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第三十二条（节选）　本办法的具体应用问题由市人民政府负责解释。
办理管理主体
-/
def check_314e030b4cd6_32 : Rule := ⟨"本办法的具体应用问题", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_314e030b4cd6_32 (e : Evidence) :
    review check_314e030b4cd6_32 e = .missing ↔ gap check_314e030b4cd6_32 e :=
  gap_iff check_314e030b4cd6_32 e
example : tests check_314e030b4cd6_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十八条（节选）　提请审查、批准市本级国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交市人民代表大会财政经济委员会审查，由财政经济委员会向常务委员会会议提出审查结果报告。
制定编制主体
-/
def check_5c7e6830570b_18 : Rule := ⟨"提请审查、批准市本级国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交市人民代表大会财政经济委员会审查，", "财政经济委员会向常务委员会会议", .prepare, "提出审查结果报告", false, false⟩
theorem rule_5c7e6830570b_18 (e : Evidence) :
    review check_5c7e6830570b_18 e = .missing ↔ gap check_5c7e6830570b_18 e :=
  gap_iff check_5c7e6830570b_18 e
example : tests check_5c7e6830570b_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第四十一条（节选）　常务委员会报请省人民代表大会常务委员会审议批准的地方性法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_5c7e6830570b_41 : Rule := ⟨"常务委员会报请省人民代表大会常务委员会审议批准的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_5c7e6830570b_41 (e : Evidence) :
    review check_5c7e6830570b_41 e = .missing ↔ gap check_5c7e6830570b_41 e :=
  gap_iff check_5c7e6830570b_41 e
example : tests check_5c7e6830570b_41 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
