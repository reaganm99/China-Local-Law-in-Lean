import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十条（节选）　尚在工程质量保修期内的专业经营设施设备及相关管线的维修、更换，其费用由建设单位承担。
办理管理主体
-/
def check_d79d5dd38fd4_50 : Rule := ⟨"尚在工程质量保修期内的专业经营设施设备及相关管线的维修、更换，其费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_d79d5dd38fd4_50 (e : Evidence) :
    review check_d79d5dd38fd4_50 e = .missing ↔ gap check_d79d5dd38fd4_50 e :=
  gap_iff check_d79d5dd38fd4_50 e
example : tests check_d79d5dd38fd4_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六十四条（节选）　没有成立业主委员会的，由居民委员会、村民委员会依法组织全体业主对调价方案进行表决。
组织实施主体
-/
def check_d79d5dd38fd4_64 : Rule := ⟨"没有成立业主委员会的，", "居民委员会、村民委员会", .organize, "组织全体业主对调价方案进行表决", true, false⟩
theorem rule_d79d5dd38fd4_64 (e : Evidence) :
    review check_d79d5dd38fd4_64 e = .missing ↔ gap check_d79d5dd38fd4_64 e :=
  gap_iff check_d79d5dd38fd4_64 e
example : tests check_d79d5dd38fd4_64 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第十七条（节选）　农村敬老院及利用学校、厂房、商业场所等举办的符合消防安全要求的养老机构，因土地规划等手续问题未能通过消防审验的，由市、区人民政府组织有关部门集中研究处置。
组织实施主体
-/
def check_cb2e96c044b7_17 : Rule := ⟨"农村敬老院及利用学校、厂房、商业场所等举办的符合消防安全要求的养老机构，因土地规划等手续问题未能通过消防审验的，", "市、区人民政府", .organize, "组织有关部门集中研究处置", false, false⟩
theorem rule_cb2e96c044b7_17 (e : Evidence) :
    review check_cb2e96c044b7_17 e = .missing ↔ gap check_cb2e96c044b7_17 e :=
  gap_iff check_cb2e96c044b7_17 e
example : tests check_cb2e96c044b7_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第五十四条（节选）　地方性法规解释草案由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_2dca31dee04a_54 : Rule := ⟨"地方性法规解释草案", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_2dca31dee04a_54 (e : Evidence) :
    review check_2dca31dee04a_54 e = .missing ↔ gap check_2dca31dee04a_54 e :=
  gap_iff check_2dca31dee04a_54 e
example : tests check_2dca31dee04a_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第六条（节选）　其他的依法由有关部门实施。
组织实施主体
-/
def check_998ca2410280_6 : Rule := ⟨"其他的依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_998ca2410280_6 (e : Evidence) :
    review check_998ca2410280_6 e = .missing ↔ gap check_998ca2410280_6 e :=
  gap_iff check_998ca2410280_6 e
example : tests check_998ca2410280_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第八条（节选）　保护资金使用和管理的具体办法由市、区人民政府另行制定。
制定编制主体
-/
def check_998ca2410280_8 : Rule := ⟨"保护资金使用和管理的具体办法", "市、区人民政府", .prepare, "制定", false, true⟩
theorem rule_998ca2410280_8 (e : Evidence) :
    review check_998ca2410280_8 e = .missing ↔ gap check_998ca2410280_8 e :=
  gap_iff check_998ca2410280_8 e
example : tests check_998ca2410280_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十七条（节选）　其他的依法由有关部门实施。
组织实施主体
-/
def check_c1a3000fc9b2_27 : Rule := ⟨"其他的依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_c1a3000fc9b2_27 (e : Evidence) :
    review check_c1a3000fc9b2_27 e = .missing ↔ gap check_c1a3000fc9b2_27 e :=
  gap_iff check_c1a3000fc9b2_27 e
example : tests check_c1a3000fc9b2_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第二十八条（节选）　在建工程施工范围内的公共排水设施，自进场开工之日起至工程验收合格移交前，由建设单位负责。
办理管理主体
-/
def check_a285240b510d_28 : Rule := ⟨"在建工程施工范围内的公共排水设施，自进场开工之日起至工程验收合格移交前，", "建设单位", .administer, "负责", false, false⟩
theorem rule_a285240b510d_28 (e : Evidence) :
    review check_a285240b510d_28 e = .missing ↔ gap check_a285240b510d_28 e :=
  gap_iff check_a285240b510d_28 e
example : tests check_a285240b510d_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第十二条（节选）　逐步建立健全水环境生态保护补偿制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_a0cb29cc9591_12 : Rule := ⟨"逐步建立健全水环境生态保护补偿制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a0cb29cc9591_12 (e : Evidence) :
    review check_a0cb29cc9591_12 e = .missing ↔ gap check_a0cb29cc9591_12 e :=
  gap_iff check_a0cb29cc9591_12 e
example : tests check_a0cb29cc9591_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十二条（节选）　纳入道路货物运输不诚信记录的道路货物运输经营者、从业人员、货物运输车辆及其驾驶人，由交通运输等相关行政主管部门依法处理，
办理管理主体
-/
def check_55ea5c3b1fac_22 : Rule := ⟨"纳入道路货物运输不诚信记录的道路货物运输经营者、从业人员、货物运输车辆及其驾驶人，", "交通运输等相关行政主管部门", .administer, "处理", true, false⟩
theorem rule_55ea5c3b1fac_22 (e : Evidence) :
    review check_55ea5c3b1fac_22 e = .missing ↔ gap check_55ea5c3b1fac_22 e :=
  gap_iff check_55ea5c3b1fac_22 e
example : tests check_55ea5c3b1fac_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第二十三条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_e9b4d559a1b3_23 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_e9b4d559a1b3_23 (e : Evidence) :
    review check_e9b4d559a1b3_23 e = .missing ↔ gap check_e9b4d559a1b3_23 e :=
  gap_iff check_e9b4d559a1b3_23 e
example : tests check_e9b4d559a1b3_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
